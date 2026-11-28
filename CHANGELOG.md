# Changelog

## 1.0.0
- First release: Infusion of Light counter for Holy Paladins on WoW: Forever.
- INFUSION! flash with the seconds left.
- Fast and normal Holy Light tally.
- Holy Shocks and Flashes of Light per Infusion.
- Overwritten and expired Infusions counted as wasted.
- Holy Light healing share and average after every fight.
- Detection picks itself at login and every pull: the Infusion of Light buff when the game lets addons read it, else the proc's own cast event or the Holy Light's cast time or cost; `/lspeed debug` shows which one is in use.
- Auto-learn: on the first proc the addon matches the real buff or cast by name and behaviour, saves its spell ID and uses it from then on; the built-in IDs stay as fallbacks. `/lspeed relearn` forgets what it learned.
- Fight and session counts, idle fade, compact mode, click-through, right-click menu and learn mode.
