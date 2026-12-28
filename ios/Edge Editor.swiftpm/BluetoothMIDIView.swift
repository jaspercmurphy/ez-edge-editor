import SwiftUI
import CoreAudioKit

/// Apple's standard Bluetooth MIDI pairing screen. Pick the AX-Edge here once;
/// it then shows up as a normal MIDI port and the editor connects automatically.
struct BluetoothMIDIView: UIViewControllerRepresentable {
    var onDone: () -> Void

    func makeUIViewController(context: Context) -> UINavigationController {
        let central = CABTMIDICentralViewController()
        central.title = "Bluetooth MIDI"
        central.navigationItem.rightBarButtonItem = UIBarButtonItem(
            systemItem: .done,
            primaryAction: UIAction { _ in onDone() }
        )
        return UINavigationController(rootViewController: central)
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}
