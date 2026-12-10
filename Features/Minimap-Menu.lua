local ADDON_NAME, ns = ...
local L = ns.L
local Kit = ns.MenuKit

local format = string.format

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

--[[
    Every row is a plain click, so a controller's cursor reaches all of it.
    Only what this character can use shows (Style Guide → MINIMAP MENU); the
    options panel still lists everything.
]]

local LIST_MAX = 8 -- The most rows the Restocker's orders or the Ignore List show before a "%d more" note

Kit.SetText({
	on = L["MENU_ON"],
	off = L["MENU_OFF"],
	toggle = L["MENU_TOGGLE"],
	more = L["MENU_MORE"],
	moreFeatures = L["MENU_MORE_FEATURES"],
	featuresOn = L["MENU_FEATURE_COUNT_ON"],
	featuresOff = L["MENU_FEATURE_COUNT_OFF"],
	count = L["ITEM_QUANTITY"],
	loading = L["LOADING_ITEM"],
	shortName = L["ADDON_SHORT_NAME"],
	clicks = { RightButton = L["MENU_CLICK_RIGHT"] },
})

--------------------------------------------------------------------------------
-- Actions
--------------------------------------------------------------------------------

-- Each Ignore List edit changes what the macros use, so it says so in chat.
local function IgnoreCurrentFood()
	local foodID = ns.bestFoodID
	if foodID and ns.IgnoreItem(foodID) then
		ns.PrintMessage(format(L["MESSAGE_IGNORE_ADDED"], ns.GetItemHyperlink(foodID)))
	end
end

local function UnignoreItem(itemID)
	if ns.UnignoreItem(itemID) then
		ns.PrintMessage(format(L["MESSAGE_IGNORE_REMOVED"], ns.GetItemHyperlink(itemID)))
	end
end

local function WipeIgnoreList()
	local cleared = ns.ClearIgnoreList()
	if cleared == 1 then
		ns.PrintMessage(L["MESSAGE_IGNORE_CLEARED_ONE"])
	elseif cleared > 1 then
		ns.PrintMessage(format(L["MESSAGE_IGNORE_CLEARED_MANY"], cleared))
	end
end

-- Asks first, in the options page's Clear List words; an empty list has nothing to ask about.
local function ClearIgnoreList()
	local ignoreList = ns.GetIgnoreList()
	if not ignoreList or next(ignoreList) == nil then
		return
	end
	Kit.Confirm(L["OPTIONS_IGNORE_CLEAR_CONFIRM"], function()
		WipeIgnoreList()
		Kit.AfterConfirm()
	end)
end

local function OpenOptions()
	ns:OpenOptionsPanel()
end

-- The same as a bare /crs: while the Restocker is off it only says so in chat.
local function OpenRestockList()
	ns.ToggleRestockWindow()
end

--------------------------------------------------------------------------------
-- Rows
--------------------------------------------------------------------------------

local function ItemRow(itemID, right, count)
	return { kind = "item", itemID = itemID, count = count, right = right }
end

-- An action row: blue. A pick that opens a window or panel closes the menu first.
local function ActionRow(label, run, closes)
	return { kind = "action", left = label, onClick = run, closes = closes }
end

local function NoItemNote(label)
	return { kind = "note", left = format(L["MESSAGE_NO_ITEM"], label) }
end

--------------------------------------------------------------------------------
-- Buff Food & Scrolls
--------------------------------------------------------------------------------

