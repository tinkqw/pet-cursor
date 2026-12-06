# Pet Cursor

English | [简体中文](README.zh-CN.md)

Turn your Mac's mouse pointer into a pet. It has a different face for links, text, dragging and loading. Leave the mouse alone for 5 seconds and the pet starts dancing, then dozes off. It wakes up the moment you move.

Four pets are built in: an orange cat, a tuxedo cat, a border collie and a beagle. You can also add your own pet from a single AI-generated pose sheet.

![Four pets, each in 16 pointer states](docs/overview-en.png)

- macOS 13 or later, Intel and Apple silicon
- Lives in the menu bar. No system permissions, no network access, no data collection
- It replaces the pointers registered with macOS. Pointers that a web page or an app draws itself stay as they are, such as the cell crosshair in a web spreadsheet in Chrome

## Install

1. Download `PetCursor-Mac.zip` from [Releases](../../releases/latest), unzip it and drag Pet Cursor into Applications
2. Double-click to open it. The app isn't signed with an Apple Developer ID, so macOS blocks it the first time. Close the warning, then go to System Settings → Privacy & Security, scroll to the bottom and click Open Anyway
3. Your pointer changes right away and a small pet icon appears in the menu bar. Switching pets, turning dancing on or off and launching at login are all in that menu

Full steps, uninstalling and FAQ are in the [install guide](app/INSTALL.txt).

## Use your own pet

1. Menu bar icon → Switch Pet → Copy Image Prompt. In ChatGPT or Gemini, upload a photo of your pet, paste the prompt and generate a pose sheet with 4 columns and 5 rows
2. Back in the menu, choose Switch Pet → Add Pet…, pick that image and give it a name. A few seconds later it's your pointer

For custom pets the app draws the pointer symbols itself, so the click point is always exact whatever animal you use. The link, open hand and closed hand pointers use separate paw artwork, so the AI never has to draw a raised paw. The built-in pets keep their original poses.

## Build from source

You need Xcode Command Line Tools (`xcode-select --install`) and python3 with Pillow, which is only used to generate the app icon.

```bash
bash app/build_app.sh
```

The output goes to `dist/`: the app and a packaged `PetCursor-Mac.zip`. Every pet folder under `skins/` is bundled into the app.

## What's in the repo

| Path | Contents |
|---|---|
| `app/` | App source (Swift), build script, install guide |
| `skins/` | Built-in pets, one folder each |
| `tools/` | Early Python scripts for making skins. For new pets, use the app menu instead |

## License

MIT
