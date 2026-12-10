local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- [ID] = {Healing Amount, Mana Amount, {Allowed Zones} or nil, requiredAlchemy or nil}, -- Name
ns.POTIONS = {
	[18839] = { 700, 0 }, -- Combat Healing Potion
	[18841] = { 0, 900 }, -- Combat Mana Potion
	[23578] = { 0, 1350 }, -- Diet McWeaksauce
	[4596] = { 140, 0 }, -- Discolored Healing Potion
	[1072] = { 0, 280 }, -- Full Moonshine
	[1710] = { 455, 0 }, -- Greater Healing Potion
	[223914] = { 585, 0, { 1425, 1431, 1440, 1444 } }, -- Greater Healing Potion
	[6149] = { 0, 700 }, -- Greater Mana Potion
	[929] = { 280, 0 }, -- Healing Potion
	[858] = { 140, 0 }, -- Lesser Healing Potion
	[3385] = { 0, 280 }, -- Lesser Mana Potion
	[241650] = { 3750, 0 }, -- Major Discolored Healing Potion
	[17348] = { 980, 0, { 1459, 1460, 1461 } }, -- Major Healing Draught
	[13446] = { 1050, 0 }, -- Major Healing Potion
	[223913] = { 1350, 0, { 1425, 1431, 1440, 1444 } }, -- Major Healing Potion
	[17351] = { 0, 980, { 1459, 1460, 1461 } }, -- Major Mana Draught
	[13444] = { 0, 1350 }, -- Major Mana Potion
	[18253] = { 1440, 1440 }, -- Major Rejuvenation Potion
	[3827] = { 0, 455 }, -- Mana Potion
	[118] = { 70, 0 }, -- Minor Healing Potion
	[2455] = { 0, 140 }, -- Minor Mana Potion
	[2456] = { 90, 90 }, -- Minor Rejuvenation Potion
	[3087] = { 0, 140 }, -- Mug of Shimmer Stout
	[17349] = { 560, 0, { 1459, 1460, 1461 } }, -- Superior Healing Draught
	[3928] = { 700, 0 }, -- Superior Healing Potion
	[17352] = { 0, 560, { 1459, 1460, 1461 } }, -- Superior Mana Draught
	[13443] = { 0, 900 }, -- Superior Mana Potion
	[23579] = { 1050, 0 }, -- The McWeaksauce Classic
	[9144] = { 1, 1 }, -- Wildvine Potion
}

--[[
How We Got the Data

Last Validated
	2026-12-10, wago.tools, Season of Discovery 1.15.9.71313

Notes
	- Every potion this client knows that restores health or mana instantly on the potion cooldown, read by the item cache (Features/Item-Cache.lua) for the Health Potion and Mana Potion macros. Healing Amount and Mana Amount are each effect's low end; requiredAlchemy is the Alchemy rank the tooltip requires.
	- Allowed Zones are uiMapIDs. The draughts' text says they work only in PvP battlegrounds: 1459 Alterac Valley, 1460 Warsong Gulch, 1461 Arathi Basin.
	- Season of Discovery's Greater and Major Healing Potions (223914, 223913) work only in The Hinterlands, Ashenvale, Duskwood and Feralas, uiMapIDs 1425, 1440, 1431 and 1444. Their text doesn't say so, but each use spell's casting requirement on this client is area group 8228 (SpellCastingRequirements), whose four areas are those zones (AreaGroupMember, AreaTable) on those maps (UiMapAssignment); recorded 2026-12-10.
	- Holy Spring Water (737) is left out on purpose, an oddball on the potion cooldown. Potions that do something else (rage, speed, protection, invisibility) are not in this table.
	- Whipper Root Tuber (11951) is left out on purpose: its row is in Healthstones-Discovery.lua, since it shares the healthstone cooldown category.
	- The family is every item in the potion cooldown category (4) whose use spell heals or restores mana outright. Beyond these rows that finds Holy Spring Water, above, plus Deprecated Potion of Lesser Invulnerability (Fix) (2462), a placeholder, and 17350, which has no ItemSparse row and so no name; neither is in QuestieDB's Classic items, so both are likely unobtainable and left out.
	- Eye of the Storm (1956) is not a zone here: this client has none, and the draughts' text says only PvP battlegrounds.
	- Wildvine Potion (9144) is a Classic Era item the Classic Era report confirms, copied in; its 0 to 1,500 health and mana is entered as 1 and 1 so it ranks below every other potion. Season of Discovery's Greater and Major Healing Potions (223914, 223913) and Major Discolored Healing Potion (241650) came from the Classic Era tables on wago.tools (build 1.15.9.70003), pending a Season of Discovery Validate Data run.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=1.15.9.71313
	https://wago.tools/db2/ItemSparse?build=1.15.9.71313
	https://wago.tools/db2/ItemEffect?build=1.15.9.71313
	https://wago.tools/db2/Spell?build=1.15.9.71313
	https://wago.tools/db2/SpellName?build=1.15.9.71313
	https://wago.tools/db2/SpellEffect?build=1.15.9.71313
	https://wago.tools/db2/SpellCastingRequirements?build=1.15.9.71313
	https://wago.tools/db2/AreaGroupMember?build=1.15.9.71313
	https://wago.tools/db2/AreaTable?build=1.15.9.71313
	https://wago.tools/db2/UiMapAssignment?build=1.15.9.71313

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicItemDB.lua
]]
