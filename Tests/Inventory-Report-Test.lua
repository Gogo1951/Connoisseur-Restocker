-- luacheck: allow defined, ignore 121 122 131 143
--[[
    Headless test for the Inventory Report (no WoW client needed).

    Run it with:   lua Tests/Inventory-Report-Test.lua        (from the add-on root)

    Like the other headless tests, this does NOT model the feature: every scenario
    loads the REAL Features/Inventory-Report.lua behind the thinnest stubs that
    hold it up -- containers the client would read, the two tooltips, and the
    tooltip pipeline of whichever client the scenario plays: Era and TBC's
    OnTooltipSetItem, or Forever's TooltipDataProcessor post-call.

    WHAT IS PINNED HERE.

    The block's exact shape, as Good to Go draws it: the gold title with
    "// C & R" in gray, then this character on top when it holds some (or when
    nobody does), then one line per other character holding the item
    (alphabetical, on this realm only), then a gold "Total" with the realm's
    count at the right edge. Every name wears its class color, and every count
    reads "N Bag, N Bank", plain numbers even for a Restock List item. Every
    row under the header is led by one space, as Water Dispenser pads its own.

    What it must NOT say: nothing at all for an item nobody holds that is not on
    the list, no second block when Era fires OnTooltipSetItem twice for one item,
    and nothing with the report switched off. A bank not seen yet, this
    character's or an alt's, counts as 0.

    WHERE it sits: the hooks go in a few seconds after login, so the block lands
    under the lines of add-ons that hooked at load or at login.

    And the recording half: a logout packs this character's bags and bank into
    one sorted "itemID:count" line each, and the next character reads them back.
    The bags packed are the ones last read while the character was playing,
    never a read made at the logout, where the client no longer answers. A
    Forever character is recorded, and listed, under its first name and
    surname, and its reagent bag counts with its bags. A record found under
    another GUID loses its bags and bank.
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

-- Text with its color codes stripped, so an assertion reads like the tooltip does.
local function plain(text)
	return (text:gsub("<%u+>", ""):gsub("|cff%x%x%x%x%x%x", ""):gsub("|r", ""))
end

-- One tooltip line as "left | right", or just the left of a plain line.
local function plainLine(line)
	if not line then
		return nil
	end
	if line.right then
		return plain(line.left) .. " | " .. plain(line.right)
	end
	return plain(line.left)
end

local function plainLines(lines)
	local out = {}
	for index, line in ipairs(lines or {}) do
		out[index] = plainLine(line)
	end
	return table.concat(out, " / ")
end

--------------------------------------------------------------------------------
-- Stubs
--------------------------------------------------------------------------------

-- The keys the report reads carry their real English; any other key reads as itself.
local STRINGS = {
	ADDON_SHORT_NAME = "C & R",
	TAB_RESTOCKER = "Restocker",
	INVENTORY_REPORT_TITLE = "Inventory Report",
	INVENTORY_REPORT_COUNTS = "%s Bag, %s Bank",
	INVENTORY_REPORT_BAG = "%s Bag",
	INVENTORY_REPORT_BANK = "%s Bank",
	INVENTORY_REPORT_TOTAL = "Total",
}

local function NewTooltip(name)
	local tooltip = { name = name, lines = {}, scripts = {} }
	function tooltip:HookScript(script, handler)
		self.scripts[script] = self.scripts[script] or {}
		table.insert(self.scripts[script], handler)
	end
	function tooltip:AddLine(text)
		self.lines[#self.lines + 1] = { left = text }
	end
	function tooltip:AddDoubleLine(left, right)
		self.lines[#self.lines + 1] = { left = left, right = right }
	end
	function tooltip:GetItem()
		return nil, self.link
	end
	function tooltip:IsForbidden()
		return false
	end
	function tooltip:Show()
		self.shown = true
	end
	function tooltip:Run(script)
		for _, handler in ipairs(self.scripts[script] or {}) do
			handler(self)
		end
	end
	return tooltip
end

--[[
    One logged-in character. opts: name, surname (a Forever character's, which
    the client gives apart from the name), realm, class, forever (plays Forever's
    tooltip pipeline and bank tabs), enabled (the Restocker panel switch), list
    (the current Restock List's rows), inventory (the saved snapshots, shared
    between sessions to play a relog), early (leave the login delay unelapsed,
    so the hooks are not installed yet).
]]
local function session(opts)
	opts = opts or {}
	local name = opts.name or "Mossbark"
	local fullName = opts.surname and (name .. " " .. opts.surname) or name
	local realm = opts.realm or "Mankrik"
	local containers = {}
	local timers = {}
	local postCalls = {}
	-- Whether the client answers for the containers (not once the character has left the world), and whether it is fighting.
	local inWorld, inCombat = true, false
	-- The bags the player carries (ns.CARRIED_BAG_IDS): Forever adds its reagent bag, container 5, after the four.
	local carriedBagIDs = { 0, 1, 2, 3, 4 }
	if opts.forever then
		carriedBagIDs[#carriedBagIDs + 1] = 5
	end

	BACKPACK_CONTAINER = 0
	NUM_BAG_SLOTS = 4
	BANK_CONTAINER = (not opts.forever) and -1 or nil
	C_Container = {
		-- The backpack keeps its 16 slots however little is in it; any other container is as big as what it holds.
		GetContainerNumSlots = function(bagID)
			if not inWorld then
				return 0
			end
			local held = containers[bagID] and #containers[bagID] or 0
			return bagID == BACKPACK_CONTAINER and math.max(16, held) or held
		end,
		GetContainerItemInfo = function(bagID, slot)
			local item = inWorld and containers[bagID] and containers[bagID][slot]
			if item then
				return { itemID = item[1], stackCount = item[2] }
			end
		end,
	}
	function InCombatLockdown()
		return inCombat
	end
	C_Item = {
		GetItemCount = function(itemID, includeBank)
			assert(includeBank == false, "the report reads live bag counts only")
			local count = 0
			for _, bagID in ipairs(carriedBagIDs) do
				for _, item in ipairs(containers[bagID] or {}) do
					if item[1] == itemID then
						count = count + item[2]
					end
				end
			end
			return count
		end,
	}
	C_Timer = {
		After = function(delay, callback)
			timers[#timers + 1] = { delay = delay, callback = callback }
		end,
	}
	UnitName = function()
		return name
	end
	UnitClass = function()
		return "Class", opts.class or "DRUID"
	end
	GetRealmName = function()
		return realm
	end
	UnitGUID = function()
		return opts.guid or ("Player-" .. name)
	end
	format = string.format
	Enum = { TooltipDataType = { Item = 0 } }
	GameTooltip = NewTooltip("GameTooltip")
	ItemRefTooltip = NewTooltip("ItemRefTooltip")
	if opts.forever then
		TooltipDataProcessor = {
			AddTooltipPostCall = function(kind, callback)
				assert(kind == Enum.TooltipDataType.Item, "only item tooltips are hooked")
				postCalls[#postCalls + 1] = callback
			end,
		}
	else
		TooltipDataProcessor = nil
	end

	local ns = {
		L = setmetatable({}, {
			__index = function(_, key)
				return STRINGS[key] or key
			end,
		}),
		GetColor = function(key)
			return "<" .. key .. ">"
		end,
		-- Utilities' class color accessor, over the three classes these characters are.
		GetClassColor = function(classToken)
			local hex = ({ DRUID = "FF7C0A", HUNTER = "AAD372", MAGE = "3FC7EB" })[classToken]
			return hex and ("|cff" .. hex) or nil
		end,
		IsSecretValue = function()
			return false
		end,
		CARRIED_BAG_IDS = carriedBagIDs,
		FetchPurchasedBankTabIDs = function()
			return opts.forever and { 6, 7 } or nil
		end,
		-- The whole name: a Forever character's surname rides on opts.surname.
		GetPlayerFullName = function()
			return fullName
		end,
		GetCharacterKey = function()
			return fullName .. "-" .. realm
		end,
		-- Era's AceDB profile name, "Name - Realm".
		ProfileNameForCharacter = function(characterName, characterRealm)
			return characterName .. " - " .. characterRealm
		end,
		db = {
			global = { inventoryReport = opts.enabled ~= false, inventory = opts.inventory or {} },
			sv = opts.sv,
		},
		restockSettings = { currentList = "Druid (2)", lists = { ["Druid (2)"] = opts.list or {} } },
	}

	assert(loadfile(ROOT .. "/Features/Inventory-Report.lua"))("Consumable-Connoisseur", ns)
	ns.InitializeInventoryReport()

	local s = { ns = ns, containers = containers }

	-- Let every pending timer fire: the login delay, and the bank's settle look.
	function s.settle()
		local pending = timers
		timers = {}
		for _, timer in ipairs(pending) do
			timer.callback()
		end
	end

	function s.pendingDelay()
		return timers[1] and timers[1].delay
	end

	function s.put(bagID, slots)
		containers[bagID] = slots
	end

	function s.fire(event)
		ns.inventoryEventHandlers[event]()
	end

	-- Fill a bag the way the client reports it: the contents land, then BAG_UPDATE_DELAYED says so.
	function s.loot(bagID, slots)
		containers[bagID] = slots
		s.fire("BAG_UPDATE_DELAYED")
	end

	-- A real logout: the character leaves the world, after which the containers read as nothing, then PLAYER_LOGOUT.
	function s.logout()
		inWorld = false
		s.fire("PLAYER_LOGOUT")
	end

	function s.combat(fighting)
		inCombat = fighting
		if not fighting then
			s.fire("PLAYER_REGEN_ENABLED")
		end
	end

	-- Show an item the way the client would: clear the tooltip, then set the item.
	function s.hover(itemID, tooltip)
		tooltip = tooltip or GameTooltip
		tooltip:Run("OnTooltipCleared")
		tooltip.lines = {}
		if opts.forever then
			for _, callback in ipairs(postCalls) do
				callback(tooltip, { id = itemID })
			end
		else
			tooltip.link = "|cffffffff|Hitem:" .. itemID .. "::::::::60:::::|h[Item]|h|r"
			tooltip:Run("OnTooltipSetItem")
		end
		return tooltip.lines
	end

	-- Era firing OnTooltipSetItem a second time for what is already shown, with no clear between.
	function s.again(tooltip)
		tooltip = tooltip or GameTooltip
		tooltip:Run("OnTooltipSetItem")
		return tooltip.lines
	end

	if not opts.early then
		s.settle()
	end
	return s
end

--------------------------------------------------------------------------------
-- Scenarios
--------------------------------------------------------------------------------

local DEW = 8766 -- Morning Glory Dew
local PIE = 8950 -- Homemade Cherry Pie
local HEARTHSTONE = 6948

-- The realm's other characters, as their logouts left them.
local function realmInventory()
	return {
		["Mossbark-Mankrik"] = { name = "Mossbark", realm = "Mankrik", class = "DRUID", bank = "8766:18" },
		["Thornhoof-Mankrik"] = {
			name = "Thornhoof",
			realm = "Mankrik",
			class = "DRUID",
			bags = "8766:7",
			bank = "8766:20",
		},
		["Coinpurse-Mankrik"] = { name = "Coinpurse", realm = "Mankrik", class = "MAGE", bags = "", bank = "8766:30" },
		-- No bank snapshot yet: its bags still count.
		["Aardvark-Mankrik"] = { name = "Aardvark", realm = "Mankrik", class = "HUNTER", bags = "8766:2" },
		-- Holds none of it: no line.
		["Quickshot-Mankrik"] = { name = "Quickshot", realm = "Mankrik", class = "HUNTER", bags = "8950:5", bank = "" },
		-- Another realm: never listed, never counted.
		["Zed-Faerlina"] = {
			name = "Zed",
			realm = "Faerlina",
			class = "MAGE",
			bags = "4242:3 8766:99",
			bank = "8766:99",
		},
	}
end

print("1. The block's shape: header, this character, the realm's holders A to Z, then Total")
local s = session({ inventory = realmInventory(), list = { [DEW] = { itemID = DEW, amount = 10 } } })
s.put(0, { { DEW, 5 }, { HEARTHSTONE, 1 } })
s.put(1, { { DEW, 2 } })
local lines = s.hover(DEW)
check(
	"the exact lines, in order",
	plainLines(lines),
	table.concat({
		" ",
		"Inventory Report // C & R",
		" Mossbark | 7 Bag, 18 Bank",
		" Aardvark | 2 Bag",
		" Coinpurse | 30 Bank",
		" Thornhoof | 7 Bag, 20 Bank",
		" Total | 84",
	}, " / ")
)
check(
	"the header is the gold title, then // C & R in gray",
	lines[2].left,
	"<TITLE>Inventory Report|r <MUTED>// C & R|r"
)
check("the header has nothing at its right edge", lines[2].right, nil)
check("this character leads, flush under the header one space in", lines[3].left, " |cffFF7C0AMossbark|r")
check("a hunter's name wears the hunter color", lines[4].left, " |cffAAD372Aardvark|r")
check("a mage's name wears the mage color", lines[5].left, " |cff3FC7EBCoinpurse|r")
check("a druid's name wears the druid color", lines[6].left, " |cffFF7C0AThornhoof|r")
check(
	"a character's labels are gray and its counts white",
	lines[6].right,
	"<MUTED><TEXT>7|r<MUTED> Bag, <TEXT>20|r<MUTED> Bank|r"
)
check("an alt's bank never seen shows no Bank count", plainLine(lines[4]), " Aardvark | 2 Bag")
check("Total is the last row, the word gold one space in", lines[7].left, " <TITLE>Total|r")
check("and the count white at the right edge", lines[7].right, "<TEXT>84|r")

print("2. The bags are a plain count, off the list and on a list row keeping 0 alike")
s = session({ inventory = realmInventory(), list = { [PIE] = { itemID = PIE, amount = 0 } } })
s.put(0, { { DEW, 7 } })
check("off the list, no slash", plainLine(s.hover(DEW)[3]), " Mossbark | 7 Bag, 18 Bank")
s.put(0, { { PIE, 3 } })
check("Keep 0 (bank all of it) shows no slash", plainLine(s.hover(PIE)[3]), " Mossbark | 3 Bag")

print("3. Silence: nothing for an item nobody on the realm holds and the list does not name")
s = session({ inventory = realmInventory() })
check("no lines at all", #s.hover(12345), 0)
check("an item only another realm's character holds says nothing", #s.hover(4242), 0)

print("4. An item on the list reports even when this character holds none")
s = session({ inventory = realmInventory(), list = { [PIE] = { itemID = PIE, amount = 20 } } })
check(
	"this character holding none is left out; Quickshot's 5, then the total",
	plainLines(s.hover(PIE)),
	table.concat({
		" ",
		"Inventory Report // C & R",
		" Quickshot | 5 Bag",
		" Total | 5",
	}, " / ")
)
s = session({ inventory = realmInventory(), list = { [12345] = { itemID = 12345, amount = 20 } } })
check(
	"with nobody holding it, this character is named alone over a Total of 0",
	plainLines(s.hover(12345)),
	table.concat({
		" ",
		"Inventory Report // C & R",
		" Mossbark",
		" Total | 0",
	}, " / ")
)

print("5. With nobody else holding it, the block is the header, this character and the total")
s = session({ name = "Newbie" })
s.put(0, { { DEW, 4 } })
lines = s.hover(DEW)
check(
	"header, this character, then Total",
	plainLines(lines),
	table.concat({
		" ",
		"Inventory Report // C & R",
		" Newbie | 4 Bag",
		" Total | 4",
	}, " / ")
)

print("6. The bank is counted while it is open, and only then")
s.put(-1, { { DEW, 11 }, { PIE, 2 } })
s.put(5, { { DEW, 9 } })
s.fire("BANKFRAME_OPENED")
check("the open bank is counted, main slots and bags", plainLine(s.hover(DEW)[3]), " Newbie | 4 Bag, 20 Bank")
check("and the total follows", plainLine(s.hover(DEW)[4]), " Total | 24")
s.put(-1, { { DEW, 1 } })
s.fire("BAG_UPDATE_DELAYED")
check("a bag update at the bank rescans it", plainLine(s.hover(DEW)[3]), " Newbie | 4 Bag, 10 Bank")
s.fire("BANKFRAME_CLOSED")
s.put(-1, {})
s.put(5, {})
s.fire("BAG_UPDATE_DELAYED")
check("away from it, the last scan stands", plainLine(s.hover(DEW)[3]), " Newbie | 4 Bag, 10 Bank")

print("7. Logout packs one sorted line per place, and the next character reads it back")
local shared = {}
s = session({ name = "Mossbark", inventory = shared })
s.loot(0, { { DEW, 7 }, { HEARTHSTONE, 1 } })
s.loot(2, { { DEW, 3 } })
s.put(-1, { { PIE, 40 } })
s.fire("BANKFRAME_OPENED")
s.fire("BANKFRAME_CLOSED")
s.logout()
check("bags packed in itemID order", shared["Mossbark-Mankrik"].bags, "6948:1 8766:10")
check("bank packed", shared["Mossbark-Mankrik"].bank, "8950:40")
check("class recorded", shared["Mossbark-Mankrik"].class, "DRUID")
local alt = session({ name = "Thornhoof", inventory = shared })
check("the alt sees the druid's pie, bags and bank apart", plainLine(alt.hover(PIE)[3]), " Mossbark | 40 Bank")

print("8. A bank never opened is not written as empty")
shared = {}
s = session({ name = "Fresh", inventory = shared })
s.loot(0, { { DEW, 1 } })
s.logout()
check("bags written", shared["Fresh-Mankrik"].bags, "8766:1")
check("bank left unknown", shared["Fresh-Mankrik"].bank, nil)

print("9. The Restocker panel's switch silences it")
s = session({ inventory = realmInventory(), enabled = false })
s.put(0, { { DEW, 7 } })
check("no lines", #s.hover(DEW), 0)
s.ns.db.global.inventoryReport = true
check("back on, with no reload", #s.hover(DEW) > 0, true)

print("10. One block per showing, however often Era fires OnTooltipSetItem")
s = session({ inventory = realmInventory() })
s.put(0, { { DEW, 7 } })
local first = #s.hover(DEW)
check("a second fire adds nothing", #s.again(), first)
check("a fresh showing reports again", #s.hover(DEW), first)
check("the clicked-link tooltip reports too", #s.hover(DEW, ItemRefTooltip), first)

print("11. Forever: the post-call, the bank's tabs, and only the two tooltips")
s = session({ forever = true, inventory = realmInventory() })
s.put(0, { { DEW, 7 } })
s.put(6, { { DEW, 4 } })
s.put(7, { { DEW, 5 } })
s.fire("BANKFRAME_OPENED")
check("the purchased tabs are the bank", plainLine(s.hover(DEW)[3]), " Mossbark | 7 Bag, 9 Bank")
local comparison = NewTooltip("ShoppingTooltip1")
check("a comparison tooltip gets nothing", #s.hover(DEW, comparison), 0)
check("the Forever post-call path adds one block", plain(s.hover(DEW)[2].left), "Inventory Report // C & R")

print("12. The bank's late arrivals are caught by the settle look")
s = session({ name = "Latecomer" })
s.fire("BANKFRAME_OPENED")
s.put(-1, { { PIE, 6 } })
s.settle()
check("counted after the settle delay", plainLine(s.hover(PIE)[3]), " Latecomer | 6 Bank")

print("13. The hooks go in after the login delay, so the block lands under other add-ons' lines")
s = session({ inventory = realmInventory(), early = true })
s.put(0, { { DEW, 7 } })
check("nothing is hooked at login itself", #s.hover(DEW), 0)
check("the hook waits on a timer of several seconds", (s.pendingDelay() or 0) >= 3, true)
s.settle()
check("once it has passed, the report is there", plain(s.hover(DEW)[2].left), "Inventory Report // C & R")

print("14. A Forever character is recorded, and listed, under its first name and surname")
shared = {}
s = session({ name = "Gogodruid", surname = "Forever", forever = true, inventory = shared })
s.loot(0, { { DEW, 6 } })
s.logout()
check("keyed by the whole name", shared["Gogodruid Forever-Mankrik"] ~= nil, true)
check("and named by it", shared["Gogodruid Forever-Mankrik"].name, "Gogodruid Forever")
alt = session({ name = "Gogohunter", surname = "Classic", class = "HUNTER", forever = true, inventory = shared })
check("which is how an alt lists it", plainLine(alt.hover(DEW)[3]), " Gogodruid Forever | 6 Bag")
alt.put(0, { { DEW, 2 } })
check("and how it lists itself, on top", plainLine(alt.hover(DEW)[3]), " Gogohunter Classic | 2 Bag")

print("15. The bags saved are the ones last read while playing, never a read made at logout")
shared = {}
s = session({ name = "Mossbark", inventory = shared })
s.put(0, { { DEW, 7 }, { HEARTHSTONE, 1 } })
s.fire("PLAYER_ENTERING_WORLD")
s.logout()
check("bags that never changed are read on arriving in the world", shared["Mossbark-Mankrik"].bags, "6948:1 8766:7")
s = session({ name = "Mossbark", inventory = shared })
s.logout()
check("a session that never read its bags keeps the last snapshot", shared["Mossbark-Mankrik"].bags, "6948:1 8766:7")
s = session({ name = "Mossbark", inventory = shared })
s.loot(0, { { DEW, 7 }, { HEARTHSTONE, 1 } })
s.combat(true)
s.loot(0, { { DEW, 5 }, { HEARTHSTONE, 1 } })
s.combat(false)
s.logout()
check("a change made mid-fight is read when the fight ends", shared["Mossbark-Mankrik"].bags, "6948:1 8766:5")
s = session({ name = "Mossbark", inventory = shared })
s.loot(0, {})
s.logout()
check("bags emptied while playing are saved as empty", shared["Mossbark-Mankrik"].bags, "")

print("16. A renamed character's old record goes at its next login, found by its GUID")
shared = {}
s = session({ name = "Oldname", guid = "Player-1-0001", inventory = shared })
s.loot(0, { { DEW, 4 } })
s.logout()
session({ name = "Gogohunter", class = "HUNTER", guid = "Player-1-0002", inventory = shared })
session({ name = "Newname", guid = "Player-1-0001", inventory = shared })
check("the old name's record is gone", shared["Oldname-Mankrik"], nil)
check("the new one carries the GUID", shared["Newname-Mankrik"].guid, "Player-1-0001")
check("another character's record stays", shared["Gogohunter-Mankrik"] ~= nil, true)

print("17. Forever's reagent bag is recorded with the bags; on Era container 5 is a bank bag")
shared = {}
s = session({ name = "Gogodruid", forever = true, inventory = shared })
s.loot(0, { { DEW, 2 } })
s.loot(5, { { PIE, 9 } })
s.logout()
check("the reagent bag's items are in the bags line", shared["Gogodruid-Mankrik"].bags, "8766:2 8950:9")
shared = {}
s = session({ name = "Mossbark", inventory = shared })
s.loot(0, { { DEW, 2 } })
s.loot(5, { { PIE, 9 } })
s.logout()
check("on Era container 5 stays out of the bags line", shared["Mossbark-Mankrik"].bags, "8766:2")

print("18. A new character under a deleted one's name starts with no bags or bank")
shared = {
	["Reborn-Mankrik"] = {
		name = "Reborn",
		realm = "Mankrik",
		class = "DRUID",
		guid = "Player-1-0009",
		bags = "8766:40",
		bank = "8950:12",
	},
}
s = session({ name = "Reborn", guid = "Player-1-0010", inventory = shared })
check("the old bags are dropped", shared["Reborn-Mankrik"].bags, nil)
check("the old bank is dropped", shared["Reborn-Mankrik"].bank, nil)
check("its bank counts as 0", #s.hover(PIE), 0)
check("the record takes the new GUID", shared["Reborn-Mankrik"].guid, "Player-1-0010")
shared = {
	["Steady-Mankrik"] = { name = "Steady", realm = "Mankrik", guid = "Player-1-0011", bank = "8950:12" },
}
s = session({ name = "Steady", guid = "Player-1-0011", inventory = shared })
check("the same character keeps its bank", plainLine(s.hover(PIE)[3]), " Steady | 12 Bank")

print("19. The tooltip is shown again after the block, so it resizes to fit")
s = session({ inventory = realmInventory() })
s.put(0, { { DEW, 7 } })
GameTooltip.shown = false
s.hover(DEW)
check("Show called after the lines", GameTooltip.shown, true)

print("20. Forget drops another character's record and its own profile's list choice")
local sv = {
	profileKeys = {
		["Thornhoof - Mankrik"] = "Thornhoof - Mankrik",
		["Coinpurse - Mankrik"] = "Bankers",
		["Quickshot - Mankrik"] = "Bankers",
	},
	profiles = {
		["Thornhoof - Mankrik"] = { restockList = "Druid (3)" },
		Bankers = { restockList = "Bank Alts" },
	},
}
local inventory = realmInventory()
s = session({ inventory = inventory, sv = sv })
s.put(0, { { DEW, 7 } })
check("Thornhoof is listed before", plainLines(s.hover(DEW)):find("Thornhoof", 1, true) ~= nil, true)
s.ns.ForgetRecordedCharacter("Thornhoof-Mankrik")
check("its record is gone", inventory["Thornhoof-Mankrik"], nil)
check("its counts leave the tooltip at once", plainLines(s.hover(DEW)):find("Thornhoof", 1, true), nil)
check("and the total drops with them", plainLine(s.hover(DEW)[#s.hover(DEW)]), " Total | 57")
check("its own profile's list choice is cleared", sv.profiles["Thornhoof - Mankrik"].restockList, nil)
s.ns.ForgetRecordedCharacter("Coinpurse-Mankrik")
check("a profile shared with another character keeps its list", sv.profiles.Bankers.restockList, "Bank Alts")
s.ns.ForgetRecordedCharacter("Mossbark-Mankrik")
check("the character playing cannot be forgotten", inventory["Mossbark-Mankrik"] ~= nil, true)

print("")
if failures == 0 then
	print("ALL INVENTORY REPORT SCENARIOS PASSED")
else
	print(("%d INVENTORY REPORT CHECK(S) FAILED"):format(failures))
	os.exit(1)
end
