-- Speed of Light: Infusions used on a fast Holy Light, lost to time or overwritten, feeders per Infusion, and the
-- cast-time read when the buff is hidden.
package.path = "./tests/?.lua;" .. package.path
local M = require("mock_wow")
M.install()
require("mock_spec").install(M)
local check = M.check
M.class = "PALADIN"; M.trees = { { 594, "Holy", 31 } }
M.castTimes[635] = 2500
M.readable()
local ns = M.loadAddon(".", "LightSpeed"); local E, S = ns.E, ns.SPEC
M.fire("PLAYER_LOGIN")
M.combatStart()
M.cast(20473); M.buff(437063, 1, 15)
M.cast(635, "hl1", true); M.unbuff(437063); M.advance(0.5)
check(E.fight.spent == 1 and E.fight.shocks == 1 and E.fight.wasted == 0, "Holy Shock crit, fast Holy Light")
M.cast(19750); M.buff(437063, 1, 15); M.advance(3); M.cast(19750); M.buff(437063, 1, 15)
check(E.fight.overwritten == 1, "second crit on an unused Infusion: overwritten")
M.advance(15); M.unbuff(437063); M.advance(0.5)
check(E.fight.expired == 1, "Infusion ran out")
M.cast(635, "hl2", true)
check(E.fight.slowlights == 1 and E.fight.lights == 2, "Holy Light without Infusion: normal speed")
check(S.FightLine(E, E.fight):find("1.0", 1, true), "3 feeders over 3 Infusions: 1.0 per Infusion")
M.combatEnd({ { 635, 2000 }, { 19750, 500 } }, 3000)
check(E.lastFight.groups.light == 2000 and E.lastFight.avg == 1000, "Holy Light healing share and average")
M.hidden(); E.EvaluateMode(); M.combatStart()
M.castTimes[635] = 2000; M.cast(635, "h1", true)
M.castTimes[635] = 2400; M.cast(635, "h2", true)
check(E.mode == "speed" and E.fight.spent == 1 and E.fight.slowlights == 1, "hidden buff: 2.0s Holy Light infused, 2.4s not")
M.done("test_LightSpeed")
