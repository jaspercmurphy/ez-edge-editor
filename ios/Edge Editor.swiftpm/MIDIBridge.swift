import Foundation
import CoreMIDI
import SwiftUI
import WebKit

/// Bridges CoreMIDI (USB, Bluetooth and network MIDI) to the web editor,
/// which sees it through a small Web MIDI stand-in (see midiPolyfillJS).
final class MIDIBridge: NSObject, ObservableObject, WKScriptMessageHandler {
    @Published var showBluetooth = false
    @Published var colorScheme: ColorScheme? = .dark   // nil follows the device
    @Published var lightTheme = false
    weak var webView: WKWebView?
    var cancelTitle = "Cancel"                          // in the language the page is showing

    private var client = MIDIClientRef()
    private var inPort = MIDIPortRef()
    private var outPort = MIDIPortRef()
    private var started = false
    private var connectedSources = Set<MIDIUniqueID>()
    private var destinations: [MIDIUniqueID: MIDIEndpointRef] = [:]

    // Incoming bytes are parsed on CoreMIDI's thread.
    private let parseLock = NSLock()
    private var parsers: [MIDIUniqueID: MIDIStreamParser] = [:]

    // MARK: Messages from JavaScript

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any], let cmd = body["cmd"] as? String else { return }
        switch cmd {
        case "open":
            start()
        case "send":
            guard let id = body["id"] as? String, let uid = MIDIUniqueID(id),
                  let data = body["data"] as? [NSNumber], let dest = destinations[uid] else { return }
            send(data.map { UInt8(truncatingIfNeeded: $0.intValue) }, to: dest)
        case "bluetooth":
            start()
            showBluetooth = true
        case "theme":
            // Match the status bar and the strip behind it to the editor's theme.
            lightTheme = (body["light"] as? Bool) ?? false
            colorScheme = (body["mode"] as? String) == "auto" ? nil : (lightTheme ? .light : .dark)
        case "lang":
            cancelTitle = (body["cancel"] as? String) ?? "Cancel"
        case "awake":
            UIApplication.shared.isIdleTimerDisabled = (body["on"] as? Bool) ?? false
        default:
            break
        }
    }

    // MARK: CoreMIDI setup

    private func start() {
        guard !started else { pushPorts(); return }
        started = true

        MIDIClientCreateWithBlock("Edge Editor" as CFString, &client) { [weak self] _ in
            DispatchQueue.main.async { self?.refresh() }
        }
        MIDIInputPortCreateWithBlock(client, "Edge Editor In" as CFString, &inPort) { [weak self] packetList, refCon in
            self?.receive(packetList, sourceID: MIDIUniqueID(truncatingIfNeeded: Int(bitPattern: refCon)))
        }
        MIDIOutputPortCreate(client, "Edge Editor Out" as CFString, &outPort)
        refresh()
    }

    private func refresh() {
        var newDest: [MIDIUniqueID: MIDIEndpointRef] = [:]
        var outputs: [[String: String]] = []
        for i in 0..<MIDIGetNumberOfDestinations() {
            let ep = MIDIGetDestination(i)
            let uid = uniqueID(ep)
            newDest[uid] = ep
            outputs.append(["id": String(uid), "name": displayName(ep)])
        }
        destinations = newDest

        var inputs: [[String: String]] = []
        var seen = Set<MIDIUniqueID>()
        for i in 0..<MIDIGetNumberOfSources() {
            let ep = MIDIGetSource(i)
            let uid = uniqueID(ep)
            seen.insert(uid)
            inputs.append(["id": String(uid), "name": displayName(ep)])
            if !connectedSources.contains(uid) {
                MIDIPortConnectSource(inPort, ep, UnsafeMutableRawPointer(bitPattern: Int(uid)))
                connectedSources.insert(uid)
            }
        }
        connectedSources = connectedSources.intersection(seen)
        lastPorts = ["inputs": inputs, "outputs": outputs]
        pushPorts()
    }

    private var lastPorts: [String: Any] = ["inputs": [], "outputs": []]

    private func pushPorts() {
        guard let json = try? JSONSerialization.data(withJSONObject: lastPorts),
              let str = String(data: json, encoding: .utf8) else { return }
        webView?.evaluateJavaScript("window.__midiPorts && window.__midiPorts(\(str))")
    }

    // MARK: Receive

    private func receive(_ list: UnsafePointer<MIDIPacketList>, sourceID: MIDIUniqueID) {
        var messages: [[UInt8]] = []
        parseLock.lock()
        let parser = parsers[sourceID] ?? MIDIStreamParser()
        parsers[sourceID] = parser
        let dataOffset = MemoryLayout<MIDIPacket>.offset(of: \MIDIPacket.data) ?? 10
        for packet in list.unsafeSequence() {
            let length = Int(packet.pointee.length)
            let bytes = UnsafeRawPointer(packet).advanced(by: dataOffset).assumingMemoryBound(to: UInt8.self)
            messages += parser.feed(UnsafeBufferPointer(start: bytes, count: length))
        }
        parseLock.unlock()
        guard !messages.isEmpty else { return }
        let payload = "[" + messages.map { "[" + $0.map(String.init).joined(separator: ",") + "]" }.joined(separator: ",") + "]"
        DispatchQueue.main.async { [weak self] in
            self?.webView?.evaluateJavaScript("window.__midiIn && window.__midiIn('\(sourceID)', \(payload))")
        }
    }

    // MARK: Send

    private func send(_ bytes: [UInt8], to dest: MIDIEndpointRef) {
        guard !bytes.isEmpty else { return }
        let size = 1024 + bytes.count
        let buffer = UnsafeMutableRawPointer.allocate(byteCount: size, alignment: 8)
        defer { buffer.deallocate() }
        let list = buffer.bindMemory(to: MIDIPacketList.self, capacity: 1)
        let first = MIDIPacketListInit(list)
        bytes.withUnsafeBufferPointer { b in
            _ = MIDIPacketListAdd(list, size, first, 0, b.count, b.baseAddress!)
        }
        MIDISend(outPort, dest, list)
    }

    // MARK: Helpers

    private func uniqueID(_ obj: MIDIObjectRef) -> MIDIUniqueID {
        var value: Int32 = 0
        MIDIObjectGetIntegerProperty(obj, kMIDIPropertyUniqueID, &value)
        return value
    }

    private func displayName(_ obj: MIDIObjectRef) -> String {
        var name: Unmanaged<CFString>?
        if MIDIObjectGetStringProperty(obj, kMIDIPropertyDisplayName, &name) == noErr, let n = name {
            return n.takeRetainedValue() as String
        }
        return "MIDI Port"
    }
}

/// Turns a raw MIDI byte stream into whole messages (SysEx can span packets).
final class MIDIStreamParser {
    private var sysex: [UInt8]?
    private var status: UInt8 = 0
    private var data: [UInt8] = []

    func feed(_ bytes: UnsafeBufferPointer<UInt8>) -> [[UInt8]] {
        var out: [[UInt8]] = []
        for b in bytes {
            if b >= 0xF8 { continue }                       // realtime: ignore
            if b == 0xF0 { sysex = [b]; continue }
            if b == 0xF7 {
                if var s = sysex { s.append(b); out.append(s) }
                sysex = nil
                continue
            }
            if sysex != nil {
                if b < 0x80 { sysex!.append(b); continue }
                sysex = nil                                 // interrupted sysex
            }
            if b >= 0x80 {
                status = b >= 0xF0 ? 0 : b
                data = []
                continue
            }
            guard status != 0 else { continue }
            data.append(b)
            let kind = status & 0xF0
            let needed = (kind == 0xC0 || kind == 0xD0) ? 1 : 2
            if data.count == needed {
                out.append([status] + data)
                data = []                                   // keep running status
            }
        }
        return out
    }
}
