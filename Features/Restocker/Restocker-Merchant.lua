local _, ns = ...
local L = ns.L

--[[
    Read by the bank restock as a hard gate: C_Container.UseContainerItem SELLS
    while a merchant window is open, so anything that moves an item has to know.
]]
ns.merchantIsOpen = false
ns.merchantBuyingSkipped = false

--[[
    Restock throttle: the client can fire MERCHANT_SHOW more than once per visit.
    Closing the merchant resets it, so the next visit restocks however soon it opens.
]]
local lastTimeRestocked = -math.huge

function ns.ResetMerchantRestockThrottle()
	lastTimeRestocked = -math.huge
end

local COPPER_PER_GOLD = 10000
ns.COPPER_PER_GOLD = COPPER_PER_GOLD

-- Defined just above ns.RestockFromMerchant; forward-declared for the order builders that call it first.
local NewPurchaseOrder

local function CountTableItems(theTable)
	if not theTable then
		return 0
	end

	local count = 0
	for _, _ in pairs(theTable) do
		count = count + 1
	end
	return count
end

--[[
    NOTE: this add-on must NEVER sell at a merchant. Having too many of an item is fine and is
    left untouched. There is no sell path at all: only BuildPurchaseOrder (buy when too few).
]]

--------------------------------------------------------------------------------
-- Buy Extra
--------------------------------------------------------------------------------

--[[
    A normal order asks for the shortfall and stops there. An Extra row asks for
    whatever a LIMITED vendor slot is holding, however much of it the player
    already has: the scarce Classic consumables (Major Mana Potions and the like)
    sit behind a few-at-a-time slot that trickles back, so the useful behaviour is
    to clear the slot every time you walk past rather than to top up to a number.

    That means an Extra row needs an order even when the shortfall is zero, which
    is why the amount gate below is skipped for it. The order still carries the
    ordinary shortfall as its amount -- never a guess at what the vendor holds,
    which is unknown until PurchaseMerchantItem reads the slot -- so partial-fill
    reporting keeps working off the real target. An amount of 0 is a legitimate
    Extra order: nothing is owed, so anything bought fills it.

    Extra rides on top of Buy rather than beside it. ns.RestockFromMerchant already skips
    records with buyFromMerchant off before calling this, so an Extra row with Buy
    switched off never reaches here.
]]
local function BuildPurchaseOrder(purchaseOrders, eachRestockRecord, vendorReaction)
	--[[
	    Counted by itemID, the same key BuildGroceryList and the crafting order use,
	    so all three agree on what the bags hold. A name-keyed count reads 0 for a
	    saved line whose name never resolved, and the order then buys a full stack
	    of something the bags are already carrying.
	]]
	local haveInBag = C_Item.GetItemCount(eachRestockRecord.itemID or eachRestockRecord.itemName, false, false) or 0
	local amount = eachRestockRecord.amount or 0
	local requiredReaction = eachRestockRecord.reaction or 0
	local buyExtra = eachRestockRecord.buyExtra == true

	--[[
	    A vendor below the item's required standing is skipped in silence:
	    announcing every gated item at every vendor would flood chat.
	]]
	if requiredReaction <= vendorReaction and (amount > 0 or buyExtra) then
		--[[
		    Clamped at zero: an already over-stocked Extra row owes nothing, and a
		    negative amount would shrink the order it merges into below.
		]]
		local toBuy = math.max(0, amount - haveInBag)

		-- Keyed by itemID, which the merchant slot's link carries too; a row with none cannot be matched.
		local itemID = eachRestockRecord.itemID
		if itemID and (toBuy > 0 or buyExtra) then
			local purchaseOrder = purchaseOrders[itemID]
			if not purchaseOrder then
				purchaseOrder = NewPurchaseOrder(toBuy, itemID)
				purchaseOrders[itemID] = purchaseOrder
			else
				purchaseOrder.amount = purchaseOrder.amount + toBuy
				purchaseOrder.remaining = purchaseOrder.remaining + toBuy
			end

			--[[
			    Flagged on the ORDER, not re-read from the record later: a crafting
			    reagent can merge into this same entry, so the buy loop needs the flag
			    on the thing it actually holds.
			]]
			if buyExtra then
				purchaseOrder.buyExtra = true
			end
		end
	end
