local _, ns = ...

-- [conjureSpellID] = { itemID, ... }, -- Conjured item
ns.CONJURED_ITEM_IDS_BY_SPELL = {
	[11730] = { 9421 }, -- Major Healthstone
	[11729] = { 5510 }, -- Greater Healthstone
	[5699] = { 5509 }, -- Healthstone
	[6202] = { 5511 }, -- Lesser Healthstone
	[6201] = { 5512 }, -- Minor Healthstone
	[10054] = { 8008 }, -- Conjure Mana Ruby
	[10053] = { 8007 }, -- Conjure Mana Citrine
	[3552] = { 5513 }, -- Conjure Mana Jade
	[759] = { 5514 }, -- Conjure Mana Agate
}

--[[
How We Got the Data

Last Validated
	2026-12-10, wago.tools, WoW Forever 1.60.1.71346

Notes
	- Conjure spell ID to the items it makes, read by GetSmartSpell (Features/Macros/Smart-Spell.lua) when it is called with checkUnique. Conjured stones are unique in bags, so a rank whose item the player already holds is skipped and the macro conjures the next rank down instead of failing on a duplicate.
	- Each Create Healthstone rank and each Mana Gem spell makes exactly one item here. Elsewhere the Improved Healthstone talent's ranks made two stronger copies of each stone (19004 to 19013); WoW Forever is held to have removed the talent, and each base stone here already restores what its top copy restores, so the copies are left out. This client's Talent table still lists Improved Healthstone (18692, 18693) in the Demonology tree, though, so whether the talent is live is for an in-game check.
	- The Create Healthstone ranks make their stone by a server script, so the client's tables can't show which item each makes; the rows pair each rank with the base stone of its tier by name and use level.
	- Soulstones have no rows here on purpose: they share a 30-minute use cooldown that matches the buff duration, so only one stone can ever be deployed at a time, and conjuring a lower rank while holding the best one would just waste a soul shard. The Soulstone resolver runs with checkUnique off and always offers the best known conjure.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/SpellName?build=1.60.1.71346
	https://wago.tools/db2/SpellEffect?build=1.60.1.71346
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/ItemSparse?build=1.60.1.71346
	https://wago.tools/db2/ItemEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71346
	https://wago.tools/db2/Talent?build=1.60.1.71346

QuestieDB
	None.
]]
