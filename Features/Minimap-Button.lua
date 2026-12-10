local _, ns = ...
local L = ns.L

local LibDataBroker = LibStub("LibDataBroker-1.1")
local LibDBIcon = LibStub("LibDBIcon-1.0")

--------------------------------------------------------------------------------
-- Registration
--------------------------------------------------------------------------------

-- Called once at login, after ns.db exists, so LibDBIcon gets the saved button position.
function ns.RegisterMinimapIcon()
	if ns.dataBrokerObject and not ns.minimapIconRegistered then
		LibDBIcon:Register(ns.LOCALE_NAME, ns.dataBrokerObject, ns.db.global.minimap)
		ns.minimapIconRegistered = true

		-- On the Retail engine LibDBIcon leaves the square icon off-center in its ring.
		-- Fitted by hand, not SetButtonIcon: its ResetButtonIcon calls icon:UpdateCoord(),
		-- which errors when another add-on has replaced the button's icon.
		local button = LibDBIcon:GetMinimapButton(ns.LOCALE_NAME)
		if (ns.FLAVOR == "Camelot" or ns.FLAVOR == "Mainline") and button and button.icon then
			button.icon:SetSize(20, 20)
			button.icon:ClearAllPoints()
			button.icon:SetPoint("CENTER", 1, -0.35)
			local mask = button:CreateMaskTexture()
			mask:SetTexture(130924, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE") -- Interface\CharacterFrame\TempPortraitAlphaMask
			mask:SetAllPoints(button.icon)
			button.icon:AddMaskTexture(mask)
		end
	end
end

--------------------------------------------------------------------------------
-- Minimap Icon Update
--------------------------------------------------------------------------------

function ns.UpdateMinimapIcon()
	if not ns.dataBrokerObject then
		return
	end

	local iconID = ns.bestFoodID or ns.MACRO_DEFAULT_ITEM_IDS["Food"]
	local newIcon = C_Item.GetItemIconByID(iconID) or "Interface\\Icons\\INV_Misc_Food_02"
	-- LibDBIcon and every LDB display redraw from the object's own icon field.
	ns.dataBrokerObject.icon = newIcon
end

--------------------------------------------------------------------------------
-- Visibility Toggle
--------------------------------------------------------------------------------

--[[
    Show or hide the mini-map button. Like the other feature toggles, no argument
    flips the current state and a boolean sets it directly (options-panel path).
    State lives in ns.db.global.minimap.hide — the same field LibDBIcon reads at
    registration — so the choice persists across reloads with no extra wiring.
]]
function ns.ToggleMinimapButton(value)
	local show
	if value == nil then
		show = ns.db.global.minimap.hide
	else
		show = value
	end
	ns.db.global.minimap.hide = not show
	LibDBIcon:Refresh(ns.LOCALE_NAME, ns.db.global.minimap)
end

--------------------------------------------------------------------------------
-- LDB Data Object
--------------------------------------------------------------------------------

--[[
    OnEnter rather than OnTooltipShow: every LDB display calls it on hover, and
    the menu opens on a rest (Features/Minimap-Menu.lua). Left-Click toggles the
    menu and Right-Click opens the options, through the menu's click table
    (Style Guide → MINIMAP MENU → Button Clicks). The menu closes itself once
    the cursor leaves, so OnLeave does nothing.
]]
ns.dataBrokerObject = LibDataBroker:NewDataObject(ns.LOCALE_NAME, {
	type = "launcher",
	label = L["ADDON_TITLE"],
	icon = "Interface\\Icons\\INV_Misc_Food_02",
	OnClick = function(frame, button)
		ns.minimapMenu:HandleClick(frame, button)
	end,
	OnEnter = function(self)
		ns.minimapMenu:Show(self, "hover")
	end,
	OnLeave = function() end,
})
