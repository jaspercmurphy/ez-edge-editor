# Edge Editor for iPhone and iPad

This is the same editor as the desktop version, packaged as an iOS app that talks to the AX-Edge over **Bluetooth MIDI** (USB-C MIDI works too).

## Install it on your iPhone (Mac + Xcode)
1. Double-click `Package.swift` in this folder (or open the `Edge Editor.swiftpm` folder in Xcode).
2. Plug in your iPhone. In the toolbar at the top, pick your iPhone as the run destination.
3. Click the target name, open **Signing & Capabilities**, and choose your Apple ID under **Team**. A free Apple ID works; a free-account install expires after 7 days, and you re-run from Xcode to renew it.
4. Press **Run** (▶). The first time, on the iPhone go to *Settings → General → VPN & Device Management* and trust your developer profile.

## Install it on an iPad (no Mac needed)
Copy the `Edge Editor.swiftpm` folder to the iPad (via iCloud Drive), open it in **Swift Playgrounds**, and tap ▶.

## Using it
- Turn on the AX-Edge, open the app, tap **Pair over Bluetooth** and pick the AX-Edge from the list, then tap **Done**. The editor connects on its own.
- No keytar nearby? Tap **▶ Demo** to use a simulated keytar and an on-screen keyboard.
- Swipe left and right between layers. Tap ☰ for the program list.

## Updating the editor UI
`EditorHTML.swift` is generated from `AX-Edge Editor.html` (the desktop version). Regenerate it with `build.py --swift` after changing the desktop editor.
