import SwiftUI
import AVFoundation

@main
struct EdgeEditorApp: App {
    init() {
        // Let the demo keyboard make sound even when the ringer switch is on silent.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @StateObject private var bridge = MIDIBridge()

    var body: some View {
        EditorWebView(bridge: bridge)
            .background(bridge.lightTheme ? Color.white : Color(red: 0.059, green: 0.067, blue: 0.082))
            .preferredColorScheme(bridge.colorScheme)
            .ignoresSafeArea(.container, edges: [.bottom, .horizontal])
            .sheet(isPresented: $bridge.showBluetooth) {
                BluetoothMIDIView { bridge.showBluetooth = false }
                    .ignoresSafeArea()
            }
    }
}
