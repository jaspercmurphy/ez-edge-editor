# EZ Edge Editor

A simpler sound editor for the Roland AX-Edge keytar. It runs in the browser and as an iPhone and iPad app.

- [Use it in the browser](https://jetpackjuggler.github.io/ez-edge-editor/app/) (Chrome or Edge on a computer, or Chrome on Android, where it can be installed as an app; the demo works in any browser)
- [Get the iPhone and iPad app](https://apps.apple.com/app/id6850044964)
- [Help and privacy](https://jetpackjuggler.github.io/ez-edge-editor/)

The code here can be newer than the released app and web version. Features that are not released yet have only been tested on the built-in simulated keytar, so back up your keytar before you save to it.

## Build

You need Python 3.9 or later. There is nothing else to install.

```
python3 src/build.py
```

This makes `src/index.html` (the editor) and `src/phone.html` (the phone layout in a frame, for checking on a computer). Open `src/index.html` in Chrome and press Demo to try it without a keytar.

- iOS app: open `ios/Edge Editor.swiftpm` in Xcode or Swift Playgrounds. After changing the editor, run `python3 src/build.py --swift "ios/Edge Editor.swiftpm/EditorHTML.swift"`.
- Web version: `python3 src/build.py --web app/index.html`. This also writes the manifest, service worker and icons beside it. If you host it at another address, change `id` in `src/web/manifest.webmanifest`.

## Where things are

- `src/app.html`: the editor
- `src/features.js`, `src/features.css`: tone editor, user tones, arranging programs, set lists, ZENOLOGY import
- `src/simple.js`, `src/simple.css`: simple mode
- `src/web/`: what makes the web version installable (manifest, offline copy, install option)
- `src/lang/`: the 12 translations; see its README before changing any text
- `ios/`: the iPhone and iPad app

## License

[MIT](LICENSE). Parts come from ax-edge-editor by Kryštof Andráš, also MIT: see [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

EZ Edge Editor is an independent app. It is not made, endorsed or supported by Roland Corporation. Roland and AX-Edge are trademarks of Roland Corporation.