--[[
    What a switch that is on waits for while its When to Use does not hold:
    the level filter's label when that is what fails (When Leveling), and
    otherwise the contexts it is ticked for (Party, Raid), or Never with none.
    ns.LEVEL_FILTER_VALUES is read here rather than aliased at load, because
    Options/Options-Utilities.lua builds it after this file.
]]
local function WaitingLabel(settings, prefix)
	if ns.IsGroupContextOn(settings[prefix .. "In"]) then
		return ns.LEVEL_FILTER_VALUES[settings[prefix .. "Level"]] or L["MENU_OFF"]
	end
	local ticked = {}
	for _, context in ipairs(ns.GROUP_CONTEXTS) do
		if ns.IsGroupContextOn(settings[prefix .. "In"], context) then
			ticked[#ticked + 1] = L["GROUP_CONTEXT_" .. context:upper()]
		end
	end
	if #ticked == 0 then
		return L["GROUP_CONTEXT_NEVER"]
	end
	return table.concat(ticked, L["LIST_SEPARATOR"])
end

--[[
    The block's state and its color from its two switches: On while either is
    on and its When to Use (ns.IsUseWhenActive) holds, Off while both are off.
    One that is on while its When to Use does not hold (ticked for Raid only,
    and the player is solo) shows what it waits for instead, gray: the Food
    macro is not acting on it, and the word says when it will.
]]
local function BuffFoodScrollsState(settings)
	local waiting
	for _, switch in ipairs({ { settings.useBuffFood, "buffFood" }, { settings.useScrolls, "scrolls" } }) do
		if switch[1] then
			if ns.IsUseWhenActive(settings, switch[2]) then
				return L["MENU_ON"], "ON"
			end
			waiting = waiting or WaitingLabel(settings, switch[2])
		end
	end
	if waiting then
		return waiting, "MUTED"
	end
	return L["MENU_OFF"], "MUTED"
end

--[[
    Buff Food and Scroll Buffs as one pair: either one on turns both off, both
    off turns both on, so a click always lands them together; each keeps its
    own When to Use on the Macros page. It stays live while Macros is switched
    off, the maintainer's choice: these are settings for when it is back on.
]]
local function AddBuffFoodScrolls(entries)
	local feature = ns.FindFeature("BuffFoodScrolls")
	local settings = ns.db.profile
	local state, stateColor = BuffFoodScrollsState(settings)
	Kit.FeatureBlock(entries, {
		title = L[feature.name],
		state = state,
		stateColor = stateColor,
		description = format(L["MINIMAP_BUFF_FOOD_SCROLLS_DESCRIPTION_FORMAT"], ns.GetWellFedName()),
		toggle = {
			flip = function()
				feature.apply(not (settings.useBuffFood or settings.useScrolls))
			end,
		},
	})
end

--------------------------------------------------------------------------------
-- Current Food
--------------------------------------------------------------------------------

-- The food the button's icon shows, and a row to ignore it.
local function AddCurrentFood(entries)
	entries[#entries + 1] = { kind = "status", left = L["MINIMAP_BEST_FOOD"] }
	local foodID, foodLink = ns.bestFoodID, ns.bestFoodLink
	if not (foodID and foodLink) then
		entries[#entries + 1] = NoItemNote(L["LABEL_FOOD"])
		return
	end
	entries[#entries + 1] = ItemRow(foodID, nil, C_Item.GetItemCount(foodID))
	entries[#entries + 1] = ActionRow(L["MENU_IGNORE"], IgnoreCurrentFood)
end

--------------------------------------------------------------------------------
-- Class Macros
--------------------------------------------------------------------------------

local KnowsAny = ns.KnowsAny

-- The client's own name for the first spell on the list the player knows; nil when they know none.
local function KnownSpellName(spellList)
	for _, data in ipairs(spellList) do
		if ns.IsSpellKnown(data[1]) or ns.IsPlayerSpell(data[1]) then
			return C_Spell.GetSpellName(data[1])
		end
	end
	return nil
end

--[[
    Each builder returns its class's blocks in order, or nothing while the
    character has none: an item block ({ itemID, itemLink, slot, missingLabel })
    for each item the class's own macro will use, slot saying what it is for (a
    hand, or pet food), then a notes block ({ title, rows, note }) per macro. A
    row is { click, job } and is listed only for a spell the character knows.
]]
local function HunterNotes()
	if not ns.feedPetSpellName then
		return nil
	end

	local rows = { { L["MENU_CLICK_LEFT"], L["NOTE_PET_CALL_FEED_REVIVE"] } }
	if ns.mendPetSpellName then
		tinsert(rows, { L["NOTE_PET_MEND_CLICK"], ns.mendPetSpellName })
	end
	-- A long-named client's body can drop these branches to fit (BuildFeedPetBody); before the first build both show.
	if ns.feedPetKeepsRevive ~= false then
		tinsert(rows, { L["NOTE_HOLD_SHIFT"], L["NOTE_PET_FORCE_REVIVE"] })
	end
	if ns.feedPetKeepsDismiss ~= false then
		tinsert(rows, { L["NOTE_HOLD_CONTROL"], L["NOTE_PET_DISMISS"] })
	end

	return {
		{
			itemID = ns.bestPetFoodID,
			itemLink = ns.bestPetFoodLink,
			slot = L["LABEL_PET_FOOD"],
			missingLabel = L["LABEL_PET_FOOD"],
		},
		{ title = L["NOTE_MACRO_FEED_PET"], rows = rows },
	}
end

local function MageNotes()
	local spells = ns.CONJURE_SPELLS
	local knowsFoodOrWater = KnowsAny(spells.MageCreateFood) or KnowsAny(spells.MageCreateWater)
	local ritualName = KnownSpellName(spells.MageCreateTable)
	local blocks = {}

	if knowsFoodOrWater or ritualName then
		local rows = {}
		if knowsFoodOrWater then
			tinsert(rows, { L["MENU_CLICK_RIGHT"], L["NOTE_CONJURE"] })
		end
		if ritualName then
			tinsert(rows, { L["MENU_CLICK_MIDDLE"], ritualName })
		end
		tinsert(blocks, {
			title = L["NOTE_MACRO_FOOD_WATER"],
			rows = rows,
			note = knowsFoodOrWater and L["NOTE_MAGE_TARGET_LEVEL"] or nil,
		})
	end

	if KnowsAny(spells.MageCreateManaGem) then
		tinsert(blocks, {
			title = L["NOTE_MACRO_MANA_GEM"],
			rows = {
				{ L["MENU_CLICK_RIGHT"], L["NOTE_CONJURE"] },
				{ L["NOTE_RIGHT_CLICK_AGAIN"], L["NOTE_CONJURE_LOWER_RANK"] },
			},
		})
	end

	return blocks
end

local function WarlockNotes()
	local spells = ns.CONJURE_SPELLS
	local knowsHealthstone = KnowsAny(spells.WarlockCreateHealthstone)
	local ritualName = KnownSpellName(spells.WarlockCreateSoulwell)
	local blocks = {}

	if knowsHealthstone or ritualName then
		local rows = {}
		if knowsHealthstone then
			tinsert(rows, { L["MENU_CLICK_RIGHT"], L["NOTE_CREATE"] })
			tinsert(rows, { L["NOTE_RIGHT_CLICK_AGAIN"], L["NOTE_CREATE_LOWER_RANK"] })
		end
		if ritualName then
			tinsert(rows, { L["MENU_CLICK_MIDDLE"], ritualName })
		end
		tinsert(blocks, {
			title = L["NOTE_MACRO_HEALTHSTONE"],
			rows = rows,
			note = knowsHealthstone and L["NOTE_WARLOCK_TARGET_LEVEL"] or nil,
		})
	end

	if KnowsAny(spells.WarlockCreateSoulstone) then
		tinsert(blocks, {
			title = L["NOTE_MACRO_SOULSTONE"],
			rows = { { L["MENU_CLICK_RIGHT"], L["NOTE_CREATE"] } },
		})
	end

	return blocks
end

local function RogueNotes()
	if not (ns.IsSpellKnown(ns.POISONS_SPELL_ID) or ns.IsPlayerSpell(ns.POISONS_SPELL_ID)) then
		return nil
	end

	local mainID, mainLink = ns.GetBestPoisonForHand("main")
	local offID, offLink = ns.GetBestPoisonForHand("off")

	return {
		{ itemID = mainID, itemLink = mainLink, slot = MAINHANDSLOT, missingLabel = L["LABEL_POISON"] },
		{ itemID = offID, itemLink = offLink, slot = SECONDARYHANDSLOT, missingLabel = L["LABEL_POISON"] },
		{
			title = L["NOTE_MACRO_POISONS"],
			rows = {
				{ L["MENU_CLICK_LEFT"], L["NOTE_APPLY_OFF_HAND"] },
				{ L["MENU_CLICK_RIGHT"], L["NOTE_APPLY_MAIN_HAND"] },
				{ L["MENU_CLICK_MIDDLE"], L["NOTE_OPEN_POISONS_WINDOW"] },
			},
			note = L["NOTE_POISONS_REPLACED"],
		},
	}
end

local CLASS_NOTES = {
	HUNTER = HunterNotes,
	MAGE = MageNotes,
	ROGUE = RogueNotes,
	WARLOCK = WarlockNotes,
}

-- The client's name for the player's class, its token, and its blocks; nil when it has none.
local function ClassMacroNotes()
	local className, playerClass = UnitClass("player")
	local buildNotes = CLASS_NOTES[playerClass]
	local blocks = buildNotes and buildNotes()
	if not blocks or #blocks == 0 then
		return nil
	end
	return className, playerClass, blocks
end

local FLYOUTS = {}

--[[
    The class's macro notes, one section per macro. These are clicks on the
    macro, not on this menu, so they sit here rather than in the main menu, as
    value rows with nothing to click: what the click does on the left, the
    click on the right, gray (Style Guide → MINIMAP MENU → Reference flyout).
]]
function FLYOUTS.macros()
	local entries = {}
	local _, _, blocks = ClassMacroNotes()
	for _, block in ipairs(blocks or {}) do
		if block.rows then
			entries[#entries + 1] = { kind = "section", left = block.title }
			for _, row in ipairs(block.rows) do
				entries[#entries + 1] = { kind = "value", left = row[2], right = row[1], rightColor = "MUTED" }
			end
			if block.note then
				entries[#entries + 1] = { kind = "note", left = block.note }
			end
		end
	end
	return entries
end

--[[
    The class's macros as a title in its class color that opens their notes,
    then the items those macros will use, each beside what it is for. A class
    with no notes, or a character who knows none of their spells yet, gets
    neither.
]]
local function AddClassMacros(entries)
	local className, classToken, blocks = ClassMacroNotes()
	if not blocks then
		return
	end
	local hasNotes = false
	for _, block in ipairs(blocks) do
		hasNotes = hasNotes or block.rows ~= nil
	end
	entries[#entries + 1] = {
		kind = hasNotes and "submenu" or "status",
		submenu = hasNotes and "macros" or nil,
		left = format(L["MENU_CLASS_MACROS"], className),
		leftColor = ns.CLASS_COLORS[classToken],
		onClick = hasNotes and function()
			ns.OpenFlyout("macros")
		end or nil,
	}
	for _, block in ipairs(blocks) do
		if not block.rows then
			if block.itemID and block.itemLink then
				entries[#entries + 1] = ItemRow(block.itemID, block.slot)
			else
				entries[#entries + 1] = NoItemNote(block.missingLabel)
			end
		end
	end
end

--------------------------------------------------------------------------------
-- Ignore List
--------------------------------------------------------------------------------

--[[
    This character's own Ignore List, the one the Ignore row adds to and Clear
    Ignore List empties; the Global list lives in the Ignore List panel. A
    click on an item takes it off the list (MINIMAP MENU → Editable list).
]]
local function AddIgnoreList(entries)
	local ignoreList = ns.GetIgnoreList()
	if not ignoreList or next(ignoreList) == nil then
		return
	end

	local items = {}
	for itemID in pairs(ignoreList) do
		items[#items + 1] = { id = itemID, name = C_Item.GetItemInfo(itemID) }
	end
	-- Loading items sort last, by ID, so the cached ones keep their places as the rest arrive.
	table.sort(items, function(a, b)
		if (a.name ~= nil) ~= (b.name ~= nil) then
			return a.name ~= nil
		end
		if a.name and a.name ~= b.name then
			return a.name < b.name
		end
		return a.id < b.id
	end)

	local rows = {}
	for _, item in ipairs(items) do
		local itemID = item.id
		local row = ItemRow(itemID, Kit.REMOVE_ICON)
		row.rightColor = "MUTED"
		row.rightOnHover = true
		row.onClick = function()
			UnignoreItem(itemID)
		end
		rows[#rows + 1] = row
	end

	entries[#entries + 1] = { kind = "status", left = L["MINIMAP_IGNORE_LIST"] }
	Kit.List(entries, rows, LIST_MAX)
	entries[#entries + 1] = ActionRow(L["MENU_CLEAR_IGNORE"], ClearIgnoreList)
end

--------------------------------------------------------------------------------
-- Restocker
--------------------------------------------------------------------------------

--[[
    The orders, read straight off ns.BuildGroceryList so the menu and the
    entering-town reminder can never disagree: the item and have/wanted, up to
    LIST_MAX. A row with no item ID (a name-only Restock List row) shows the
    question mark the Restock window uses. Fully stocked is an answer, so it
    says so in green; a list with no rows at all is not stocked, so it says
    that instead.
]]
local function RestockOrderRows()
	if ns.IsRestockListEmpty() then
		return { { kind = "note", left = L["MINIMAP_RESTOCKER_EMPTY"] } }
	end

	local groceries = ns.BuildGroceryList()
	if #groceries == 0 then
		return { { kind = "description", left = L["MINIMAP_RESTOCKER_STOCKED"], leftColor = "ON" } }
	end

	local orders = {}
	for _, entry in ipairs(groceries) do
		local count = format(L["MINIMAP_RESTOCKER_ITEM_COUNT"], entry.have, entry.wanted)
		if entry.itemID then
			orders[#orders + 1] = ItemRow(entry.itemID, count)
		else
			orders[#orders + 1] = {
				kind = "item",
				left = format("|T%d:0|t %s", ns.QUESTION_MARK_ICON, entry.itemName or ""),
				right = count,
			}
		end
	end
	local rows = {}
	Kit.List(rows, orders, LIST_MAX)
	return rows
end

local function AddRestocker(entries)
	local feature = ns.FindFeature("Restocker")
	local enabled = ns.IsRestockerEnabled() and true or false
	local state, stateColor = Kit.OnOff(enabled)
	Kit.FeatureBlock(entries, {
		title = L[feature.name],
		state = state,
		stateColor = stateColor,
		description = L["MENU_RESTOCKER_DESCRIPTION"],
		rows = enabled and RestockOrderRows() or nil,
		toggle = {
			flip = function()
				feature.apply(not enabled)
			end,
		},
		after = enabled and { ActionRow(L["MENU_OPEN"], OpenRestockList, true) } or nil,
	})
end

--------------------------------------------------------------------------------
-- Main Menu
--------------------------------------------------------------------------------

local function BuildMainEntries()
	local entries = {
		{ kind = "header", left = L["ADDON_TITLE"], right = ns.Version or "" },
		{ kind = "spacer" },
	}

	AddBuffFoodScrolls(entries)
	AddCurrentFood(entries)
	AddClassMacros(entries)
	AddIgnoreList(entries)
	AddRestocker(entries)
	Kit.MoreFeatures(entries) -- ns.FEATURES less its blocks

	-- Options last; the button's Right-Click does the same, so the row names it.
	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "separator" }
	entries[#entries + 1] = {
		kind = "action",
		left = L["MENU_OPTIONS"],
		click = "RightButton",
		closes = true,
		onClick = OpenOptions,
	}
	return entries
end

local function Build()
	if not (ns.db and ns.db.profile) then
		return {}
	end
	return BuildMainEntries()
end

--------------------------------------------------------------------------------
-- Menu
--------------------------------------------------------------------------------

--[[
    The kit opens, places and closes it (Style Guide → MENUS → Opening and
    Closing), runs the button's clicks (MINIMAP MENU → Button Clicks), and sets
    ns.ShowMenu, ns.HideMenu, ns.RefreshMenu, ns.IsMenuShown, ns.IsMenuFrame and
    ns.OpenFlyout.
]]
ns.minimapMenu = Kit.CreateMenu({
	name = ADDON_NAME .. "Menu",
	build = Build,
	flyouts = FLYOUTS,
	afterChange = function()
		ns.RefreshSettings()
	end,
})
