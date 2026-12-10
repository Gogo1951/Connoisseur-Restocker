-- luacheck: allow defined, ignore 121 122 131 143
--[[
    Headless test for the mini-map button and its menu (no WoW client needed).

    Run it with:   lua Tests/Minimap-Button-Test.lua        (from the add-on root)

    Like the other headless tests, this does NOT model the feature: every
    scenario loads the REAL Features/Menu-Kit.lua, Features/Minimap-Button.lua
    and Features/Minimap-Menu.lua behind the thinnest stubs that hold them up.
    The kit's frames are stand-ins that draw nothing, so what is checked is the
    menu's entries, the kit's own click routing, and what each row's click does.
    The copy comes from the REAL Locales/enUS.lua through a strict table, so a
    key the menu reads that enUS does not define fails the suite instead of
    printing itself. ns.FEATURES is a stand-in with the real records' shape.

    WHAT IS PINNED HERE.

    The menu's rows, in the order the maintainer settled: the header, Buff Food
    & Scrolls, Current Food, the class's macros, the Ignore List, the
    Restocker, More Features, then Options.

    What is gated. The class's macros show only for a class with notes and a
    spell the character knows; a note row only for a spell it knows; the
    Ignore List only while it holds something; the Restocker's orders and Open
    row only while it is on.

    The limits and the honest states. The Restocker's orders and the Ignore
    List show eight rows and a "more" note past that; an empty Restock List is
    not a stocked one; Buff Food & Scrolls reads On while either of its two
    switches applies, and a switch whose When to Use does not hold shows what
    it waits for, gray.

    And the clicks. Left-Click toggles the menu, Right-Click opens the options
    and is named on the Options row, and no other click does anything. Each
    row does what it says: Toggle lands Buff Food and Scroll Buffs together,
    Ignore and a click on an Ignore List item edit the list and say so in chat,
    Clear Ignore List asks first, More Features flips a feature.
]]

local ROOT = arg[1] or "."

local failures = 0

local function check(label, got, want)
	if got == want then
		print("  ok    " .. label)
	else
		failures = failures + 1
		print(("  FAIL  %s: got %s, want %s"):format(label, tostring(got), tostring(want)))
	end
end

