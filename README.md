# AFKFlash

**Notice when World of Warcraft marks you AFK, even if the game is in the background.** AFKFlash flashes the taskbar icon and shows an in-game popup. It does not simulate input or keep you online.

[Install from CurseForge](https://www.curseforge.com/wow/addons/afkflash-continued) · [Download a release](https://github.com/balu100/AFKFlash/releases/latest) · [Changelog](CHANGELOG.md)

## Quick start

1. Install through CurseForge, or extract the release ZIP into `World of Warcraft/_retail_/Interface/AddOns/`. The result should be `AddOns/AFKFlash/AFKFlash.toc`, with the Lua files alongside it.
2. Log in and run `/afkflash status` to see which alerts are enabled. Initial alerts and the reminder are on by default; return whispers are off.

**Compatibility:** Maintainer-tested on Retail 12.0.0–12.2.0, including the 12.2.0 PTR. Later patches are not verified.

## What it does

- **On AFK:** flashes the client icon and shows a popup.
- **Still AFK:** when enabled, shows a reminder about 20 minutes after detection. This is measured from detection, not a countdown to logout. WoW controls the actual logout time. Reloading or logging in again can restart the estimate.
- **Optional whispers:** can send alerts to a character you configure. Whispers are skipped while chat is restricted, and AFK whispers are skipped when the existing `autoClearAFK` setting could clear AFK. The addon never changes that setting.
- **Back at the keyboard:** only clicking **I'm back!** clears AFK. Dismissing the popup does not.

## Commands

| Command | Action |
| --- | --- |
| `/afkflash` · `/afkflash status` | Show help or the current settings |
| `/afkflash toggle-afk-alert` | Toggle the initial popup, flash, and configured whisper |
| `/afkflash toggle-logout-alert` | Toggle the estimated reminder |
| `/afkflash toggle-return-alert` | Toggle the return whisper |
| `/afkflash set-whisper-target Character-Realm` | Set the whisper recipient |
| `/afkflash set-whisper-target` | Disable whispers |

Settings are saved account-wide. If the game restricts AFK or chat data, the addon waits for a readable state. Version 1.1.2 rechecks AFK when the restriction ends and can show an overdue reminder without polling.

## Source and credits

[`handlers.lua`](handlers.lua) handles AFK transitions and reminder timing; [`dialogs.lua`](dialogs.lua) defines the popups. Original addon by **dressmachine**. The [original CurseForge project](https://www.curseforge.com/wow/addons/afkflash) is listed as All Rights Reserved. Public source visibility is not an open-source license, and this continuation does not grant redistribution rights.
