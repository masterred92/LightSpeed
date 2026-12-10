-- Speed of Light: Infusion of Light counter for Holy Paladins on WoW: Forever. Written from scratch (MIT).
--
-- Forever's talent (official Paladin deep dive; wowforeverbuilder, client text): Holy Shock and Flash of Light critical
-- hits cut the cast time of your next Holy Light within 15 sec by 0.5/1.0 sec. Client data (wago.tools db2, build
-- 1.60.1.71037): the cast-time buff is 437063 (15 sec, one charge, -1 sec; 53672 is the old
-- Wrath-era buff of the same name and does not apply here). Holy Light ranks 635, 639, 647, 1026, 1042, 3472,
-- 10328, 10329, 19968, 19980-19982, 25292, 1313348-1313352; Flash of Light 19750, 19939-19943, 19993, 412020,
-- 1313342-1313346; Holy Shock 20473, 20929, 20930, 25902, 25903, 25911-25914, 1311606 (cast), plus meter-only
-- damage and heal parts 1311604 and 1311605.
--
-- What it counts: Infusions gained, fast Holy Lights cast on one, Infusions lost (ran out after 15 sec, or a new crit
-- landed on one you hadn't used), and how many Holy Shocks and Flashes of Light it took per Infusion. After combat:
-- Holy Light's share of your healing and its average. When the buff is hidden in combat, a Holy Light is "infused"
-- when its cast time is shorter than the normal one the addon learns from your casts ("speed" mode).
local _, ns = ...
local L = ns.Core.L
local S = {}
ns.SPEC = S

S.id, S.title, S.class, S.specSkillLine = "LightSpeed", "Speed of Light", "PALADIN", 594
S.global, S.db = "KennyLightSpeed", "KennyLightSpeedDB"
S.slash = { "/lspeed", "/lightspeed" }
S.frameIcon = "Interface\\Icons\\Spell_Holy_HolyBolt"
S.HOLY_LIGHT = { 635, 639, 647, 1026, 1042, 3472, 10328, 10329, 19968, 19980, 19981, 19982, 25292, 1313348, 1313349, 1313350, 1313351, 1313352 }
S.FLASH = { 19750, 19939, 19940, 19941, 19942, 19943, 19993, 412020, 1313342, 1313343, 1313344, 1313345, 1313346 }
S.SHOCK = { 20473, 20929, 20930, 25902, 25903, 25911, 25912, 25913, 25914, 1311604, 1311605, 1311606 }
S.proc = { auras = { 437063 }, auraNames = { ["Infusion of Light"] = true }, max = 1, seconds = 15, overwrite = true }
S.speedMode = "speed"
S.counters = { "lights", "slowlights", "shocks", "flashes" }
S.meter = { type = "healing", main = "light", avgOf = "lights", mainName = L["Holy Light"],
  groups = { { key = "light", label = L["Holy Light"], ids = S.HOLY_LIGHT },
             { key = "flash", label = L["Flash"], ids = S.FLASH, show = true },
             { key = "shock", label = L["Shock"], ids = S.SHOCK, show = true } } }
S.text = { up = L["INFUSION!"], spent = L["SPEED OF LIGHT!"], wasted = L["INFUSION LOST"], wastedShort = L["LOST"], waiting = L["Waiting for Infusion of Light..."],
  gainedL = L["Infusions"], spentL = L["fast"], classOnly = L["this box only shows on a Paladin."],
  noLine = L["No Holy Light meter line: counting procs only."] }
S.sounds = { light = 569383, holybolt = 569402, judgement = 568169 }
S.theme = { frame = "E07BAA", title = "FFE6F2", accent = "FFF4C2", bg = { 0.06, 0.04, 0.05 }, sound = 569383, order = { 594, 267, 184 },
  trees = { [594] = { accent = "FFF4C2", sound = 569383 }, [267] = { accent = "E8C060", sound = 568491 },
            [184] = { accent = "FFB000", sound = 568169 } } }

local HL, FL, SH = {}, {}, {}
for _, id in ipairs(S.HOLY_LIGHT) do HL[id] = true end
for _, id in ipairs(S.FLASH) do FL[id] = true end
for _, id in ipairs(S.SHOCK) do SH[id] = true end
local function isHL(E, id) return HL[id] or E.Like(id, 635) end
local function isFL(E, id) return FL[id] or E.Like(id, 19750) end
local function isSH(E, id) return SH[id] or E.Like(id, 20473) end
local pending = {}
local FAST_MS = 400 -- rank 1 takes 500 ms off; anything this much shorter than normal was infused

function S.OnCastStart(E, spellID, guid)
  if not isHL(E, spellID) then return end
  local ct = E.CastTime(spellID)
  E.NoteBase("light", ct)
  local base = E.ExpectedBase("light")
  if E.mode == "aura" then pending[guid or "?"] = E.proc.up
  elseif ct and base then pending[guid or "?"] = ct <= base - FAST_MS end
end

function S.OnCast(E, spellID, guid)
  if isFL(E, spellID) then E.Bump("flashes") return end
  if isSH(E, spellID) then E.Bump("shocks") return end
  if not isHL(E, spellID) then return end
  local fast = pending[guid or "?"]
  pending[guid or "?"] = nil
  E.Bump("lights")
  if fast == nil and E.mode == "aura" then fast = E.proc.up end
  if fast then E.Spend(1) elseif fast == false then E.Bump("slowlights") end
end

function S.OnCastCancel(_, guid) pending[guid or "?"] = nil end

function S.OnLogin(E) E.NoteBase("light", E.CastTime(635)) end

function S.FightLine(_, f)
  local feeders = (f.shocks or 0) + (f.flashes or 0)
  local per = (f.gained or 0) > 0 and ("%.1f"):format(feeders / f.gained) or "-"
  return ("|cffffd100%s:|r %d %s, %d %s  %s %s"):format(L["Feeders"], f.shocks or 0, L["Shock"], f.flashes or 0, L["Flash"],
    L["per Infusion"], per)
end
function S.StateLines(E) return { ("Holy Light normal cast time learned: %s ms"):format(tostring(E.Base("light"))) } end
