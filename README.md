<p align="center">
  <img src="icon.png" width="128" alt="TickTint icon">
</p>

<h1 align="center">TickTint</h1>

<p align="center">A jailbreak tweak to change the delivered and read double-check colors in WhatsApp chats, the Chats list, and Message Info.</p>

<p align="center">
  <a href="https://github.com/liamschwie/TickTint/releases"><img src="https://img.shields.io/github/v/release/liamschwie/TickTint?include_prereleases&label=release&color=7c3aed" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/iOS-15.0%2B-7c3aed" alt="iOS 15.0+">
  <img src="https://img.shields.io/badge/jailbreak-rootful%20%7C%20rootless%20%7C%20roothide-7c3aed" alt="Rootful, rootless and RootHide">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPLv3-7c3aed" alt="GPLv3"></a>
</p>

## How It Works

WhatsApp draws its message checks from an icon font. TickTint changes the foreground color of the delivered and read glyphs when WhatsApp creates or updates them. The single check and the underlying delivery and read states are left alone.

Open **Settings → TickTint** and tap **Delivered** or **Read** to choose a color with the iOS color picker. The rows show the current colors. The defaults are pink for delivered and green for read. Fully close and reopen WhatsApp to apply changes.

## Compatible Versions

TickTint has been tested with WhatsApp 26.45.75. WhatsApp may change the glyphs or the methods used to draw them in other versions.

## Installation

### From a .deb (Releases)

1. Download the package for your jailbreak from [Releases](https://github.com/liamschwie/TickTint/releases):

   | Jailbreak | Package ends in |
   | --- | --- |
   | Rootless (Dopamine, palera1n) | `_iphoneos-arm64.deb` |
   | RootHide (Dopamine RootHide, Relaxin) | `_iphoneos-arm64e.deb` |
   | Rootful (unc0ver, checkra1n, palera1n rootful) | `_iphoneos-arm.deb` |

2. Install it with Sileo, Zebra, or Filza.
3. Close and reopen Settings to see TickTint, then fully restart WhatsApp.

### Building from source

Requires [Theos](https://theos.dev/docs/installation). RootHide packages also need [RootHide Theos](https://github.com/roothide/theos).

```bash
git clone https://github.com/liamschwie/TickTint.git
cd TickTint
make package FINALPACKAGE=1    # rootless package in packages/
./scripts/build-release.sh     # rootful, rootless and RootHide packages in packages/
```

## Technical Details

The tweak hooks three things:

1. **`WAMessageStatusSlice attributedStringForSliceModel:footerStatus:messageType:hidesPendingClock:`** — Colors the double check in individual chat bubbles. Footer status `5` is delivered and `6` is read.
2. **`WAMessage prefixForMessageWithFont:senderName:includeMessageStatus:includingIconStatusV3:includingMessageTypeSymbol:preferRTL:`** — Colors the check in the Chats list message preview.
3. **`WAReceiptTableViewCell setReceiptType:forUserJID:forMessage:`** — Colors the Delivered and Read checks on Message Info.

The Settings pane stores colors in `Library/Preferences/com.liamschwie.ticktint.plist` under the jailbreak root (`/var/jb` on rootless), a file sandboxed WhatsApp can read. When upgrading, the installer carries existing colors into that file. WhatsApp reads preferences once at launch. The hooks run only while WhatsApp creates message text or updates a receipt cell; the tweak has no timer, polling, or background work.

## Requirements

- Jailbroken iOS 15.0 or later (rootful, rootless, or RootHide)
- A tweak injection platform such as ElleKit, Substitute, or Substrate
- WhatsApp 26.45.75
- PreferenceLoader for the Settings pane

## License

This project is made available under the [GNU GPLv3](LICENSE).

<sub>Made by [liamschwie](https://github.com/liamschwie) · [More tweaks](https://github.com/search?q=user%3Aliamschwie+topic%3Ajailbreak-tweak&type=repositories)</sub>
