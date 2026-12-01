# Speed of Light

`/lspeed history` shows recent observed proc and meter history. Unavailable readings remain unknown.

[![MasterRed](https://img.shields.io/badge/MasterRed-Play%20smarter%20%7C%20Know%20more-DB353A?labelColor=141416)](https://github.com/masterred92) ![WoW: Forever](https://img.shields.io/badge/WoW%3A%20Forever-Interface%2016001-C8A165?labelColor=141416) ![Independent developer](https://img.shields.io/badge/Independent-Developer-E7E7EA?labelColor=141416)

**Track Infusion of Light and fast Holy Lights.**

[Download on CurseForge](https://www.curseforge.com/wow/addons/speed-of-light) · [Explore MasterRed addons](https://github.com/masterred92)

## Quick start

1. Install the WoW: Forever version from CurseForge.
2. Enable the addon at character selection and enter the game on the appropriate class.
3. Type `/lspeed test` to preview the alert; see the slash commands below for configuration.

The public project name is Speed of Light; the repository, existing slash commands and saved settings retain their original identifiers.

## Overview

Infusion of Light counter for Holy Paladins: flashes INFUSION! after a Holy Shock or Flash of Light crit, counts fast Holy Lights, Infusions overwritten or expired, then Holy Light's healing share and average from the game's own meter.

Made for **WoW: Forever** (client 1.60.1, Interface 16001). It only shows for a Paladin; the colours and alert sound follow the talent tree you have the most points in.

## How the numbers work
- Holy Shock and Flash of Light crits cut the cast time of your next Holy Light within 15 seconds by 0.5/1.0 sec.
- Every Holy Light is counted as **fast** (cast on an Infusion) or normal. Holy Shocks and Flashes of Light are counted too, with how many it took per Infusion.
- **Wasted** Infusions: a new crit landing on one you hadn't used (overwritten), and Infusions that run out.
- After combat: Holy Light's share of your healing and its average heal, with Flash of Light and Holy Shock, from Blizzard's own meter.
- When the client hides the buff in combat, Speed of Light tells a fast Holy Light by its cast time (at least 0.4 sec under the normal one it learns from your own casts). Gains and wasted Infusions are only counted when the buff can be seen. When the buff is hidden, the learned normal cast time is scaled by UnitSpellHaste when that stat can be read. In combat the game may hide it, so a haste change mid-fight can be misread until it can be read again.

Damage and healing numbers are never guessed: in combat the game keeps them secret from addons, so they are read from Blizzard's own meter once the fight ends. If a number can't be read, the box says so.

## Features
- INFUSION! flash with the seconds left
- Fast and normal Holy Light tally
- Holy Shocks and Flashes of Light per Infusion
- Overwritten and expired Infusions counted as wasted
- Holy Light healing share and average after every fight
- Fight and session counts, saved between sessions (`KennyLightSpeedDB`)
- Finds its own spell IDs: on the first proc it matches the real buff or cast by name and behaviour and saves it, so nothing needs setting up
- Idle fade, compact strip, click-through when locked, right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's.

## Slash commands
- `/lspeed` (or `/lightspeed`): help
- `/lspeed test`: 10-second preview of the proc look
- `/lspeed lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size <w> <h>`, `show` / `hide`
- `/lspeed sound every|spend|record|off`, `/lspeed soundfile theme|<name>`
- `/lspeed fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/lspeed meter`: what the damage meter shows for your last fight
- `/lspeed relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/lspeed learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/lspeed theme`, `debug`, `report`, `reset` (clears the session)

## Development
`tests/run.sh <path to wow-ui-source, forever branch>` runs `luac -p`, luacheck, the locale check, the mock-client tests and the checks against Blizzard's Forever API docs.

## License
MIT, see [LICENSE](LICENSE).

## More from MasterRed

- [Reckoning Checkoning](https://github.com/masterred92/ReckoningCheckoning)
- [Nova Charge](https://github.com/masterred92/NovaCharge)
- [Complete addon collection](https://github.com/masterred92)

Independent project; not affiliated with Blizzard Entertainment.
