## 1.1.1

- Preserve observed fight history across rapid pulls and resets. Bind damage-meter reads to a single observed session and leave ambiguous readings unavailable.

# Changelog

## 1.1.0
- Adds a `history` subcommand to the existing slash command: recent observed proc counts and readable meter values, retaining up to 100 fights across session resets. Unknown values remain unknown; duplicate finishes are ignored.

## 1.0.0
- First release: Infusion of Light counter for Holy Paladins on WoW: Forever.
- INFUSION! flash with the seconds left.
- Fast and normal Holy Light tally.
- Holy Shocks and Flashes of Light per Infusion.
- Overwritten and expired Infusions counted as wasted.
- Holy Light healing share and average after every fight.
- Detection picks itself at login and every pull: the Infusion of Light buff when the game lets addons read it, else Holy Light's cast time; `{c} debug` shows which one is in use.
- Auto-learn: on the first proc the addon matches the real buff or cast by name and behaviour, saves its spell ID and uses it from then on; the built-in IDs stay as fallbacks. `/lspeed relearn` forgets what it learned.
- Default box width 280 px; short labels so fight, session and meter lines fit without an ellipsis. The headline uses the addon's accent colour.
- Fight and session counts, idle fade, compact mode, click-through, right-click menu and learn mode.
