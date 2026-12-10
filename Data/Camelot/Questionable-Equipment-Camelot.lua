local _, ns = ...

-- [itemID] = true, -- Item Name
ns.QUESTIONABLE_EQUIPMENT = {
	[11122] = true, -- Carrot on a Stick
	[274648] = true, -- The Desert Rose
}

--[[
How We Got the Data

Last Validated
	2026-12-10, wago.tools, WoW Forever 1.60.1.71346

Notes
	- Items that are fine to own and wrong to be wearing when a pull starts, read by the Non-combat Gear Equipped check in Features/Readiness-Report-Probes.lua.
	- This table is the exceptions, not the list. Nearly everything worth catching is a whole weapon subclass (every fishing pole, mining pick and skinning knife, the tournament lances), and the check answers those from the equipped item's own class and subclass, so they need no rows here and a pole added later is covered the day it ships. What is left is the handful that share a subclass with real gear: trinkets. No property tells a mount-speed trinket from a raid trinket, so those are named.
	- The named trinkets are every trinket (InventoryType 12) whose equip spell raises mounted speed on this build (SpellEffect aura 130), added 2026-12-10: Carrot on a Stick (11122), a reward from Gahz'rilla (quest 2770) in QuestieDB, and WoW Forever's own The Desert Rose (274648), which raises mount speed in desert areas and drops from Sergeant Bly (NPC 7604) in QuestieDB's Forever item base. Neither has an ItemSparse row on this build, so their names come from QuestieDB. Trinkets that raise only running or swimming speed (Nifty Stopwatch, Hyjal Postal Clasp) are combat or travel effects, not mounted speed, and are left out.

SQL (CMaNGOS)
	TODO: Add SQL Query

Wowhead
	None.

wago.tools
	https://wago.tools/db2/Item?build=1.60.1.71346
	https://wago.tools/db2/ItemSparse?build=1.60.1.71346
	https://wago.tools/db2/ItemEffect?build=1.60.1.71346
	https://wago.tools/db2/ItemXItemEffect?build=1.60.1.71346
	https://wago.tools/db2/Spell?build=1.60.1.71346
	https://wago.tools/db2/SpellEffect?build=1.60.1.71346

QuestieDB
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicItemDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicQuestDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/data/Classic/classicNpcDB.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseItem.lua
	https://raw.githubusercontent.com/Questie/QuestieDB/master/src/corrections/Forever/generated/foreverBaseQuest.lua
]]
