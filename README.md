# AFKFlash

A lightweight World of Warcraft Retail addon that flashes the client icon and shows a popup on entering AFK. It does not simulate input, keep the player online, or change the game's AFK settings.

## Compatibility and installation

Maintainer-tested on WoW Retail 12.0.0–12.2.0 (including the 12.2.0 PTR). Later 12.x patches are expected to work if the relevant APIs remain compatible, but are not yet verified. Extract to `World of Warcraft/_retail_/Interface/AddOns/AFKFlash/` so that AFKFlash.toc and all five Lua modules listed by it are directly inside the addon directory.

## Features

- Taskbar flash and in-game popup upon entering AFK.
- Optional reminder approximately 20 minutes after detection; actual logout timing is controlled by the game and is not guaranteed.
- Optional whisper notifications to a configured character. AFK whispers are skipped if your existing autoClearAFK setting could clear AFK, and whispers are skipped during chat restrictions. The addon never changes the CVar.
- The popup's "I'm back!" button clears AFK only when clicked by the player. Dismiss does not change AFK.
- Repeated player flag events do not restart an existing timer. Reloads and relogs can restart the estimate.

## Commands

| Command | Function |
| --- | --- |
| /afkflash | Help |
| /afkflash status | Show settings |
| /afkflash toggle-afk-alert | Toggle initial popup/flash/whisper |
| /afkflash toggle-logout-alert | Toggle estimated logout reminder |
| /afkflash toggle-return-alert | Toggle return whisper |
| /afkflash set-whisper-target Character-Realm | Configure recipient |
| /afkflash set-whisper-target | Disable whispers |

Settings are saved account-wide. Initial and logout alerts default on; return whispers default off. On restricted/secret AFK data the addon waits for a readable state rather than attempting to bypass restrictions.

## Credits

Original creator: **dressmachine**. Existing TOC author attribution is retained.

## Source and redistribution

The original [AFKFlash project by dressmachine](https://www.curseforge.com/wow/addons/afkflash) is listed as All Rights Reserved. No separate redistribution permission has been verified here; do not infer an open-source license from this repository's public visibility. The maintainer has reported live-client compatibility, but this release does not establish a new license or grant redistribution rights.
