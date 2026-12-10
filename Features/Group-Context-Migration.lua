local _, ns = ...

--------------------------------------------------------------------------------
-- When to Use onto Checkboxes
--------------------------------------------------------------------------------

-- MIGRATION (no remove-after date: kept in the final release, see README-Notes.md)
--[[
    One-time upgrade shim. Should it ever come out, all three pieces go
    together:
      1. this file
      2. its line in all three flavor TOCs (Consumable-Connoisseur_Vanilla.toc,
         _TBC.toc and _Camelot.toc)
      3. the ns.MoveGroupSettingsOntoCheckboxes() call in Features/Core.lua
]]

--[[
    Each consumable's When to Use dropdown (<prefix>Mode: Buff Food, Scroll
    Buffs, Pet Food Buffs and Use Conjured Food & Water First) became one
    checkbox per group context (Solo, Party, Raid, Battleground;
    ns.GROUP_CONTEXTS) plus a level filter (<prefix>Level). What each mode did
    before carries over for battlegrounds, which used to count as a raid, and
    as a party or raid. Arenas now follow Battleground: they used to count as
    a party, and no single old answer covers both. In every profile:
      always    every box ticked
      solo      Solo only
      party     Party, Raid and Battleground ("When in a Party or Raid")
      raid      Raid and Battleground
      leveling  every box ticked, level filter When Leveling
      maxlevel  every box ticked, level filter When at Max Level
    An unknown mode reads as always, as the old dropdown's test read it.

    AceDB saves only what differs from the defaults, so an old key is present
    only when the player set it, and a missing one meant the old default,
    which the new defaults keep meaning. The active tables already carry the
    new defaults; a profile nobody has loaded yet gets only what differs, and
    AceDB fills in the rest when it loads. Each old key goes once it has moved,
    so a second login changes nothing.

    Called from InitializeSavedVariables in Features/Core.lua, right after
    AceDB loads and before any profile is copied onto another, so every copy
    is already in the new shape.
]]

local USE_WHEN_PREFIXES = { "buffFood", "scrolls", "petBuffFood", "conjuredFirst" }

-- The boxes each old mode leaves unticked.
local UNTICKED_BY_MODE = {
	solo = { "party", "raid", "battleground" },
	party = { "solo" },
	raid = { "solo", "party" },
}

local function SubTable(parent, key)
	local child = rawget(parent, key)
	if type(child) ~= "table" then
		child = {}
		rawset(parent, key, child)
	end
	return child
end

local function MoveUseWhen(profile)
	if type(profile) ~= "table" then
		return
	end
	for _, prefix in ipairs(USE_WHEN_PREFIXES) do
		local modeKey = prefix .. "Mode"
		local mode = rawget(profile, modeKey)
		if mode ~= nil then
			for _, context in ipairs(UNTICKED_BY_MODE[mode] or {}) do
				SubTable(profile, prefix .. "In")[context] = false
			end
			local level = (mode == "leveling" or mode == "maxlevel") and mode or "any"
			rawset(profile, prefix .. "Level", level)
			rawset(profile, modeKey, nil)
		end
	end
end

function ns.MoveGroupSettingsOntoCheckboxes()
	local saved = ns.db.sv
	if type(saved.profiles) == "table" then
		for _, profile in pairs(saved.profiles) do
			MoveUseWhen(profile)
		end
	end
end