end

--------------------------------------------------------------------------------
-- Grocery List
--------------------------------------------------------------------------------

--[[
    The rows of the current list the bags are short of right now, sorted by
    name: every short row, or with buyOnly only those with Buy on. Each is
    {itemID, itemName, have, wanted, needed}; have and wanted ride along for
    the reminders, whose low/out split reads the ratio
    (ns.SplitRestockShortfall) and whose Verbose mode prints it.
]]
local function BuildShortRows(buyOnly)
	local settings = ns.restockSettings
	local restockList = settings and settings.lists and settings.lists[settings.currentList]
	local list = {}
	if not restockList then
		return list
	end

	for _, record in pairs(restockList) do
		local wanted = record.amount or 0
		local key = record.itemID or record.itemName
		-- nil buyFromMerchant defaults to true, the same rule ns.RestockFromMerchant uses
		local buys = record.buyFromMerchant == nil or record.buyFromMerchant
		if key and wanted > 0 and (buys or not buyOnly) then
			local have = C_Item.GetItemCount(key, false, false) or 0
			local short = wanted - have
			if short > 0 then
				list[#list + 1] = {
					itemID = record.itemID,
					itemName = record.itemName,
					have = have,
					wanted = wanted,
					needed = short,
				}
			end
		end
	end

	table.sort(list, function(a, b)
		return (a.itemName or "") < (b.itemName or "")
	end)
	return list
end

--[[
    Every row the current list is short of right now, Buy on or off, as the
    Restock window's Keep marks show them: a row the bank is meant to fill
    still counts when the bank had none. Used by the entering-town reminder,
    the reminders after a merchant or bank window closes, and the Restock
    window's status-line tooltip.
]]
function ns.BuildRestockShortfallList()
	return BuildShortRows(false)
end

