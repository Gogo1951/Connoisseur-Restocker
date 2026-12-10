local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

--------------------------------------------------------------------------------
-- List Bar
--------------------------------------------------------------------------------

--[[
    List  [selector.........v]  Used by Mossbark, Thornhoof ... [Manage Lists]

    The window's top row: which Restock List this character is on, who else is
    on it, and the things done to a whole list. It leads the window because
    everything under it -- the filter, the rows, the orders counted at the
    bottom -- belongs to the list it names.

    "Used by" is the line that makes a shared list visible. Lists are shared on
    purpose (one Druid list for every Druid), and sharing is silent everywhere
    else: nothing on a row says an edit here lands on another character too.

    New, Copy, Rename and Delete sit behind one Manage Lists button rather than
    out as four. They are rare, they act on the whole list, and Delete in
    particular should not be one stray click from the controls used every
    visit.

    The list selector is an InputBoxTemplate field, not an AceGUI Dropdown.
    Every other control in this window is a Blizzard template, so the one
    AceGUI widget read as foreign -- and skins that restyle AceGUI globally
    (ElvUI ships one) restyle it and nothing around it, which made the mismatch
    worse and moved the geometry its neighbours were positioned against.

    It opens the window's kit menu on click (ns.RestockMenu, in
    Restocker-Window-Widgets.lua), as the reputation and column menus do:
    Blizzard's UIDropDownMenu drives shared global frames its own secure code
    uses and leaves taint behind, and the kit's frames are its own. Manage
    Lists opens the same menu, off its corner.
]]
local BAR_HEIGHT = 22
local BAR_GAP = 8 -- clear space between the inset's top edge and the bar
local BAR_INSET_LEFT = 16 -- the control row's own insets, so the two rows share their edges
local BAR_INSET_RIGHT = 12
local BAR_RULE_DROP = 5 -- the hairline under the bar, halfway to the control row
local LIST_SELECTOR_WIDTH = 190 -- holds a full Name-Realm, which an old list can be named
local SELECTOR_ARROW_SIZE = 18
local BAR_ITEM_GAP = 12
local BUTTON_GAP = 4

--[[
    What the bar takes off the top of the inset, its clear space included.
    Restocker-Window.lua starts the control row under it.
]]
ns.RESTOCK_LIST_BAR_SPAN = BAR_GAP + BAR_HEIGHT

local GOLD = ns.COLORS_RGB.TITLE

--------------------------------------------------------------------------------
-- Used By
--------------------------------------------------------------------------------

--[[
    A list's characters as one run of text, each name in its class color, or
    nil when no character is on it. A character is its class color wherever the
    add-on names one (the Inventory Report does the same), which is what lets a
    list's line be read at a glance.

    plain is the color the run sits in. It draws the separators, and any name
    whose class the add-on has not recorded yet (ns.GetRestockListUsers), so
    each caller says what an uncolored name looks like beside its own text.
]]
local function JoinUsers(users, plain)
	if #users == 0 then
		return nil
	end
	local names = {}
	for index, user in ipairs(users) do
		names[index] = (ns.GetClassColor(user.class) or plain) .. user.name .. "|r"
	end
	return table.concat(names, plain .. L["LIST_SEPARATOR"] .. "|r")
end

--[[
    The bar's "Used by" line for the list in use. Never empty: the window only
    shows the list this character is on, so the character is always among them.
]]
local function UsedByText(listName)
	local names = JoinUsers(ns.GetRestockListUsers(listName), GetColor("TEXT"))
	-- Muted is opened again behind the names, for whatever a locale's wording puts after them.
	return GetColor("MUTED") .. string.format(L["RESTOCKER_USED_BY"], names .. GetColor("MUTED")) .. "|r"
end

--------------------------------------------------------------------------------
-- Menus
--------------------------------------------------------------------------------

--[[
    The list menu and the Manage Lists menu both open the window's one kit
    menu, so only one is ever up. Each closes it only while it is open for its
    own anchor, so closing these never shuts a menu something else opened.
]]
local listAnchor, manageAnchor

local function CloseListMenus()
	if
		(listAnchor and ns.RestockMenu:IsOpenFor(listAnchor))
		or (manageAnchor and ns.RestockMenu:IsOpenFor(manageAnchor))
	then
		ns.RestockMenu:Close()
	end
end

ns.CloseRestockListMenus = CloseListMenus

