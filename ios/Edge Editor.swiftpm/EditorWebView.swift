import SwiftUI
import WebKit

/// Hosts the editor UI (the same HTML app as the desktop version) and wires it to CoreMIDI.
struct EditorWebView: UIViewRepresentable {
    let bridge: MIDIBridge

    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let content = WKUserContentController()
        content.add(bridge, name: "midi")
        content.add(context.coordinator, name: "saveFile")
        content.add(context.coordinator, name: "haptic")
        // The page picks its language from this list (the device's, or the one set for this app in Settings).
        if let data = try? JSONSerialization.data(withJSONObject: Locale.preferredLanguages),
           let langs = String(data: data, encoding: .utf8) {
            content.addUserScript(WKUserScript(source: "window.__edgeLangs = \(langs);", injectionTime: .atDocumentStart, forMainFrameOnly: true))
        }
        content.addUserScript(WKUserScript(source: midiPolyfillJS, injectionTime: .atDocumentStart, forMainFrameOnly: true))

        let config = WKWebViewConfiguration()
        config.userContentController = content
        config.mediaTypesRequiringUserActionForPlayback = []
        config.allowsInlineMediaPlayback = true

        context.coordinator.bridge = bridge
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.isOpaque = false
        webView.backgroundColor = .clear
        webView.scrollView.backgroundColor = .clear
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.uiDelegate = context.coordinator
        bridge.webView = webView
        webView.loadHTMLString(editorHTML, baseURL: URL(string: "https://edge-editor.app/"))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    /// Implements JavaScript alert()/confirm() with native dialogs, and saving files (backups, reports) through the share sheet.
    final class Coordinator: NSObject, WKUIDelegate, WKScriptMessageHandler {
        weak var bridge: MIDIBridge?

        private func present(_ alert: UIViewController) {
            let root = UIApplication.shared.connectedScenes
                .compactMap { ($0 as? UIWindowScene)?.keyWindow?.rootViewController }
                .first
            var top = root
            while let presented = top?.presentedViewController { top = presented }
            top?.present(alert, animated: true)
        }

        /// JS: window.webkit.messageHandlers.saveFile.postMessage({name, text})
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            // JS: window.webkit.messageHandlers.haptic.postMessage("warning" | "light")
            if message.name == "haptic" {
                if (message.body as? String) == "light" { UIImpactFeedbackGenerator(style: .light).impactOccurred() }
                else { UINotificationFeedbackGenerator().notificationOccurred(.warning) }
                return
            }
            guard message.name == "saveFile",
                  let body = message.body as? [String: Any],
                  let name = body["name"] as? String,
                  let text = body["text"] as? String else { return }
            let safeName = (name as NSString).lastPathComponent.isEmpty ? "AX-Edge.json" : (name as NSString).lastPathComponent
            let url = FileManager.default.temporaryDirectory.appendingPathComponent(safeName)
            do { try text.write(to: url, atomically: true, encoding: .utf8) } catch { return }
            let share = UIActivityViewController(activityItems: [url], applicationActivities: nil)
            if let pop = share.popoverPresentationController, let view = message.webView {
                pop.sourceView = view
                pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
                pop.permittedArrowDirections = []
            }
            present(share)
        }

        func webView(_ webView: WKWebView, runJavaScriptAlertPanelWithMessage message: String,
                     initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping () -> Void) {
            let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completionHandler() })
            present(alert)
        }

        func webView(_ webView: WKWebView, runJavaScriptConfirmPanelWithMessage message: String,
                     initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping (Bool) -> Void) {
            let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: bridge?.cancelTitle ?? "Cancel", style: .cancel) { _ in completionHandler(false) })
            alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in completionHandler(true) })
            present(alert)
        }
    }
}
