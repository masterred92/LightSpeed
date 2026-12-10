# Speed of Light: store text (CurseForge / Wago)

## Summary (under 100 characters)
Infusion of Light counter for Holy Paladins: fast Holy Lights, lost Infusions, share.

## Description
**Speed of Light** is a small Infusion of Light counter for Holy Paladins on WoW: Forever.

Infusion of Light counter for Holy Paladins: flashes INFUSION! after a Holy Shock or Flash of Light crit, counts fast Holy Lights, Infusions overwritten or expired, then Holy Light's healing share and average from the game's own meter.

### How the numbers work
- Holy Shock and Flash of Light crits cut the cast time of your next Holy Light within 15 seconds by 0.5/1.0 sec.
- Every Holy Light is counted as **fast** (cast on an Infusion) or normal. Holy Shocks and Flashes of Light are counted too, with how many it took per Infusion.
- **Wasted** Infusions: a new crit landing on one you hadn't used (overwritten), and Infusions that run out.
- After combat: Holy Light's share of your healing and its average heal, with Flash of Light and Holy Shock, from Blizzard's own meter.
- When the client hides the buff in combat, Speed of Light tells a fast Holy Light by its cast time (at least 0.4 sec under the normal one it learns from your own casts). Gains and wasted Infusions are only counted when the buff can be seen. When the buff is hidden, the learned normal cast time is scaled by UnitSpellHaste when that stat can be read. In combat the game may hide it, so a haste change mid-fight can be misread until it can be read again.

Nothing is guessed: damage and healing come from Blizzard's own meter after the fight, because the game keeps them secret during it.

### Features
- INFUSION! flash with the seconds left
- Fast and normal Holy Light tally
- Holy Shocks and Flashes of Light per Infusion
- Overwritten and expired Infusions counted as wasted
- Holy Light healing share and average after every fight
- Fight and session counts that survive a reload
- Finds its own spell IDs on the first proc (by name and behaviour) and remembers them, nothing to set up
- Idle fade, compact strip, click-through and a right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's. No libraries to install.

### Slash commands
- `/lspeed` (or `/lightspeed`): help
- `/lspeed test`: 10-second preview of the proc look
- `/lspeed lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size [w] [h]`, `show` / `hide`
- `/lspeed sound every|spend|record|off`, `/lspeed soundfile theme|<name>`
- `/lspeed fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/lspeed meter`: what the damage meter shows for your last fight
- `/lspeed relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/lspeed learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/lspeed theme`, `debug`, `report`, `reset` (clears the session)
