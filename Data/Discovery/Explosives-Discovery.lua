local _, ns = ...

if not ns.IS_DISCOVERY then
	return
end

-- [ID] = {Min Damage, Max Damage, Engineering Skill, Required Spell ID}, -- Name
ns.EXPLOSIVES = {
	[4380] = { 85, 115, 140 }, -- Big Bronze Bomb
	[4394] = { 149, 201, 190 }, -- Big Iron Bomb
	[4365] = { 51, 69, 75 }, -- Coarse Dynamite
	[16005] = { 225, 675, 285 }, -- Dark Iron Bomb
	[18641] = { 340, 460, 250 }, -- Dense Dynamite
	[6714] = { 51, 69, 0 }, -- Ez-Thro Dynamite
	[18588] = { 213, 287, 0 }, -- Ez-Thro Dynamite II
	[215168] = { 112, 188, 0 }, -- Ez-Thro Radiation Bomb
	[10646] = { 450, 750, 205 }, -- Goblin Sapper Charge
	[4378] = { 128, 172, 125 }, -- Heavy Dynamite
	[10562] = { 255, 345, 235 }, -- Hi-Explosive Bomb
	[215127] = { 150, 250, 200 }, -- High-Yield Radiation Bomb
	[4390] = { 132, 218, 175 }, -- Iron Grenade
	[4370] = { 43, 57, 105 }, -- Large Copper Bomb
	[10514] = { 149, 201, 205 }, -- Mithril Frag Bomb
	[233986] = { 530, 670, 0 }, -- Obsidian Bomb
	[4360] = { 22, 28, 30 }, -- Rough Copper Bomb
	[4358] = { 26, 34, 1 }, -- Rough Dynamite
	[4374] = { 73, 97, 120 }, -- Small Bronze Bomb
	[10507] = { 213, 287, 175 }, -- Solid Dynamite
	[10586] = { 340, 460, 225 }, -- The Big One
	[233985] = { 650, 950, 0 }, -- The Fumigator
	[15993] = { 300, 500, 260 }, -- Thorium Grenade
}

--[[
How We Got the Data

Last Validated
	2026-12-10, wago.tools, Season of Discovery 1.15.9.71313

Notes
	- Every Engineering explosive this client knows that deals damage, read by the item cache (Features/Item-Cache.lua) for the Explosive macro. The family is the items sharing Coarse Dynamite's (4365) use category and its class and subclass (Trade Goods, Explosives).
	- Min Damage and Max Damage are the use spell's damage range. Engineering Skill is the rank the tooltip requires (0 for none). Required Spell ID, where present, is the Goblin or Gnomish specialization the item needs; no row on this client carries one.
	- Items that share the explosive cooldown but aren't crafted explosives are left out: the Portable Bronze Mortar (a reusable device), Goblin Fishing Pole, Flash Bundle, Explosive Rocket, Magic Candle, Brimstone, Fertile Bulb, M73 Frag Grenade, and the quest items (Crystal Charge, the Holy Waters).
	- The Fumigator (233985) and Obsidian Bomb (233986) came from the Classic Era tables on wago.tools (build 1.15.9.70003), and the Season of Discovery report confirms them. The Fumigator also hurts its user and deals extra damage to Silithid in Silithus; neither requires Engineering.
	- High-Yield Radiation Bomb (215127) and Ez-Thro Radiation Bomb (215168) are Season of Discovery's Gnomeregan bombs, made by the Engineering spells 435964 and 435966 from schematics a vendor sells (QuestieDB). Their damage, class, subclass and use category came from this client's tables on wago.tools (build 1.15.9.70576), and the Season of Discovery Validate Data run confirms them: High-Yield requires level 35 and Engineering 200, Ez-Thro level 40 and no Engineering.
	- Arcane Megabomb (233984) shares the family's use category, class and subclass, but its spell drains mana instead of dealing damage, so it is left out, as Arcane Bomb (16040) is.
	- Explosive Sheep (4384), Goblin Land Mine (4395) and Flash Bomb (4852) share the family's use category, class and subclass too, but their own spells deal no damage (they summon a creature or stun), so they are left out, as is Test Sapper Charge (23418).
	- At build 1.15.9.71313 the two radiation bombs still have their Item rows (required levels 35 and 40), their use spells with the same damage, and their crafting spells on the Engineering skill line, but ItemSparse has no row for either, so no name or Engineering rank. Their names and Engineering ranks rest on build 1.15.9.70576 and the Season of Discovery Validate Data run.

SQL (CMaNGOS)
	Database not recorded.

	SELECT CONCAT(
	    '[', entry, '] = {',
	    MinDamage, ', ', MaxDamage, ', ', RequiredSkillRank,
	    CASE WHEN requiredspell <> 0 THEN CONCAT(', ', requiredspell) ELSE '' END,
	    '}, -- ', name
	) AS LuaLine
	FROM (
	    SELECT
	      i.entry, i.name, i.RequiredSkillRank, i.requiredspell,
	      CASE
	        WHEN s.Effect1 = 2 THEN s.EffectBasePoints1 + 1
	        WHEN s.Effect2 = 2 THEN s.EffectBasePoints2 + 1
	        WHEN s.Effect3 = 2 THEN s.EffectBasePoints3 + 1
	      END AS MinDamage,
	      CASE
	        WHEN s.Effect1 = 2 THEN s.EffectBasePoints1 + s.EffectDieSides1
	        WHEN s.Effect2 = 2 THEN s.EffectBasePoints2 + s.EffectDieSides2
	        WHEN s.Effect3 = 2 THEN s.EffectBasePoints3 + s.EffectDieSides3
	      END AS MaxDamage
	    FROM item_template i
	    JOIN spell_template s ON s.Id = i.spellid_1
	    JOIN (
	        SELECT spellcategory_1 AS cat, class AS cls, subclass AS sub
	        FROM item_template WHERE entry = 4365
	    ) ref
	      ON i.spellcategory_1 = ref.cat AND i.class = ref.cls AND i.subclass = ref.sub
	    WHERE i.name NOT LIKE '%Test%'
	      AND i.name NOT LIKE '%[PH]%'
	      AND (s.Effect1 = 2 OR s.Effect2 = 2 OR s.Effect3 = 2)
	) t
	ORDER BY name;

Wowhead
	https://www.wowhead.com/classic/item=215127
	https://www.wowhead.com/classic/item=215168

wago.tools
	https://wago.tools/db2/Item?build=1.15.9.71313
	https://wago.tools/db2/ItemSparse?build=1.15.9.71313
	https://wago.tools/db2/ItemEffect?build=1.15.9.71313
	https://wago.tools/db2/Spell?build=1.15.9.71313
	https://wago.tools/db2/SpellName?build=1.15.9.71313
	https://wago.tools/db2/SpellEffect?build=1.15.9.71313
	https://wago.tools/db2/SkillLineAbility?build=1.15.9.71313
	https://wago.tools/db2/ItemSparse?build=1.15.9.70576

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Sod/sodBaseItems.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicItemDB.lua
]]