--[[
    What the current list is short of right now with Buy on: the same shortfall
    BuildPurchaseOrder computes, minus the vendor. Used by the mini-map menu
    and Diagnostics, neither of which reads a vendor's stock.

    Two differences from a real purchase order, both because there is no vendor:
    the required-reputation gate is skipped (it depends on which vendor you walk
    up to), and crafting reagents are left out (ns.BuildCraftingPurchaseOrder
    resolves those against the merchant's stock). So this answers "what am I low on", which is
    what a shopping list is, rather than "what will this vendor sell me".

    Counts are bags only -- C_Item.GetItemCount(id, false, false) -- matching what the
    merchant restock compares against, so the list agrees with what would
    actually be bought.
]]
function ns.BuildGroceryList()
	return BuildShortRows(true)
end

--[[
    Do the bags hold fewer of this row's item than its Keep amount? The grocery
    list's own shortfall, asked of one row and without its Buy gate: the Restock
    window marks every short row, not only the ones a merchant would be asked
    for, so a row the bank is meant to fill is marked too.

    Bags only and counted by the same key, so a row this calls short with Buy on
    is always an order on the list above. A Keep of 0 asks for nothing and is
    never short; with Store on it sends the whole stock to the bank.
]]
function ns.IsRestockItemShort(record)
	local wanted = record.amount or 0
	local key = record.itemID or record.itemName
	return key ~= nil and wanted > 0 and (C_Item.GetItemCount(key, false, false) or 0) < wanted
end

--[[
    The grocery list's length and how many rows are short at all, Buy or not,
    in one pass and without building either list: the window's status line asks
    on every redraw and every bag change while it is open. Counts by the same
    rules as ns.BuildGroceryList and ns.IsRestockItemShort, so short is
    ns.BuildRestockShortfallList's length.
]]
function ns.CountRestockOrders(restockList)
	local orders, short = 0, 0
	for _, record in pairs(restockList) do
		if ns.IsRestockItemShort(record) then
			short = short + 1
			if record.buyFromMerchant == nil or record.buyFromMerchant then
				orders = orders + 1
			end
		end
	end
	return orders, short
end

local function UpdatePurchaseOrdersWithCraftingReagents(purchaseOrders, reagentID, toBuy)
	if not purchaseOrders[reagentID] then
		purchaseOrders[reagentID] = NewPurchaseOrder(toBuy, reagentID)
	else
		local purchase = purchaseOrders[reagentID]
		purchase.amount = purchase.amount + toBuy
		purchase.remaining = purchase.remaining + toBuy
	end
end

--[[
    The item a merchant slot sells, and its link. The ID is read straight off the slot where the client
    can, since a slot's link is nil until the client has resolved its item; the link can still be nil.
]]
local function MerchantSlotItemID(index)
	local link = GetMerchantItemLink(index)
	local itemID = ns.GetMerchantItemID(index)
	return itemID or (link and tonumber(link:match("item:(%d+)"))), link
end

--------------------------------------------------------------------------------
-- All or Nothing Reagents
--------------------------------------------------------------------------------

--[[
    Crafting reagents (rogue poison ingredients) are bought only at a vendor
    that stocks EVERY reagent the crafting order still needs. Half a recipe is
    worse than none: a trade-goods vendor carrying Crystal Vials but no Dust of
    Deterioration would fill the bags with vials that cannot become poisons until
    some other vendor supplies the rest. A poison supplier carries the full set,
    so this gate simply keeps the reagent buying at poison suppliers.

    "Needs" means an amount still to buy after bags were counted -- a reagent
    the bags already cover is not required of the vendor, so dust-only is fine
    when the vials are in the bags. "Stocks" means the slot can be bought from
    right now, for gold alone: unlimited (-1) or a limited count above zero,
    and a slot PurchaseMerchantItem would not pass over. A sold-out limited
    slot counts as NOT stocked -- buying the others would strand the player
    exactly the way this rule forbids.

    Quantity coverage is deliberately not required: a limited slot holding 4
    of the 6 dust wanted still crafts 4 poisons, and the chunked buy loop
    already caps to vendor stock. The rule is about missing reagent TYPES.

    This gate covers the crafting order only. An item the player put on the
    Restock List directly (vials included) is their explicit ask and buys
    exactly as before.
]]
local function VendorStocksAllReagents(craftingPurchaseOrder)
	local needed = {}
	local neededCount = 0
	for reagentID, amount in pairs(craftingPurchaseOrder) do
		if amount > 0 then
			needed[reagentID] = true
			neededCount = neededCount + 1
		end
	end

	-- Nothing left to buy: the gate passes and no reagent line is at stake.
	if neededCount == 0 then
		return true, false
	end

	local stockedCount = 0
	for i = 1, GetMerchantNumItems() do
		local _, _, _, _, numAvailable, isPurchasable, _, hasExtendedCost = ns.GetMerchantItemInfo(i)
		local itemID = MerchantSlotItemID(i)
		if
			itemID
			and needed[itemID]
			and isPurchasable
			and not hasExtendedCost
			and (numAvailable == -1 or numAvailable > 0)
		then
			needed[itemID] = nil -- count each reagent once, however many slots carry it
			stockedCount = stockedCount + 1
			if stockedCount == neededCount then
				return true, true
			end
		end
	end

	return false, stockedCount > 0
end

--[[
    Buys one merchant slot if it is on the purchase order, against what the
    order still owes, and adds the UNITS it bought to the order. Count UNITS,
    never BuyMerchantItem calls: forty juice bought in stacks of twenty is two
    calls, and "2" is not a number any player can interpret.

    A merchant can list one item in more than one slot, and orders are keyed by
    itemID, so every such slot reads the same order. Each slot therefore
    buys from remaining, not from the order's whole amount, or a second slot
    would buy the order again. Whether an order was filled is decided once
    its buys have landed (ns.AwaitMerchantRun), from what reached the bags:
    bag counts do not update until the server answers, after the whole run.

    budget is the run's money and bag space (ns.RestockFromMerchant), spent down
    chunk by chunk: a chunk the player cannot pay for or carry is never sent, so
    the order stops there and counts only what was. A chunk refused for money
    sets budget.outOfGold and one refused for room budget.outOfSpace, so the run
    can say why it fell short.

    A slot this character cannot buy from (a reputation item without the
    standing) is passed over, since the server refuses every call, and so is
    one that costs honor, tokens or items besides gold, which the run has no
    business spending.
]]
local function PurchaseMerchantItem(i, purchaseOrders, budget)
	local _, _, price, batchQuantity, merchantAvailable, isPurchasable, _, hasExtendedCost = ns.GetMerchantItemInfo(i)
	if not isPurchasable or hasExtendedCost then
		return
	end
	local itemID, itemLink = MerchantSlotItemID(i)

	local buyItem = itemID and purchaseOrders[itemID]
	local unitsOrdered = 0

	if buyItem then
		--[[
		    The cached record can lag the link. Until it arrives, the merchant slot's own
		    stack size stands in, with a bare record so bag space still counts room in
		    partial stacks; failing both, single-unit buys, which BuyMerchantItem accepts
		    for anything.
		]]
		local itemInfo = ns.GetItemData(itemLink or itemID)
		local slotMaxStack = GetMerchantItemMaxStack(i)
		if not itemInfo and slotMaxStack and slotMaxStack > 0 then
			itemInfo = { itemID = itemID, itemStackCount = slotMaxStack }
		end
		local stackCount = itemInfo and itemInfo.itemStackCount or 1
		-- One call buys at most what the slot itself allows, which can be less than the item's stack.
		if slotMaxStack and slotMaxStack > 0 then
			stackCount = math.min(stackCount, slotMaxStack)
		end
		if stackCount < 1 then
			stackCount = 1
		end

		--[[
		    HOW MUCH TO ASK FOR

		    BuyMerchantItem will not sell more than one stack per call, which is what
		    the stackCount loop below is for. Every purchase must go through that
		    loop, capped ones included: a single call for a limited slot holding more
		    than one stack -- a poison supplier's reagents, exactly the case this path
		    exists for -- is rejected, yet would still credit the full amount and
		    report an order filled that never arrived. Settling the target first lets
		    one chunked loop serve every case.

		    A positive numAvailable is a LIMITED slot: a fixed few units that trickle
		    back over time. Unlimited stock reports -1 and sold out reports 0, so that
		    is the only reading either rule below can act on.

		    Ordinary orders ask for what they still owe, capped DOWN to what the slot
		    holds. An Extra order takes the slot's whole count instead, up or down: that is the feature, buying past
		    the target amount when the vendor holds more than is owed, and buying at
		    all when nothing is owed. Unlimited slots fall through untouched by
		    design -- "buy every one they have" has no end on a slot that never runs
		    out, so Extra deliberately does nothing there.
		]]
		local wanted = buyItem.remaining
		if merchantAvailable > 0 then
			if buyItem.buyExtra then
				wanted = merchantAvailable
			elseif wanted > merchantAvailable then
				wanted = merchantAvailable
			end
		end

		--[[
		    A sold-out slot reports numAvailable 0; unlimited stock reports -1, which
		    is why the cap above tests for a POSITIVE count. Nothing can be bought
		    from an empty slot, so the loop is skipped rather than run into a server
		    that rejects every call -- and skipping it adds nothing to the order, which
		    is what stops a slot that gave us nothing from announcing a partial fill.
		]]
		if merchantAvailable ~= 0 then
			-- The slot's price buys its batch quantity (arrows come by the 200).
			local unitPrice = (price or 0) / math.max(batchQuantity or 1, 1)
			for n = wanted, 1, -stackCount do
				local chunk = (n > stackCount) and stackCount or n
				local cost = math.ceil(unitPrice * chunk)
				if cost > budget.money then
					budget.outOfGold = true
					break
				end
				if not ns.ClaimBagSpace(budget.space, itemInfo, chunk) then
					budget.outOfSpace = true
					break
				end
				BuyMerchantItem(i, chunk)
				budget.money = budget.money - cost
				buyItem.spent = buyItem.spent + cost
				unitsOrdered = unitsOrdered + chunk
			end
		end

		-- The summary lists items in the order the vendor sold them.
		if unitsOrdered > 0 and not buyItem.sequence then
			budget.sequence = (budget.sequence or 0) + 1
			buyItem.sequence = budget.sequence
		end
		buyItem.remaining = math.max(0, buyItem.remaining - unitsOrdered)
		buyItem.bought = buyItem.bought + unitsOrdered
	end
end

--[[
    One vendor's worth of an item to buy. Transient: a purchase order lives for
    the length of one merchant visit and is never saved. remaining is what it
    still owes as its slots are bought, bought is what the run sent for and
    spent what that cost; startCount is what the bags held before, so what
    actually arrived is read against it once the server has answered.
]]
function NewPurchaseOrder(amount, itemID)
	return {
		amount = amount,
		remaining = amount,
		bought = 0,
		spent = 0,
		itemID = itemID,
		startCount = C_Item.GetItemCount(itemID, false, false) or 0,
	}
end

function ns.RestockFromMerchant()
	local settings = ns.restockSettings
	if CountTableItems(settings.lists[settings.currentList]) == 0 then
		return
	end

	if GetTime() - lastTimeRestocked < 1 then
		return
	end

	lastTimeRestocked = GetTime()

	-- A run still waiting on its buys reports now, so its counts aren't read against this run's.
	ns.ReportPendingMerchantRun()

	if settings.autoOpenAtMerchant then
		ns.ShowRestockWindowForVisit()
	end

	local craftingPurchaseOrder = ns.BuildCraftingPurchaseOrder() or {}

	--[[
	    All-or-nothing (see VendorStocksAllReagents above): a vendor missing any
	    needed reagent buys NO reagents. The print fires only when this vendor
	    stocked some of them, which is the case worth reporting, and stays silent
	    at vendors that stock none, where a skipped reagent order is not news.
	]]
	local allReagentsStocked, anyReagentStocked = VendorStocksAllReagents(craftingPurchaseOrder)
	if not allReagentsStocked then
		if anyReagentStocked then
			ns.PrintMessage(L["RESTOCKER_REAGENTS_SKIPPED"])
		end
		craftingPurchaseOrder = {}
	end

	local purchaseOrders = {}
	local restockList = settings.lists[settings.currentList]
	-- "npc" is the unit we are actually interacting with; the vendor is usually not targeted.
	local vendorReaction = UnitReaction("npc", "player") or UnitReaction("target", "player") or 0

	-- Build the Purchase Orders table used for buying items
	for _, eachRestockRecord in pairs(restockList) do
		if eachRestockRecord.buyFromMerchant or eachRestockRecord.buyFromMerchant == nil then -- nil defaults to true
			BuildPurchaseOrder(purchaseOrders, eachRestockRecord, vendorReaction)
		end
	end

	-- Insert craft reagents for missing items into purchase orders, or add
	for reagentID, toBuy in pairs(craftingPurchaseOrder) do
		UpdatePurchaseOrdersWithCraftingReagents(purchaseOrders, reagentID, toBuy)
	end

	--[[
	    Neither the purse nor the bags change until the server answers, which is after this
	    whole run has been sent, so both are read once here and spent down as purchases go
	    out. That is what keeps the run from ordering what the player cannot pay for or
	    carry, and then counting it as bought.
	]]
	local startingMoney = GetMoney()
	local budget = { money = startingMoney, space = ns.NewBagSpace(ns.restockPlayerBags) }

	--[[
	    The Gold Reserve comes off the top, so the run can spend only what sits
	    above it, at every level. A purse already at or below the reserve leaves
	    nothing, which pauses buying at every vendor until the player is richer, while the bank
	    restock, which costs nothing, carries on.
	]]
	local reserveCopper = (settings.goldReserveAmount or 0) * COPPER_PER_GOLD
	if settings.goldReserve then
		budget.money = math.max(0, budget.money - reserveCopper)
	end

	-- Loop through vendor items
	for i = 1, GetMerchantNumItems() do
		PurchaseMerchantItem(i, purchaseOrders, budget)
	end

	ns.AwaitMerchantRun({
		orders = purchaseOrders,
		outOfGold = budget.outOfGold,
		outOfSpace = budget.outOfSpace,
		settings = settings,
		startingMoney = startingMoney,
		waiters = {},
	})
end