-- Text as the player reads it: color codes and icon escapes stripped.
local function plain(text)
	return (text:gsub("|T.-|t ?", ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|H.-|h", ""):gsub("|h", ""))
end

-- An item's link as the client hands one over: a color, the link, and the name in square brackets.
local function link(itemID, name)
	return "|cffffffff|Hitem:" .. itemID .. "|h[" .. name .. "]|h|r"
end

--------------------------------------------------------------------------------
-- Stubs
--------------------------------------------------------------------------------

-- The shipped English, loaded from the real locale file.
local STRINGS = {}
LibStub = function()
	return {
		NewLocale = function()
			return STRINGS
		end,
	}
end
assert(loadfile(ROOT .. "/Locales/enUS.lua"))()

local L = setmetatable({}, {
	__index = function(_, key)
		local value = STRINGS[key]
		if value == nil then
			error("Locales/enUS.lua defines no " .. tostring(key), 2)
		end
		return value
	end,
})

--[[
    A frame that draws nothing: Show, Hide and scripts work; any Create* method
    makes another; any other method does nothing and answers nil.
]]
local function NewFrame()
	local frame = { shown = true, scripts = {} }
	return setmetatable(frame, {
		__index = function(_, key)
			if key == "Show" then
				return function(self)
					self.shown = true
				end
			elseif key == "Hide" then
				return function(self)
					local was = self.shown
					self.shown = false
					if was and self.scripts.OnHide then
						self.scripts.OnHide(self)
					end
				end
			elseif key == "IsShown" or key == "IsVisible" then
				return function(self)
					return self.shown
				end
			elseif key == "GetEffectiveScale" then
				return function()
					return 1
				end
			elseif key == "SetScript" then
				return function(self, name, fn)
					self.scripts[name] = fn
				end
			elseif type(key) == "string" and key:match("^Create") then
				return function()
					return NewFrame()
				end
			elseif type(key) == "string" and key:match("^%u") then
				return function() end
			end
		end,
	})
end

local SKYWALL_SOUFFLE = 1001
local ROASTED_QUAIL = 2001
local INSTANT_POISON = 3001
local DEADLY_POISON = 3002
local FRESHLY_BAKED_BREAD = 4001

local POISONS = 2842
local CONJURE_FOOD, CONJURE_WATER, RITUAL_OF_REFRESHMENT, CONJURE_MANA_GEM = 587, 5504, 43987, 759
local CREATE_HEALTHSTONE, CREATE_SOULSTONE, RITUAL_OF_SOULS = 6201, 693, 29893

local SPELL_NAMES = {
	[RITUAL_OF_REFRESHMENT] = "Ritual of Refreshment",
	[RITUAL_OF_SOULS] = "Ritual of Souls",
}

local function conjureSpells()
	return {
		MageCreateTable = { { RITUAL_OF_REFRESHMENT, 70 } },
		MageCreateWater = { { CONJURE_WATER, 1, 1 } },
		MageCreateFood = { { CONJURE_FOOD, 1, 1 } },
		MageCreateManaGem = { { CONJURE_MANA_GEM, 28 } },
		WarlockCreateHealthstone = { { CREATE_HEALTHSTONE, 1, 1 } },
		WarlockCreateSoulstone = { { CREATE_SOULSTONE, 18 } },
		WarlockCreateSoulwell = { { RITUAL_OF_SOULS, 68 } },
	}
end

--[[
    One logged-in character. opts: class, knows (spell IDs), food (false for
    empty bags), petSpells (false before Feed Pet is learned; mend = false
    before Mend Pet), petFood (false for none), poisons ({ main, off }, false
    for an empty hand), groceries (the Restocker's shortfall rows),
    restockEmpty, restockerOff, ignoreList ({ [itemID] = true }), itemNames
    (what the client has cached, by item ID), profile (overrides), raid (the
    character is in one), atMaxLevel, readiness (the Readiness Report's
    switch), conjureSpells (the flavor's lists), flavor, noDatabase.
]]
local function session(opts)
	opts = opts or {}
	local calls = {}
	local prints = {}
	local popups = {}
	local shift = false
	local button = {
		icon = {
			SetTexture = function(self, texture)
				self.texture = texture
			end,
			AddMaskTexture = function(self, mask)
				self.mask = mask
			end,
			SetSize = function(self, width)
				self.size = width
			end,
			ClearAllPoints = function(self)
				self.point = nil
			end,
			SetPoint = function(self, point, x, y)
				self.point = point .. " " .. x .. " " .. y
			end,
		},
		CreateMaskTexture = function()
			return {
				SetTexture = function(self, file)
					self.file = file
				end,
				SetAllPoints = function(self, region)
					self.region = region
				end,
			}
		end,
	}

	format = string.format
	tinsert = table.insert
	GogoMenuKitOwner = nil
	UIParent = NewFrame()
	UISpecialFrames = {}
	CreateFrame = function()
		return NewFrame()
	end
	GetCursorPosition = function()
		return 0, 0
	end
	GetTime = function()
		return 0
	end
	IsShiftKeyDown = function()
		return shift
	end
	YES, NO = "Yes", "No"
	StaticPopupDialogs = {}
	StaticPopup_Show = function(name, text, _, data)
		popups[#popups + 1] = { name = name, text = text, data = data }
	end
	MAINHANDSLOT = "Main Hand"
	SECONDARYHANDSLOT = "Off Hand"
	-- The client's name for the class, then its token.
	UnitClass = function()
		local token = opts.class or "WARRIOR"
		local names = { HUNTER = "Hunter", MAGE = "Mage", ROGUE = "Rogue", WARLOCK = "Warlock", WARRIOR = "Warrior" }
		return names[token], token
	end
	C_Item = {
		GetItemIconByID = function(itemID)
			return "icon" .. itemID
		end,
		GetItemInfo = function(itemID)
			local name = opts.itemNames and opts.itemNames[itemID]
			if name then
				return name, nil, 1, nil, nil, nil, nil, nil, nil, "icon" .. itemID
			end
		end,
		GetItemCount = function()
			return 5
		end,
	}
	C_Spell = {
		GetSpellName = function(spellID)
			return SPELL_NAMES[spellID]
		end,
	}

	local dataObject
	LibStub = function(name)
		if name == "LibDataBroker-1.1" then
			return {
				NewDataObject = function(_, _, object)
					dataObject = object
					return object
				end,
			}
		end
		assert(name == "LibDBIcon-1.0", "unexpected library " .. tostring(name))
		return {
			Register = function(_, objectName)
				calls[#calls + 1] = "Register " .. objectName
			end,
			GetMinimapButton = function()
				return button
			end,
			Refresh = function()
				calls[#calls + 1] = "Refresh"
			end,
		}
	end

	local known = {}
	for _, spellID in ipairs(opts.knows or {}) do
		known[spellID] = true
	end

	local profile = { useBuffFood = true, useScrolls = true }
	for key, value in pairs(opts.profile or {}) do
		profile[key] = value
	end

	local ns = {
		L = L,
		LOCALE_NAME = "Connoisseur",
		FLAVOR = opts.flavor or "Vanilla",
		Version = "Dev",
		PALETTE = { TITLE = "FFD100", ON = "33CC33", MUTED = "808080", TEXT = "FFFFFF" },
		CLASS_COLORS = { HUNTER = "AAD372", MAGE = "3FC7EB", ROGUE = "FFF468", WARLOCK = "8788EE" },
		QUESTION_MARK_ICON = 134400,
		-- Utilities' accessor for the client's name of the Well Fed buff.
		GetWellFedName = function()
			return "Well Fed"
		end,
		KnowsAny = function(spellList)
			for _, data in ipairs(spellList) do
				if known[data[1]] then
					return true
				end
			end
			return false
		end,
		IsSpellKnown = function(spellID)
			return known[spellID] or false
		end,
		IsPlayerSpell = function()
			return false
		end,
		GROUP_CONTEXTS = { "solo", "party", "raid", "battleground" },
		-- The real check, with the player solo or, given raid, in a raid.
		IsGroupContextOn = function(showIn, context)
			if type(showIn) ~= "table" then
				return true
			end
			return showIn[context or (opts.raid and "raid" or "solo")] ~= false
		end,
		-- The real When to Use: the ticked contexts, then the level filter, with the player at max level given atMaxLevel.
		IsUseWhenActive = function(settings, prefix)
			local showIn = settings[prefix .. "In"]
			if type(showIn) == "table" and showIn[opts.raid and "raid" or "solo"] == false then
				return false
			end
			local level = settings[prefix .. "Level"]
			if level == "leveling" then
				return not opts.atMaxLevel
			end
			if level == "maxlevel" then
				return opts.atMaxLevel == true
			end
			return true
		end,
		LEVEL_FILTER_VALUES = {
			any = L["LEVEL_FILTER_ANY"],
			leveling = L["LEVEL_FILTER_LEVELING"],
			maxlevel = L["LEVEL_FILTER_MAX_LEVEL"],
		},
		CONJURE_SPELLS = opts.conjureSpells or conjureSpells(),
		POISONS_SPELL_ID = POISONS,
		MACRO_DEFAULT_ITEM_IDS = { Food = 117 },
		GetBestPoisonForHand = function(hand)
			local poison = opts.poisons and opts.poisons[hand]
			if poison then
				return poison[1], poison[2]
			end
		end,
		GetIgnoreList = function()
			return opts.ignoreList
		end,
		IsRestockListEmpty = function()
			return opts.restockEmpty or false
		end,
		BuildGroceryList = function()
			return opts.groceries or {}
		end,
		GetItemHyperlink = function(itemID, itemName)
			return itemID and link(itemID, itemName or ("Item " .. itemID)) or itemName
		end,
		ToggleRestockWindow = function()
			calls[#calls + 1] = "ToggleRestockWindow"
		end,
		IsRestockerEnabled = function()
			return opts.restockerOff ~= true
		end,
		-- Like the real ones, these say what they changed: an item added or removed, and how many were cleared.
		IgnoreItem = function(itemID)
			calls[#calls + 1] = "IgnoreItem " .. itemID
			return true
		end,
		UnignoreItem = function(itemID)
			calls[#calls + 1] = "UnignoreItem " .. itemID
			return true
		end,
		ClearIgnoreList = function()
			calls[#calls + 1] = "ClearIgnoreList"
			return 2
		end,
		PrintMessage = function(message)
			prints[#prints + 1] = message
		end,
		RefreshSettings = function()
			calls[#calls + 1] = "RefreshSettings"
		end,
	}
	function ns:OpenOptionsPanel(key)
		calls[#calls + 1] = "OpenOptionsPanel" .. (key and (" " .. key) or "")
	end
	-- The real setter flips the profile switch, or sets it to a value given; the menu must read the result.
	function ns.ToggleMacroSetting(key, value)
		calls[#calls + 1] = "ToggleMacroSetting " .. key .. " " .. tostring(value)
		if value == nil then
			profile[key] = not profile[key]
		else
			profile[key] = value
		end
	end
	-- The real records' shape (Options/Options-Utilities.lua).
	ns.FEATURES = {
		{
			key = "BuffFoodScrolls",
			store = "profile",
			setting = "useBuffFood",
			name = "MINIMAP_BUFF_FOOD_SCROLLS",
			block = true,
			apply = function(value)
				ns.ToggleMacroSetting("useBuffFood", value)
				ns.ToggleMacroSetting("useScrolls", value)
			end,
		},
		{
			key = "Restocker",
			store = "global",
			setting = "restockerEnabled",
			name = "TAB_RESTOCKER",
			block = true,
			apply = function(value)
				calls[#calls + 1] = "SetRestockerEnabled " .. tostring(value)
			end,
		},
		{ key = "Macros", store = "global", setting = "macrosEnabled", name = "TAB_MACROS" },
		{
			key = "ReadinessReport",
			store = "global",
			setting = "readinessReportEnabled",
			name = "TAB_READINESS_REPORT",
		},
		{ key = "InventoryReport", store = "global", setting = "inventoryReport", name = "INVENTORY_REPORT_TITLE" },
	}
	function ns.FindFeature(key)
		for _, feature in ipairs(ns.FEATURES) do
			if feature.key == key then
				return feature
			end
		end
		error("no feature " .. key)
	end
	if not opts.noDatabase then
		ns.db = {
			profile = profile,
			global = {
				minimap = { hide = false },
				macrosEnabled = true,
				readinessReportEnabled = opts.readiness or false,
				inventoryReport = true,
			},
		}
	end
	if opts.food ~= false then
		ns.bestFoodID, ns.bestFoodLink = SKYWALL_SOUFFLE, link(SKYWALL_SOUFFLE, "Skywall Souffle")
	end
	if opts.class == "HUNTER" and opts.petSpells ~= false then
		local petSpells = opts.petSpells or {}
		ns.feedPetSpellName = "Feed Pet"
		ns.mendPetSpellName = petSpells.mend ~= false and (petSpells.mend or "Mend Pet") or nil
	end
	if opts.petFood ~= false then
		ns.bestPetFoodID, ns.bestPetFoodLink = ROASTED_QUAIL, link(ROASTED_QUAIL, "Roasted Quail")
	end

	for _, file in ipairs({ "Features/Menu-Kit.lua", "Features/Minimap-Button.lua", "Features/Minimap-Menu.lua" }) do
		assert(loadfile(ROOT .. "/" .. file))("Consumable-Connoisseur", ns)
	end

	local menu = ns.minimapMenu
	-- Opening draws frames this test has none of, so it only notes how it was asked to open.
	local opened = {}
	function menu:Open(anchor, how)
		opened[#opened + 1] = how
		self.state.anchor = anchor
		self.frame:Show()
	end
	menu.frame:Hide()

	local s = { ns = ns, calls = calls, prints = prints, popups = popups, button = button, profile = profile }
	s.menu, s.opened = menu, opened

	-- The main menu's entries, as built for a redraw.
	function s.entries()
		return menu.spec.build(menu)
	end

	function s.flyout(key)
		return menu.flyouts[key]()
	end

	function s.click(mouseButton, withShift)
		shift = withShift or false
		dataObject.OnClick(button, mouseButton)
		shift = false
	end

	function s.hover()
		dataObject.OnEnter(button)
	end

	-- A row's click, as the kit runs it: its own click, then the menu's afterChange.
	function s.pick(entry)
		if entry.closes then
			menu:Hide()
		end
		entry.onClick()
		menu:AfterChange()
	end

	-- Accepts the last Yes or No the menu asked.
	function s.accept()
		local popup = popups[#popups]
		StaticPopupDialogs[popup.name].OnAccept(nil, popup.data)
	end

	return s
end

-- One entry as the player reads it: "kind: left | right".
local function describe(entry)
	local left = entry.left
	if entry.kind == "item" and entry.itemID then
		left = "item " .. entry.itemID
	end
	if entry.count then
		left = left .. " x" .. entry.count
	end
	local right = entry.right
	if entry.kind == "action" and entry.click then
		right = L["MENU_CLICK_RIGHT"]
	end
	local text = entry.kind .. (left and (": " .. plain(left)) or "")
	if right and plain(right) ~= "" then
		text = text .. " | " .. plain(right)
	end
	return text
end

local function describeAll(entries)
	local out = {}
	for index, entry in ipairs(entries) do
		out[index] = describe(entry)
	end
	return out
end

-- Compare a run of entries, starting at `from`, against the lines wanted; the first difference is reported.
local function checkRows(label, entries, from, want)
	local got = describeAll(entries)
	for offset, wanted in ipairs(want) do
		if got[from + offset - 1] ~= wanted then
			failures = failures + 1
			print(
				("  FAIL  %s: row %d is %s, want %s"):format(
					label,
					from + offset - 1,
					tostring(got[from + offset - 1]),
					tostring(wanted)
				)
			)
			return
		end
	end
	print("  ok    " .. label)
end

-- The index of the first entry reading `text`, or nil.
local function find(entries, text)
	for index, entry in ipairs(entries) do
		if describe(entry) == text then
			return index
		end
	end
	return nil
end

local function order(name, have, wanted, itemID)
	return { itemID = itemID, itemName = name, have = have, wanted = wanted }
end

local ONE_SHORT = { order("Freshly Baked Bread", 0, 20, FRESHLY_BAKED_BREAD) }

--------------------------------------------------------------------------------
-- Scenarios
--------------------------------------------------------------------------------

print("1. A class with no notes: the whole menu, in order")
local s = session({ groceries = ONE_SHORT })
local entries = s.entries()
checkRows("every row", entries, 1, {
	"header: Connoisseur & Restocker | Dev",
	"spacer",
	"status: Buff Food & Scrolls | On",
	"description: Uses Well Fed food and applies missing scroll buffs before you eat.",
	"action: Toggle",
	"status: Current Food",
	"item: item 1001 x5",
	"action: Ignore",
	"status: Restocker | On",
	"description: Buys and banks the items on your list.",
	"item: item 4001 | 0/20",
	"action: Toggle",
	"action: Open",
	"submenu: More Features | 1 Off || 2 On",
	"spacer",
	"separator",
	"action: C & R Options | Right-Click",
})
check("and nothing after Options", #entries, 17)
check("On is green", entries[3].rightColor, "ON")
check("the Toggle rows name no click", entries[5].click == nil and entries[12].click == nil, true)
check("nor does Ignore", entries[8].click, nil)
check("Options names the Right-Click it keeps", entries[17].click, "RightButton")
check("and closes the menu when picked", entries[17].closes, true)
check("so does Open", entries[13].closes, true)

local features = entries[14].flyout()
check(
	"its flyout lists the features without a block, On or Off",
	table.concat(describeAll(features), ", "),
	"toggle: Macros, toggle: Readiness Report, toggle: Inventory Report"
)
check("Readiness Report ships off", features[2].on, false)

print("2. Hunter: pet food beside its slot, the Feed Pet macro in the flyout")
s = session({ class = "HUNTER", groceries = ONE_SHORT })
entries = s.entries()
checkRows("after Current Food", entries, find(entries, "action: Ignore") + 1, {
	"submenu: Hunter Macros",
	"item: item 2001 | Pet Food",
	"status: Restocker | On",
})
check("the title wears the hunter color", entries[find(entries, "submenu: Hunter Macros")].leftColor, "AAD372")
checkRows("the flyout: what each click does, then the click", s.flyout("macros"), 1, {
	"section: Feed Pet Macro",
	"value: Call, Feed, or Revive | Left-Click",
	"value: Mend Pet | Right-Click, or in Combat",
	"value: Force Revive | Hold Shift",
	"value: Dismiss | Hold Ctrl",
})
check("a click is gray", s.flyout("macros")[2].rightColor, "MUTED")

s = session({ class = "HUNTER", petSpells = { mend = false } })
check("before Mend Pet is learned, its row is left out", #s.flyout("macros"), 4)

s = session({ class = "HUNTER", petFood = false })
entries = s.entries()
check(
	"no pet food: the sentence takes the item's row",
	describe(entries[find(entries, "submenu: Hunter Macros") + 1]),
	"note: No suitable Pet Food found in your bags."
)

s = session({ class = "HUNTER", petSpells = false })
check("before Feed Pet is learned there are no notes", find(s.entries(), "submenu: Hunter Macros"), nil)

print("3. Rogue: both poisons beside their hands, then the Poisons macro")
s = session({
	class = "ROGUE",
	knows = { POISONS },
	poisons = {
		main = { INSTANT_POISON, link(INSTANT_POISON, "Instant Poison") },
		off = { DEADLY_POISON, link(DEADLY_POISON, "Deadly Poison") },
	},
})
entries = s.entries()
checkRows("from the title down", entries, find(entries, "submenu: Rogue Macros"), {
	"submenu: Rogue Macros",
	"item: item 3001 | Main Hand",
	"item: item 3002 | Off Hand",
})
checkRows("the flyout", s.flyout("macros"), 1, {
	"section: Poisons Macro",
	"value: Apply to Off Hand | Left-Click",
	"value: Apply to Main Hand | Right-Click",
	"value: Open Poisons Window | Middle-Click",
	"note: Replaces old poisons automatically.",
})

s =
	session({ class = "ROGUE", knows = { POISONS }, poisons = { main = { INSTANT_POISON, link(INSTANT_POISON, "x") } } })
entries = s.entries()
check(
	"an empty hand says so in its row",
	describe(entries[find(entries, "item: item 3001 | Main Hand") + 1]),
	"note: No suitable Poison found in your bags."
)

s = session({ class = "ROGUE" })
check("before Poisons is learned there are no notes", find(s.entries(), "submenu: Rogue Macros"), nil)

print("4. Mage: one section per macro, a row only for what is known")
s = session({ class = "MAGE", knows = { CONJURE_FOOD, CONJURE_WATER, RITUAL_OF_REFRESHMENT, CONJURE_MANA_GEM } })
checkRows("everything known", s.flyout("macros"), 1, {
	"section: Food & Water Macros",
	"value: Conjure | Right-Click",
	"value: Ritual of Refreshment | Middle-Click",
	"note: Target a lower-level player to conjure for their level.",
	"section: Mana Gem Macro",
	"value: Conjure | Right-Click",
	"value: Conjure Lower Rank | Right-Click Again",
})
entries = s.entries()
check("a Mage has no item rows", describe(entries[find(entries, "submenu: Mage Macros") + 1]), "status: Restocker | On")

s = session({ class = "MAGE", knows = { CONJURE_MANA_GEM } })
checkRows("only a Mana Gem: its section alone", s.flyout("macros"), 1, {
	"section: Mana Gem Macro",
	"value: Conjure | Right-Click",
	"value: Conjure Lower Rank | Right-Click Again",
})

s = session({ class = "MAGE" })
check("a Mage who knows none of it gets no title", find(s.entries(), "submenu: Mage Macros"), nil)

print("5. Warlock: Healthstone and Soulstone, each its own section")
s = session({ class = "WARLOCK", knows = { CREATE_HEALTHSTONE, CREATE_SOULSTONE, RITUAL_OF_SOULS } })
checkRows("everything known", s.flyout("macros"), 1, {
	"section: Healthstone Macro",
	"value: Create | Right-Click",
	"value: Create Lower Rank | Right-Click Again",
	"value: Ritual of Souls | Middle-Click",
	"note: Target a lower-level player to create one for their level.",
	"section: Soulstone Macro",
	"value: Create | Right-Click",
})

print("6. The Restocker: empty, stocked, listed, cut short, off")
s = session({ restockEmpty = true, groceries = ONE_SHORT })
entries = s.entries()
check(
	"a list with no rows is empty, not stocked",
	describe(entries[find(entries, "status: Restocker | On") + 2]),
	"note: Your list is empty."
)

s = session({})
entries = s.entries()
local stocked = entries[find(entries, "status: Restocker | On") + 2]
check("nothing short: the congratulation", describe(stocked), "description: Congratulations, you're fully stocked up!")
check("in green", stocked.leftColor, "ON")

local nine = {}
for index = 1, 9 do
	nine[index] = order("Item " .. index, index, 20, 5000 + index)
end
s = session({ groceries = nine })
entries = s.entries()
local first = find(entries, "status: Restocker | On") + 2
check("eight orders are listed", describe(entries[first + 7]), "item: item 5008 | 8/20")
check("then how many more", describe(entries[first + 8]), "note: 1 more")
check("then Toggle", describe(entries[first + 9]), "action: Toggle")

s = session({ groceries = { order("Mystery Meat", 1, 5, nil) } })
entries = s.entries()
check(
	"a row with no item ID shows the question mark and its name",
	entries[find(entries, "status: Restocker | On") + 2].left,
	"|T134400:0|t Mystery Meat"
)

s = session({ restockerOff = true, groceries = ONE_SHORT })
entries = s.entries()
checkRows("off: no orders, no Open", entries, find(entries, "status: Restocker | Off"), {
	"status: Restocker | Off",
	"description: Buys and banks the items on your list.",
	"action: Toggle",
	"submenu: More Features | 1 Off || 2 On",
})
check("Off is gray", entries[find(entries, "status: Restocker | Off")].rightColor, "MUTED")

print("7. The Ignore List: a row per item, eight at most, Clear asks first")
check("no block while the list is empty", find(session({}).entries(), "status: Ignore List"), nil)
check("nor for a list with no entries", find(session({ ignoreList = {} }).entries(), "status: Ignore List"), nil)

s = session({
	class = "MAGE",
	knows = { CONJURE_FOOD },
	groceries = ONE_SHORT,
	ignoreList = { [7001] = true, [7002] = true, [7003] = true },
	itemNames = { [7001] = "Moonberry Juice", [7002] = "Conjured Bread" },
})
entries = s.entries()
checkRows(
	"after the class's macros, A to Z, an uncached item last",
	entries,
	find(entries, "submenu: Mage Macros") + 1,
	{
		"status: Ignore List",
		"item: item 7002",
		"item: item 7001",
		"item: item 7003",
		"action: Clear Ignore List",
		"status: Restocker | On",
	}
)
local row = entries[find(entries, "status: Ignore List") + 1]
check(
	"each row shows the delete icon on hover",
	row.right .. " " .. tostring(row.rightOnHover),
	s.ns.MenuKit.REMOVE_ICON .. " true"
)
s.pick(row)
check("a click takes the item off", s.calls[1], "UnignoreItem 7002")
check("then refreshes", s.calls[2], "RefreshSettings")
check("and says so in chat", s.prints[1], L["MESSAGE_IGNORE_REMOVED"]:format(s.ns.GetItemHyperlink(7002)))

s.pick(entries[find(entries, "action: Clear Ignore List")])
check(
	"Clear asks first, in the options page's words",
	s.popups[1] and s.popups[1].text,
	L["OPTIONS_IGNORE_CLEAR_CONFIRM"]
)
check("and clears nothing yet", s.calls[#s.calls], "RefreshSettings")
s.accept()
check("Yes clears it", s.calls[#s.calls - 1], "ClearIgnoreList")
check("then refreshes", s.calls[#s.calls], "RefreshSettings")
check("and says how many it cleared", s.prints[#s.prints], L["MESSAGE_IGNORE_CLEARED_MANY"]:format(2))

local nineIgnored, names = {}, {}
for index = 1, 9 do
	nineIgnored[8000 + index] = true
	names[8000 + index] = "Ignored " .. index
end
s = session({ ignoreList = nineIgnored, itemNames = names })
entries = s.entries()
first = find(entries, "status: Ignore List") + 1
check("eight are listed", describe(entries[first + 7]), "item: item 8008")
check("then how many more", describe(entries[first + 8]), "note: 1 more")

print("8. Buff Food & Scrolls: off, on, or waiting on its When to Use")
local function mergedState(opts)
	local entry = session(opts).entries()[3]
	return entry.right .. " " .. entry.rightColor
end

check("both on is green", mergedState({}), "On ON")
check("both off is gray", mergedState({ profile = { useBuffFood = false, useScrolls = false } }), "Off MUTED")
check("either one on is On", mergedState({ profile = { useBuffFood = false } }), "On ON")
local RAID_ONLY = { solo = false, party = false, battleground = false }
check(
	"on, but solo and ticked for Raid only: the ticked contexts, in gray",
	mergedState({ profile = { buffFoodIn = RAID_ONLY, useScrolls = false } }),
	"Raid MUTED"
)
check(
	"several ticked contexts are listed in order",
	mergedState({ profile = { buffFoodIn = { solo = false }, useScrolls = false } }),
	"Party, Raid, Battleground MUTED"
)
check(
	"none ticked reads Never",
	mergedState({
		profile = {
			buffFoodIn = { solo = false, party = false, raid = false, battleground = false },
			useScrolls = false,
		},
	}),
	"Never MUTED"
)
check(
	"ticked here but held back by the level filter: the filter's label",
	mergedState({ profile = { buffFoodLevel = "leveling", useScrolls = false }, atMaxLevel = true }),
	"When Leveling MUTED"
)
check("one waiting and one applying is On", mergedState({ profile = { buffFoodIn = RAID_ONLY } }), "On ON")
check(
	"in a raid it holds, so On",
	mergedState({ profile = { buffFoodIn = RAID_ONLY, scrollsIn = RAID_ONLY }, raid = true }),
	"On ON"
)
check(
	"off wins over a waiting When to Use",
	mergedState({ profile = { useBuffFood = false, useScrolls = false, scrollsIn = RAID_ONLY } }),
	"Off MUTED"
)

s = session({ profile = { useScrolls = false } })
s.pick(s.entries()[5])
check(
	"Toggle with one of the two on turns both off",
	table.concat(s.calls, ", "),
	"ToggleMacroSetting useBuffFood false, ToggleMacroSetting useScrolls false, RefreshSettings"
)
s.pick(s.entries()[5])
check("both off: Toggle turns both on", s.profile.useBuffFood and s.profile.useScrolls, true)
check("and the title follows", describe(s.entries()[3]), "status: Buff Food & Scrolls | On")

print("9. No food in the bags")
entries = session({ food = false }).entries()
checkRows("the sentence takes the item's row, and there is no Ignore row", entries, 6, {
	"status: Current Food",
	"note: No suitable Food found in your bags.",
	"status: Restocker | On",
})

s = session({})
s.pick(s.entries()[8])
check("Ignore ignores the current food", s.calls[1], "IgnoreItem " .. SKYWALL_SOUFFLE)
check("and says so in chat", s.prints[1], L["MESSAGE_IGNORE_ADDED"]:format(s.ns.GetItemHyperlink(SKYWALL_SOUFFLE)))

print("10. The button's clicks")
s = session({})
s.click("LeftButton")
check("Left-Click opens the menu at once, as a click", s.opened[1], "click")
check("(it is shown)", s.menu:IsShown(), true)
s.click("LeftButton")
check("a second Left-Click closes it", s.menu:IsShown(), false)
check("and opens nothing more", #s.opened, 1)

s = session({})
s.click("RightButton")
check("Right-Click opens the options", table.concat(s.calls, ", "), "OpenOptionsPanel, RefreshSettings")
check("and opens no menu", #s.opened, 0)

s = session({})
s.click("RightButton", true)
s.click("MiddleButton")
s.click("MiddleButton", true)
check("Shift + Right-Click, Middle-Click and Shift + Middle-Click do nothing", #s.calls, 0)
s.click("LeftButton", true)
check("Shift + Left-Click only opens the menu, as a Left-Click", table.concat(s.opened, ", "), "click")
check("not a single call among them", #s.calls, 0)
check("no Buff Food setting moved", s.profile.useBuffFood and s.profile.useScrolls, true)
check("and the Readiness Report stays off", s.ns.db.global.readinessReportEnabled, false)

s = session({})
s.hover()
check("a hover opens nothing at once", s.menu:IsShown(), false)

print("11. Rows that flip a feature")
s = session({})
features = s.entries()[14].flyout()
s.pick(features[2])
check("Readiness Report from More Features turns on", s.ns.db.global.readinessReportEnabled, true)
check("and refreshes", s.calls[#s.calls], "RefreshSettings")
check("the count follows", describe(s.entries()[14]), "submenu: More Features | 3 On")

s = session({})
s.pick(s.entries()[12])
check("the Restocker's Toggle turns it off through its setter", s.calls[1], "SetRestockerEnabled false")
s.pick(s.entries()[13])
check("Open opens the Restock List", s.calls[#s.calls - 1], "ToggleRestockWindow")

print("12. Registration and the General panel's switch")
s = session({})
s.ns.RegisterMinimapIcon()
s.ns.RegisterMinimapIcon()
check("registered once, under the brand name", table.concat(s.calls, ", "), "Register Connoisseur")
check("as a launcher that carries no text", s.ns.dataBrokerObject.type, "launcher")
check("only its label", s.ns.dataBrokerObject.text, nil)
s.ns.ToggleMinimapButton(false)
check("switched off, the button hides", s.ns.db.global.minimap.hide, true)
s.ns.ToggleMinimapButton()
check("with no argument it flips back", s.ns.db.global.minimap.hide, false)
check("and LibDBIcon is told each time", s.calls[#s.calls], "Refresh")
check("on Classic Era the icon is left as LibDBIcon draws it", s.button.icon.mask, nil)
s.ns.UpdateMinimapIcon()
check("the icon follows the current food", s.ns.dataBrokerObject.icon, "icon" .. SKYWALL_SOUFFLE)
s = session({ food = false })
s.ns.UpdateMinimapIcon()
check("with no food it falls back to the Food macro's default icon", s.ns.dataBrokerObject.icon, "icon117")
s = session({ flavor = "Camelot" })
s.ns.RegisterMinimapIcon()
check("on WoW Forever only Register goes through LibDBIcon", table.concat(s.calls, ", "), "Register Connoisseur")
check("the icon is fitted to its ring", s.button.icon.size, 20)
check("and nudged onto the hole", s.button.icon.point, "CENTER 1 -0.35")
check("and masked round", s.button.icon.mask and s.button.icon.mask.file, 130924)
check("over the icon itself", s.button.icon.mask.region == s.button.icon, true)

print("13. Before the saved settings exist, the menu has nothing")
s = session({ noDatabase = true })
check("no rows", #s.entries(), 0)
s.click("RightButton")
s.click("LeftButton")
check("and a click does nothing", #s.calls + #s.opened, 0)

print("")
if failures == 0 then
	print("ALL MINI-MAP BUTTON SCENARIOS PASSED")
else
	print(("%d MINI-MAP BUTTON CHECK(S) FAILED"):format(failures))
	os.exit(1)
end
