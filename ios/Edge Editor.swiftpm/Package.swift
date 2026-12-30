// swift-tools-version: 5.9

// Edge Editor: a simpler editor for the Roland AX-Edge keytar.
// Open this folder in Xcode (or Swift Playgrounds on iPad) and run it on your iPhone/iPad.

import PackageDescription
import AppleProductTypes

let package = Package(
    name: "Edge Editor",
    platforms: [
        .iOS("16.0")
    ],
    products: [
        .iOSApplication(
            name: "EZ Edge Editor",
            targets: ["AppModule"],
            bundleIdentifier: "com.ezedgeeditor.axedge",
            displayVersion: "1.1",
            bundleVersion: "10",
            appIcon: .asset("AppIcon"),
            accentColor: .presetColor(.orange),
            supportedDeviceFamilies: [
                .pad,
                .phone
            ],
            supportedInterfaceOrientations: [
                .portrait,
                .landscapeRight,
                .landscapeLeft,
                .portraitUpsideDown(.when(deviceFamilies: [.pad]))
            ],
            capabilities: [
                .bluetoothAlways(purposeString: "Edge Editor uses Bluetooth to connect to your AX-Edge keytar.")
            ],
            appCategory: .music,
            additionalInfoPlistContentFilePath: "ExtraInfo.plist"
        )
    ],
    targets: [
        .executableTarget(
            name: "AppModule",
            path: "."
        )
    ]
)
