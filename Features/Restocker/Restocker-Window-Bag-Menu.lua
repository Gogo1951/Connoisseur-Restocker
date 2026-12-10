local _, ns = ...
local L = ns.L

--------------------------------------------------------------------------------
-- Add Item From Bags
--------------------------------------------------------------------------------

--[[
    [Add Item From Bags      v]

    The control row's menu: everything in the character's bags that the list
    does not hold yet, by name, and a click adds it. What a player is already
    carrying is most of what a list starts from, and this puts it on the list
    without dragging it out of a bag or looking up its item ID.

    A pick lands like any other add (ns.AddRestockItem in Restocker-List.lua):
    one stack to keep, every switch on, first in the New group. The menu closes
    on the pick, as a menu does, and the item is not in it the next time.

    Built on every open rather than kept, from the bags as they are then and
    the list in use, so nothing has to be kept in step with either.

    A field and a menu, like the list selector above it: the field is the
    window's own (ns.CreateRestockMenuField in Restocker-Window-Widgets.lua),
    and the menu is the window's kit menu (ns.RestockMenu, in the same file).
    Restocker-Window.lua places the field on the row and sizes it.
]]
local ARROW_SIZE = 16 -- two under the row's 18px fields

--------------------------------------------------------------------------------
-- Items
--------------------------------------------------------------------------------

-- What the menu lists: each item in the bags that is not on the list in use, in the order the list's own rows take.
local function ItemsToAdd()
	local settings = ns.restockSettings
	local list = settings.lists[settings.currentList]

	local items = {}
	for _, item in ipairs(ns.GetRestockBagItems()) do
		if list[item.itemID] == nil then
			items[#items + 1] = item
		end
	end

	table.sort(items, function(a, b)
		local left, right = a.name or "", b.name or ""
		if left ~= right then
			return left < right
		end
		return a.itemID < b.itemID
	end)
	return items
end

--------------------------------------------------------------------------------
-- Menu
--------------------------------------------------------------------------------

--[[
    Hangs under the field and grows to fit every item, scrolling only past the
    screen. Each row is the kit's item row: its icon, its name in its quality
    color, and how many the bags hold; hovering one shows the item's own
    tooltip. A pick adds the item and closes the menu.
]]
local bagField

local function CloseBagMenu()
	if bagField and ns.RestockMenu:IsOpenFor(bagField) then
		ns.RestockMenu:Close()
	end
end

ns.CloseRestockBagMenu = CloseBagMenu

local function BagEntries()
	local entries = {}
	for _, item in ipairs(ItemsToAdd()) do
		local itemID = item.itemID
		entries[#entries + 1] = {
			kind = "item",
			itemID = itemID,
			link = item.link,
			count = C_Item.GetItemCount(itemID, false, false) or 0,
			onClick = function()
				ns.AddRestockItem(itemID)
			end,
		}
	end
	--[[
	    Empty bags, or bags holding nothing the list lacks. The menu still opens,
	    on one line that cannot be picked, so the click is answered instead of
	    looking like a control that did not work.
	]]
	if not entries[1] then
		entries[1] = { kind = "note", left = L["RESTOCKER_ADD_FROM_BAGS_NONE"] }
	end
	return entries
end

--[[
    The field and its arrow open the menu, and close it again when it is already
    open. With an item in hand a click there is a drop instead, which the field
    itself takes (ns.CreateRestockMenuField).
]]
local function ToggleBagMenu(anchor)
	if ns.RestockMenu:IsOpenFor(anchor) then
		ns.RestockMenu:Close()
		return
	end
	-- One menu at a time: each open clears the rest.
	ns.CloseRestockMenus()
	bagField = anchor
	ns.RestockMenu:Open(anchor, BagEntries())
end

--------------------------------------------------------------------------------
-- Widget
--------------------------------------------------------------------------------

function ns.CreateRestockBagMenu(addonFrame, controlRow)
	local field = ns.CreateRestockMenuField(controlRow, ARROW_SIZE, ToggleBagMenu)

	--[[
	    The caption is all the field ever shows: a pick is carried out, never
	    held, so there is no chosen value for it to give way to. It is drawn as
	    the placeholders either side of it are, in their font and their grey
	    (the maintainer's ruling): the row's three fields then read alike, each
	    saying what it is for, and the arrow is what says this one opens.
	    Anchored on both sides with no wrap, as they are, so a longer caption
	    in another locale truncates inside the field instead of running under
	    the arrow.
	]]
	local caption = field:CreateFontString(nil, "OVERLAY")
	caption:SetFontObject("GameFontDisableSmall")
	caption:SetPoint("LEFT", field, "LEFT", 4, 0)
	caption:SetPoint("RIGHT", field.arrow, "LEFT", -2, 0)
	caption:SetJustifyH("LEFT")
	caption:SetWordWrap(false)
	caption:SetText(L["RESTOCKER_ADD_FROM_BAGS"])
	field.caption = caption

	ns.SetupRestockerTooltip(field, L["RESTOCKER_ADD_FROM_BAGS"], L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"])

	addonFrame.bagMenu = field
	return field
end