-- "Used by Mossbark, Thornhoof.": each name in its class color, muted until its class is known.
local function UsedByNote(listName)
	local names = JoinUsers(ns.GetRestockListUsers(listName), GetColor("MUTED"))
	if not names then
		return nil
	end
	return { kind = "note", left = string.format(L["RESTOCKER_LIST_USED_BY_NOTE"], names) }
end

--[[
    The selector's menu: every saved list, each with a note naming the
    characters on it, then a spacer and the menu's one line, then New List.
    No header: the selector names the list (Style Guide → MENUS).

    Rebuilt on every open rather than cached, so a rename or a delete needs
    nothing kept in sync -- the next open reads the lists as they now are.

    The characters ride under each name because they are what a list's name
    leaves out: "Druid" and "Druid (2)" say nothing about whose each one is,
    and switching onto a list another character uses means editing theirs.
]]
local function OpenListMenu(anchor)
	local settings = ns.restockSettings
	local entries = {}

	-- In the shared A-to-Z order, whose first entry is also where a delete lands (ns.GetRestockListAfterDelete).
	for _, name in ipairs(ns.GetRestockListNames()) do
		entries[#entries + 1] = ns.RestockChoiceRow(name, nil, name == settings.currentList, function()
			-- The list already in use only closes the menu: a switch would clear New and rerun the restock.
			if name ~= ns.restockSettings.currentList then
				ns.SwitchRestockList(name)
			end
		end)
		entries[#entries + 1] = UsedByNote(name)
	end

	entries[#entries + 1] = { kind = "spacer" }
	entries[#entries + 1] = { kind = "separator" }
	entries[#entries + 1] = {
		kind = "action",
		left = L["RESTOCKER_NEW_PROFILE"],
		onClick = function()
			ns.CreateRestockList()
		end,
	}

	listAnchor = anchor
	ns.RestockMenu:Open(anchor, entries)
end

-- The selector and its arrow open the menu, and close it again when it is already open.
local function ToggleListMenu(anchor)
	if ns.RestockMenu:IsOpenFor(anchor) then
		ns.RestockMenu:Close()
		return
	end
	-- One menu at a time: each open clears the rest.
	ns.CloseRestockMenus()
	OpenListMenu(anchor)
end

--------------------------------------------------------------------------------
-- Delete
--------------------------------------------------------------------------------

--[[
    Confirmation for the Manage Lists menu's Delete. The whole message is composed at show
    time and handed in as text_arg1, because how much it has to say depends on
    the list: who else is on it, and the list this character lands on
    afterwards. StaticPopup_Show's fourth argument carries the list's name
    through as the dialog's data, and OnAccept deletes THAT name rather than
    re-reading currentList.

    Load-bearing: the dialog does not lock the window behind it, so a list
    switched in the selector while the confirm is open would otherwise redirect
    the delete onto a list the player was never asked about -- and a Restock
    List has no undo. ns.DeleteRestockList ignores a nil or already-deleted
    name, and moves the character only when the list deleted is the one in use.
]]
-- luacheck: globals StaticPopupDialogs
StaticPopupDialogs["CONNOISSEUR_RESTOCKER_DELETE_LIST"] = {
	text = "%s",
	button1 = YES,
	button2 = NO,
	OnAccept = function(_self, data)
		ns.DeleteRestockList(data)
		ns.UpdateRestockList()
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

--[[
    What the confirm says, a paragraph to a fact: the question, the list's name
    in gold, what happens next, and that it is final.

    "What happens next" must be said before the player agrees. Every other
    character pointed at the list starts its next login on an empty list of the
    same name (ns.InitializeCharacterRestockList recreates a missing one), so they are
    named here while the player can still say no. This character's own landing
    place is named with them: the top list, which may be one another character
    uses and so is worth seeing before agreeing, or -- when this is the last
    list -- a new, empty one.
]]
local function DeleteConfirmText(listName)
	local consequences = {}
	local others = ns.GetRestockListUsers(listName, true)
	if #others > 0 then
		local key = (#others == 1) and "RESTOCKER_DELETE_LIST_SHARED_ONE" or "RESTOCKER_DELETE_LIST_SHARED_MANY"
		consequences[#consequences + 1] = string.format(L[key], JoinUsers(others, GetColor("TEXT")))
	end
	local landing = ns.GetRestockListAfterDelete(listName)
	if landing then
		consequences[#consequences + 1] =
			string.format(L["RESTOCKER_DELETE_LIST_SWITCH"], GetColor("TITLE") .. landing .. "|r")
	else
		consequences[#consequences + 1] = L["RESTOCKER_DELETE_LIST_LAST"]
	end

	return table.concat({
		L["RESTOCKER_DELETE_LIST_QUESTION"],
		GetColor("TITLE") .. listName .. "|r",
		table.concat(consequences, " "),
		L["RESTOCKER_DELETE_LIST_FINAL"],
	}, "|n|n")
end

-- Also asked by /crs profile delete (Restocker-Slash-Command.lua), so both ways in ask the same question.
function ns.ConfirmDeleteRestockList(listName)
	if not listName then
		return
	end
	StaticPopup_Show("CONNOISSEUR_RESTOCKER_DELETE_LIST", DeleteConfirmText(listName), nil, listName)
end

local function ConfirmDeleteCurrentList()
	ns.ConfirmDeleteRestockList(ns.restockSettings.currentList)
end

--------------------------------------------------------------------------------
-- Copy
--------------------------------------------------------------------------------

--[[
    /crs profile copy's confirm (Restocker-Slash-Command.lua): the copy
    replaces everything on the list in use, and a Restock List has no undo,
    so it asks first, naming both lists in gold and any other character who
    uses the list being replaced. The list asked about rides in the data, so
    a switch while the confirm is open copies onto nothing it wasn't asked
    about.
]]
StaticPopupDialogs["CONNOISSEUR_RESTOCKER_COPY_LIST"] = {
	text = "%s",
	button1 = L["RESTOCKER_REPLACE"],
	button2 = CANCEL,
	OnAccept = function(_self, data)
		if data and ns.restockSettings.currentList == data.target then
			ns.CopyIntoCurrentRestockList(data.source)
		end
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

function ns.ConfirmCopyIntoCurrentRestockList(listToCopy)
	local target = ns.restockSettings.currentList
	-- Copying the list in use onto itself changes nothing, so there is nothing to ask.
	if listToCopy == target then
		ns.CopyIntoCurrentRestockList(listToCopy)
		return
	end
	local gold = GetColor("TITLE")
	local text = string.format(L["RESTOCKER_PROFILE_COPY_CONFIRM"], gold .. target .. "|r", gold .. listToCopy .. "|r")
	local others = ns.GetRestockListUsers(target, true)
	if #others > 0 then
		text = text
			.. " "
			.. string.format(
				L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"],
				gold .. target .. "|r",
				JoinUsers(others, GetColor("TEXT"))
			)
	end
	StaticPopup_Show("CONNOISSEUR_RESTOCKER_COPY_LIST", text, nil, { source = listToCopy, target = target })
end

--------------------------------------------------------------------------------
-- Manage Lists Menu
--------------------------------------------------------------------------------

--[[
    A menu off a button, so it opens with a header naming it. Delete sits last,
    in red, under a spacer and the menu's one line, and names how many
    characters use the list.
]]
local MANAGE_ENTRIES = {
	{
		label = "RESTOCKER_NEW_PROFILE",
		run = function()
			ns.CreateRestockList()
		end,
	},
	{
		label = "RESTOCKER_MANAGE_COPY",
		run = function()
			ns.CloneCurrentRestockList()
		end,
	},
	{
		label = "RESTOCKER_RENAME_PROFILE",
		run = function()
			ns.BeginRestockListRename()
		end,
	},
	{ isRule = true },
	{ label = "RESTOCKER_MANAGE_DELETE", run = ConfirmDeleteCurrentList },
}

local function OpenManageMenu(anchor)
	local entries = {
		{ kind = "header", left = L["RESTOCKER_MANAGE"], right = L["ADDON_SHORT_NAME"] },
	}
	for _, entry in ipairs(MANAGE_ENTRIES) do
		if entry.isRule then
			entries[#entries + 1] = { kind = "spacer" }
			entries[#entries + 1] = { kind = "separator" }
		else
			local row = { kind = "action", left = L[entry.label], onClick = entry.run }
			if entry.run == ConfirmDeleteCurrentList then
				local users = ns.GetRestockListUsers(ns.restockSettings.currentList)
				row.right = string.format(L["RESTOCKER_LIST_USED_BY_COUNT"], #users)
				row.leftColor = "OFF"
			end
			entries[#entries + 1] = row
		end
	end

	manageAnchor = anchor
	ns.RestockMenu:Open(anchor, entries, nil, true)
end

local function ToggleManageMenu(anchor)
	if ns.RestockMenu:IsOpenFor(anchor) then
		ns.RestockMenu:Close()
		return
	end
	ns.CloseRestockMenus()
	OpenManageMenu(anchor)
end

--------------------------------------------------------------------------------
-- Rename
--------------------------------------------------------------------------------

--[[
    Renaming swaps the selector for a field holding the list's name, selected
    and ready to type over, with Rename and Cancel beside it. The field exists
    only while a rename is under way, so text sitting in it can never be
    mistaken for the name the list actually has.

    Enter and the Rename button commit. Escape, Cancel and clicking away
    discard, and so does any list event, since ns.RefreshRestockListBar ends
    the rename before it repaints. A Button click does not pull keyboard focus
    off an EditBox, so pressing Rename does not trip the discard -- its OnClick
    reads what was typed.

    New List and Copy both land here: each makes a list under a generated name
    and opens the rename over it, so the real name is one line of typing away.
    They pass the list the character was on, and Escape or Cancel then takes
    the made list back off and returns there, so backing out of a new list
    leaves nothing behind. Clicking away only ends the rename and keeps the
    list under its generated name, the way it keeps a plain rename's old name.
]]
local isRenaming = false
local madeFromList

local function SetRenameShown(bar, shown)
	bar.selector:SetShown(not shown)
	bar.users:SetShown(not shown)
	bar.renameBox:SetShown(shown)
	bar.renameButton:SetShown(shown)
	bar.cancelButton:SetShown(shown)
end

local function EndRename()
	if not isRenaming then
		return
	end
	isRenaming = false
	madeFromList = nil
	SetRenameShown(ns.restockWindow.listBar, false)
end

ns.EndRestockListRename = EndRename

-- Escape and Cancel: a list New List or Copy just made goes again, and the character returns to its list.
local function CancelRename()
	local previousList = madeFromList
	EndRename()
	if previousList then
		ns.DiscardMadeRestockList(previousList)
	end
end

-- previousList is the list the character was on when New List or Copy made the current one; nil for a plain rename.
function ns.BeginRestockListRename(previousList)
	local bar = ns.restockWindow.listBar
	ns.CloseRestockMenus()
	isRenaming = true
	madeFromList = previousList
	SetRenameShown(bar, true)
	bar.renameBox:SetText(ns.restockSettings.currentList or "")
	bar.renameBox:SetFocus()
	bar.renameBox:HighlightText()
end

-- Every path through ns.RenameCurrentRestockList repaints the bar, which ends the rename.
local function CommitRename()
	ns.RenameCurrentRestockList(ns.restockWindow.listBar.renameBox:GetText())
end

--------------------------------------------------------------------------------
-- Widgets
--------------------------------------------------------------------------------

--[[
    The closed selector: the window's menu field (ns.CreateRestockMenuField in
    Restocker-Window-Widgets.lua), showing the active list as its text.
]]
local function CreateListSelector(bar)
	local label = bar:CreateFontString(nil, "OVERLAY")
	label:SetPoint("LEFT", bar, "LEFT", 0, 0)
	label:SetFontObject("GameFontNormal")
	label:SetText(L["RESTOCKER_PROFILE_LABEL"])
	bar.label = label

	local selector = ns.CreateRestockMenuField(bar, SELECTOR_ARROW_SIZE, ToggleListMenu)
	selector:SetPoint("LEFT", label, "RIGHT", BAR_ITEM_GAP, 0)
	selector:SetWidth(LIST_SELECTOR_WIDTH)
	selector:SetHeight(20)

	ns.SetupRestockerTooltip(selector, L["RESTOCKER_PROFILE_LABEL"], L["RESTOCKER_PROFILE_TOOLTIP"])
	bar.selector = selector
end

local function CreateManageButton(bar)
	local button = CreateFrame("Button", nil, bar, "UIPanelButtonTemplate")
	button:SetHeight(BAR_HEIGHT)
	button:SetPoint("RIGHT", bar, "RIGHT", 0, 0)
	button:SetText(L["RESTOCKER_MANAGE"])
	ns.FitRestockButton(button)
	ns.SetRestockControlClick(button, function(self)
		ToggleManageMenu(self)
	end)
	ns.SetupRestockerTooltip(button, L["RESTOCKER_MANAGE"], L["RESTOCKER_MANAGE_TOOLTIP"])
	bar.manageButton = button
end

--[[
    Anchored on both sides with no wrap, the way a row's item name is: the line
    takes the room between the selector and Manage Lists, and a list with more
    characters than fit truncates instead of running under the button.
]]
local function CreateUsersLine(bar)
	local users = bar:CreateFontString(nil, "OVERLAY")
	users:SetFontObject("GameFontHighlightSmall")
	users:SetJustifyH("LEFT")
	users:SetWordWrap(false)
	users:SetPoint("LEFT", bar.selector, "RIGHT", BAR_ITEM_GAP, 0)
	users:SetPoint("RIGHT", bar.manageButton, "LEFT", -BAR_ITEM_GAP, 0)
	bar.users = users
end

-- The rename field and its two buttons, in the selector's place; hidden until a rename begins.
local function CreateRenameControls(bar)
	local box = CreateFrame("EditBox", nil, bar, "InputBoxTemplate")
	box:SetPoint("LEFT", bar.label, "RIGHT", BAR_ITEM_GAP, 0)
	box:SetWidth(LIST_SELECTOR_WIDTH)
	box:SetHeight(20)
	box:SetAutoFocus(false)
	box:SetScript("OnEnterPressed", CommitRename)
	box:SetScript("OnEscapePressed", CancelRename)
	box:SetScript("OnEditFocusLost", EndRename)

	local renameButton = CreateFrame("Button", nil, bar, "UIPanelButtonTemplate")
	renameButton:SetHeight(BAR_HEIGHT)
	renameButton:SetPoint("LEFT", box, "RIGHT", BUTTON_GAP + 4, 0)
	renameButton:SetText(L["RESTOCKER_RENAME_LABEL"])
	ns.FitRestockButton(renameButton)
	ns.SetRestockControlClick(renameButton, CommitRename)
	ns.SetupRestockerTooltip(renameButton, L["RESTOCKER_RENAME_LABEL"], L["RESTOCKER_RENAME_TOOLTIP"])

	local cancelButton = CreateFrame("Button", nil, bar, "UIPanelButtonTemplate")
	cancelButton:SetHeight(BAR_HEIGHT)
	cancelButton:SetPoint("LEFT", renameButton, "RIGHT", BUTTON_GAP, 0)
	cancelButton:SetText(CANCEL)
	ns.FitRestockButton(cancelButton)
	ns.SetRestockControlClick(cancelButton, CancelRename)

	bar.renameBox = box
	bar.renameButton = renameButton
	bar.cancelButton = cancelButton
end

--[[
    Show the active list and its characters, ending any rename in progress.
    Called whenever a list is added, renamed, copied, deleted or switched
    (ns.UpdateRestockListWidgets in Restocker-Saved-Lists.lua).
]]
function ns.RefreshRestockListBar()
	local bar = ns.restockWindow.listBar
	local listName = ns.restockSettings.currentList or ""
	EndRename()
	bar.selector:SetText(listName)
	bar.selector:SetCursorPosition(0)
	bar.users:SetText(UsedByText(listName))
end

--------------------------------------------------------------------------------
-- Assembly
--------------------------------------------------------------------------------

--[[
    The whole bar in one call, so Restocker-Window.lua assembles the window from
    parts. Order matters: the "Used by" line anchors between the selector and
    the Manage Lists button, and the rename field takes the selector's place.

    Every control is a child of the bar, never of the window: a control
    anchored to the window lands at its middle and disappears behind the list.
]]
function ns.CreateRestockListBar(addonFrame, listInset)
	local bar = CreateFrame("Frame", nil, addonFrame)
	bar:SetPoint("TOPLEFT", listInset, "TOPLEFT", BAR_INSET_LEFT, -BAR_GAP)
	bar:SetPoint("TOPRIGHT", listInset, "TOPRIGHT", -BAR_INSET_RIGHT, -BAR_GAP)
	bar:SetHeight(BAR_HEIGHT)

	-- A hairline between the list's own row and the rows that act on its items.
	local rule = bar:CreateTexture(nil, "ARTWORK")
	rule:SetPoint("TOPLEFT", bar, "BOTTOMLEFT", 0, -BAR_RULE_DROP)
	rule:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT", 0, -BAR_RULE_DROP)
	rule:SetHeight(1)
	rule:SetColorTexture(GOLD.r, GOLD.g, GOLD.b, 0.12)

	CreateListSelector(bar)
	CreateManageButton(bar)
	CreateUsersLine(bar)
	CreateRenameControls(bar)
	SetRenameShown(bar, false)

	--[[
	    Painted by hand this once: ns.RefreshRestockListBar reads the bar back off
	    ns.restockWindow, which is not set until the whole window is assembled.
	]]
	local listName = ns.restockSettings.currentList or ""
	bar.selector:SetText(listName)
	bar.selector:SetCursorPosition(0)
	bar.users:SetText(UsedByText(listName))

	addonFrame.listBar = bar
	return bar
end
