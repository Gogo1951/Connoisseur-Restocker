local _, ns = ...
local L = ns.L
local GetColor = ns.GetColor

local Header = ns.OptionsHeader
local Desc = ns.OptionsDesc
local Spacer = ns.OptionsSpacer

--------------------------------------------------------------------------------
-- Sound Preview
--------------------------------------------------------------------------------

--[[
    Speaker control beside the Play Sound toggle, matching Thanks for the Buff's
    DefineSoundPreview exactly -- same texture, same size, same width. An
    execute carrying an image renders as an AceGUI Icon rather than a captioned
    button, so it reads as a play control instead of a second setting. name
    stays empty so the Icon draws no caption; the label rides in desc, which
    AceConfigDialog shows on hover. The texture is the client's own voice-chat
    speaker, so it matches the UI in every locale without shipping art.

    It is deliberately not hidden when the toggle is off -- hearing the alert
    before turning it on is the point.

    Its Play Sound toggle must NOT be full-width, or the speaker is pushed onto
    a line of its own.
]]
local SOUND_ICON = "Interface\\Common\\VoiceChat-Speaker"
local SOUND_ICON_SIZE = 18
local SOUND_ICON_WIDTH = 0.15

--------------------------------------------------------------------------------
-- Restocker Panel
--------------------------------------------------------------------------------

--[[
    The Restocker's settings live on ns.db.global.restocker, bound to
    ns.restockSettings at PLAYER_LOGIN. They are account-wide rather than
    per-character, which is why these controls read through this accessor
    instead of ns.db.profile -- each character still defaults to its own
    restock list, but the toggles below are one choice for the account.
]]
local function GetRestockerSettings()
	return ns.restockSettings
end

local function RestockerOff()
	return not (ns.db and ns.db.global.restockerEnabled)
end

--[[
    Hides every arg but those named in keep while isHidden says so, composed
    with each arg's own hidden, so the Restocker switched off leaves only its
    description and switch, beside the page's other features.
]]
local function HideAllExcept(args, isHidden, keep)
	local kept = {}
	for _, key in ipairs(keep) do
		kept[key] = true
	end
	for key, arg in pairs(args) do
		if not kept[key] then
			local own = arg.hidden
			arg.hidden = function(info)
				if isHidden() then
					return true
				end
				if type(own) == "function" then
					return own(info)
				end
				return own
			end
		end
	end
end

-- The sound row only means anything while the in-town reminder itself is on.
local function RemindHidden()
	local settings = GetRestockerSettings()
	return not (settings and settings.restockReminderChat)
end

-- Repaint the panel so a toggle's dependent rows appear without a reopen.
local function Refresh()
	LibStub("AceConfigRegistry-3.0"):NotifyChange(ns.OPTIONS_REGISTRY.Restocker)
end

local function PlayAlert()
	if ns.RESTOCK_ALERT_SOUND then
		PlaySoundFile(ns.RESTOCK_ALERT_SOUND, "Master")
	end
end

--[[
    Each reminder is a toggle with the dropdown choosing how much it says on
    the same line, sized like every other toggle-and-dropdown row (the Options
    Layout Grid in Data/Data.lua) so the three rows end together.
]]
local function ReminderModes()
	return {
		[ns.REMINDER_SIMPLE] = L["OPTIONS_RESTOCKER_MODE_SIMPLE"],
		[ns.REMINDER_VERBOSE] = L["OPTIONS_RESTOCKER_MODE_VERBOSE"],
	}
end

local REMINDER_MODE_ORDER = { ns.REMINDER_SIMPLE, ns.REMINDER_VERBOSE }

-- Hides a reminder's Example and the break above it while that reminder is off.
local function ReminderOff(enabledKey)
	return function()
		local settings = GetRestockerSettings()
		return not (settings and settings[enabledKey])
	end
end

--[[
    A reminder's Example: its headline, the line every reminder opens with,
    counting one item out and one low.
]]
local function ReminderExample(order, enabledKey, headlineFunction)
	return ns.OptionsExample(order, function()
		return { headlineFunction(1, 1) }
	end, ReminderOff(enabledKey))
end

local function TownHeadline(outCount, lowCount)
	return ns.RestockTownHeadline(outCount, lowCount)
end

local function ClosingHeadline(outCount, lowCount)
	return ns.RestockClosingHeadline(outCount, lowCount)
end

-- The Low Means Under row means nothing while every reminder is off.
local function AllRemindersOff()
	local settings = GetRestockerSettings()
	return not (settings and (settings.restockReminderChat or settings.merchantReminder or settings.bankReminder))
end

local function LowThresholds()
	local values = {}
	for _, percent in ipairs(ns.RESTOCK_LOW_THRESHOLDS) do
		values[percent] = percent .. "%"
	end
	return values
end

-- The Gold Reserve amounts as the game writes money: the number and the gold coin.

local function GoldReserveAmounts()
	local values = {}
	for _, amount in ipairs(ns.GOLD_RESERVE_AMOUNTS) do
		values[amount] = amount .. ns.GOLD_ICON
	end
	return values
end

-- A reminder's on/off toggle, and the Gold Reserve's.
local function ReminderToggle(labelKey, descKey, settingKey, order, onSet)
	return {
		type = "toggle",
		name = L[labelKey],
		desc = L[descKey],
		order = order,
		width = ns.OPTIONS_LABEL_WIDTH,
		get = function()
			local settings = GetRestockerSettings()
			return settings and settings[settingKey]
		end,
		set = function(_, value)
			local settings = GetRestockerSettings()
			if settings then
				settings[settingKey] = value
			end
			if onSet then
				onSet()
			end
		end,
	}
end

--[[
    The Simple/Verbose dropdown beside a reminder toggle. Hidden with the
    reminder off -- how loudly a silent reminder speaks is not a question.
]]
local function ReminderModeSelect(settingKey, enabledKey, order)
	return {
		type = "select",
		name = "",
		desc = L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"],
		order = order,
		width = ns.OPTIONS_CONTROL_WIDTH,
		hidden = function()
			local settings = GetRestockerSettings()
			return not (settings and settings[enabledKey])
		end,
		values = ReminderModes,
		sorting = REMINDER_MODE_ORDER,
		get = function()
			local settings = GetRestockerSettings()
			return (settings and settings[settingKey]) or ns.REMINDER_VERBOSE
		end,
		set = function(_, value)
			local settings = GetRestockerSettings()
			if settings then
				settings[settingKey] = value
			end
		end,
	}
end

--------------------------------------------------------------------------------
-- Recorded Characters
--------------------------------------------------------------------------------

local function ReportOff()
	return not (ns.db and ns.db.global.inventoryReport)
end

-- The item lists' own remove icon (Options-Utilities.lua), as an AceGUI Icon with its label in the hover text.
local FORGET_ICON = "Interface/Buttons/UI-GroupLoot-Pass-Up"
local FORGET_ICON_SIZE = 16

--[[
    Recorded Characters: one row per other character on this realm the
    Inventory Report holds, A to Z, the name in its class color (no realm:
    every row is on this one), with a remove icon that asks before it forgets
    them (ns.ForgetRecordedCharacter). Only this realm's, the same characters
    the tooltip reads: the saved table is account-wide, so it also holds
    characters from the client's other realms, none of whom the tooltip can
    show here. Added to args only while there is one, so the section isn't
    there at all otherwise, and hidden while the report is off; the panel is
    built afresh each time it draws. Returns the keys it added, which stay
    when the Restocker is off, as the Inventory Report section does.
]]
local function AddRecordedCharacters(args, order)
	local added = {}
	local ownKey = ns.GetCharacterKey()
	local realm = GetRealmName()
	local inventory = ns.db.global.inventory
	local keys = {}
	for key, record in pairs(inventory) do
		if key ~= ownKey and type(record) == "table" and record.name and record.realm == realm then
			keys[#keys + 1] = key
		end
	end
	if #keys == 0 then
		return added
	end
	-- A to Z whatever the case, as the tooltip lists them; the key only settles two characters that share a name.
	table.sort(keys, function(a, b)
		local nameA, nameB = inventory[a].name:lower(), inventory[b].name:lower()
		if nameA ~= nameB then
			return nameA < nameB
		end
		return a < b
	end)

	local function Add(argKey, arg)
		args[argKey] = arg
		added[#added + 1] = argKey
	end

	Add("spaceRecorded0", Spacer(order, ReportOff))
	Add("headerRecorded", Header(L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"], order + 0.1, ReportOff))
	Add("spaceRecorded1", Spacer(order + 0.2, ReportOff))
	for index, key in ipairs(keys) do
		local record = inventory[key]
		local name = (ns.GetClassColor(record.class) or GetColor("TEXT")) .. record.name .. "|r"
		-- An inline group with no name gives the row a line of its own (Options-Utilities.lua's item rows).
		Add("recorded_" .. index, {
			type = "group",
			name = "",
			inline = true,
			order = order + 0.3 + index / 1000,
			hidden = ReportOff,
			args = {
				name = {
					type = "description",
					name = name,
					fontSize = "medium",
					width = ns.OPTIONS_ROW_WIDTH - ns.OPTIONS_REMOVE_ICON_WIDTH,
					order = 1,
				},
				forget = {
					type = "execute",
					name = "",
					desc = L["INVENTORY_REPORT_FORGET_CHARACTER"],
					image = FORGET_ICON,
					imageWidth = FORGET_ICON_SIZE,
					imageHeight = FORGET_ICON_SIZE,
					width = ns.OPTIONS_REMOVE_ICON_WIDTH,
					order = 2,
					confirm = true,
					confirmText = L["INVENTORY_REPORT_FORGET_CHARACTER_CONFIRM"]:format(name),
					func = function()
						ns.ForgetRecordedCharacter(key)
						ns.RefreshSettings()
					end,
				},
			},
		})
	end
	return added
end

--------------------------------------------------------------------------------
-- Restocker Panel Builder
--------------------------------------------------------------------------------

--[[
    Page order: the Restocker's master switch, then the staples pop-up's toggle
    and the Gold Reserve straight under the description, then the Reminders section, then the window's auto-open
    behavior and its position reset, then the Inventory Report's switch and its Recorded Characters, then Praise.
    With the Restocker off, only its description and switch show above the Inventory Report.

    The three reminders are peers under their header, each a toggle with the
    dropdown choosing how much it reports on the same line; the in-town
    reminder adds a sub-row for its sound.
]]
function ns.BuildRestockerOptions()
	local options = {
		type = "group",
		name = L["TAB_RESTOCKER"],
		args = {
			descRestocker = Desc(
				GetColor("BODY")
					.. string.format(
						L["OPTIONS_RESTOCKER_DESCRIPTION"],
						GetColor("INFO") .. L["RESTOCKER_COMMAND"] .. "|r" .. GetColor("BODY")
					)
					.. "|r",
				1
			),
			spaceEnabled = Spacer(1.1),
			toggleRestockerEnabled = ns.OptionsFeatureSwitch("Restocker", 1.2),

			--[[
			    The staples pop-up. Reads the same per-character flag the
			    pop-up's own dismiss box writes, inverted: this row says
			    "enable", that box says "don't show again", and one shipping on
			    against one shipping off is what makes each read naturally where
			    it sits.

			    Not a Restocker settings key like its neighbours -- the flag is
			    keyed per character under ns.db.global.restocker, so it goes
			    through its own accessors rather than the shared settings one.
			]]
			spaceStarter0 = Spacer(2),
			toggleStarterList = {
				type = "toggle",
				name = L["OPTIONS_RESTOCKER_STARTER_LIST"],
				desc = L["OPTIONS_RESTOCKER_STARTER_LIST_DESCRIPTION"],
				order = 3,
				width = "full",
				get = function()
					return not ns.IsStarterPopupDismissed()
				end,
				set = function(_, value)
					ns.SetStarterPopupDismissed(not value)
				end,
			},

			--[[
			    The Gold Reserve: the floor the merchant restock never spends
			    below. Built like a reminder row, the toggle with its dropdown on
			    the same line, and like theirs the dropdown hides while the
			    toggle is off.
			]]
			spaceGold0 = Spacer(4),
			toggleGoldReserve = ReminderToggle(
				"OPTIONS_RESTOCKER_GOLD_RESERVE",
				"OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION",
				"goldReserve",
				5,
				Refresh
			),
			amountGoldReserve = {
				type = "select",
				name = "",
				desc = L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"],
				order = 6,
				width = ns.OPTIONS_CONTROL_WIDTH,
				hidden = function()
					local settings = GetRestockerSettings()
					return not (settings and settings.goldReserve)
				end,
				values = GoldReserveAmounts,
				sorting = ns.GOLD_RESERVE_AMOUNTS,
				get = function()
					local settings = GetRestockerSettings()
					return (settings and settings.goldReserveAmount) or ns.GOLD_RESERVE_AMOUNTS[1]
				end,
				set = function(_, value)
					local settings = GetRestockerSettings()
					if settings then
						settings.goldReserveAmount = value
					end
				end,
			},

			-- Reminders
			spaceReminders0 = Spacer(7),
			headerReminders = Header(L["OPTIONS_RESTOCKER_REMINDERS_HEADER"], 8),
			spaceReminders1 = Spacer(9),

			--[[
			    What counts as low, for all three reminders at once: one answer,
			    so the three can never disagree about the same bags. Above the
			    reminders it governs, and hidden with all three off.
			]]
			labelLowThreshold = {
				type = "description",
				name = GetColor("BODY") .. L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] .. "|r",
				fontSize = "medium",
				width = ns.OPTIONS_LABEL_WIDTH,
				order = 9.3,
				hidden = AllRemindersOff,
			},
			lowThreshold = {
				type = "select",
				name = "",
				desc = L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"],
				order = 9.4,
				width = ns.OPTIONS_CONTROL_WIDTH,
				hidden = AllRemindersOff,
				values = LowThresholds,
				sorting = ns.RESTOCK_LOW_THRESHOLDS,
				get = function()
					local settings = GetRestockerSettings()
					return settings and settings.restockLowThreshold
				end,
				set = function(_, value)
					local settings = GetRestockerSettings()
					if settings then
						settings.restockLowThreshold = value
					end
				end,
			},
			spaceLowThreshold = Spacer(9.5, AllRemindersOff),

			--[[
			    In-Town Reminders. Both the chat line and the sound fire on the
			    same signal -- the game's resting status, which turns on in inns
			    and cities -- and only when something on the Restock List is low
			    or out (Low Means Under). All three reminders ship on; this one
			    defaults to Verbose and the other two to Simple
			    (Data/Default-Settings.lua).
			]]
			toggleRestockerRemind = ReminderToggle(
				"OPTIONS_RESTOCKER_REMIND",
				"OPTIONS_RESTOCKER_REMIND_DESCRIPTION",
				"restockReminderChat",
				10,
				-- Reveal or hide its dropdown and sound row without a reopen.
				Refresh
			),
			modeRestockerRemind = ReminderModeSelect("restockReminderMode", "restockReminderChat", 11),

			--[[
			    The speaker shares this row, so the toggle takes a plain unit
			    width -- full-width would push the speaker onto a line of its
			    own.

			    Only the in-town reminder gets a sound: it arrives while you are
			    running around, where a chat line is easy to miss. The merchant
			    and bank reminders fire on a window you just closed, so you are
			    already looking at the screen.
			]]
			soundRow = ns.OptionsSubRow(12, RemindHidden, {
				{
					type = "toggle",
					name = ns.OptionsSubLabel(L["OPTIONS_RESTOCKER_REMIND_SOUND"]),
					desc = L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"],
					get = function()
						local settings = GetRestockerSettings()
						return settings and settings.restockReminderSound
					end,
					set = function(_, value)
						local settings = GetRestockerSettings()
						if settings then
							settings.restockReminderSound = value
						end
					end,
				},
				{
					type = "execute",
					name = "",
					desc = L["OPTIONS_RESTOCKER_SOUND_PREVIEW"],
					image = SOUND_ICON,
					imageWidth = SOUND_ICON_SIZE,
					imageHeight = SOUND_ICON_SIZE,
					width = SOUND_ICON_WIDTH,
					func = PlayAlert,
				},
			}),
			exampleRestockerRemindSpace = Spacer(12.4, ReminderOff("restockReminderChat")),
			exampleRestockerRemind = ReminderExample(12.5, "restockReminderChat", TownHeadline),

			--[[
			    Closing-window reminders. Peers of the in-town one, not children
			    of it -- each answers a different moment, and turning off the
			    nudge you get walking into town should not silence the report
			    you get walking away from a vendor. Both stay quiet unless
			    something is low or out.
			]]
			spaceMerchant0 = Spacer(13),
			toggleRestockerMerchantRemind = ReminderToggle(
				"OPTIONS_RESTOCKER_MERCHANT_REMIND",
				"OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION",
				"merchantReminder",
				14,
				Refresh
			),
			modeRestockerMerchantRemind = ReminderModeSelect("merchantReminderMode", "merchantReminder", 15),
			exampleRestockerMerchantRemindSpace = Spacer(15.4, ReminderOff("merchantReminder")),
			exampleRestockerMerchantRemind = ReminderExample(15.5, "merchantReminder", ClosingHeadline),

			spaceBank0 = Spacer(16),
			toggleRestockerBankRemind = ReminderToggle(
				"OPTIONS_RESTOCKER_BANK_REMIND",
				"OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION",
				"bankReminder",
				17,
				Refresh
			),
			modeRestockerBankRemind = ReminderModeSelect("bankReminderMode", "bankReminder", 18),
			exampleRestockerBankRemindSpace = Spacer(18.4, ReminderOff("bankReminder")),
			exampleRestockerBankRemind = ReminderExample(18.5, "bankReminder", ClosingHeadline),

			-- Restocker Window
			spaceWindow0 = Spacer(20),
			headerWindow = Header(L["OPTIONS_RESTOCKER_WINDOW_HEADER"], 21),
			spaceWindow1 = Spacer(22),
			descWindow = Desc(GetColor("BODY") .. L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] .. "|r", 23),
			spaceWindow2 = Spacer(24),
			toggleRestockerBank = {
				type = "toggle",
				name = L["OPTIONS_RESTOCKER_OPEN_BANK"],
				desc = L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"],
				order = 25,
				width = "full",
				get = function()
					local settings = GetRestockerSettings()
					return settings and settings.autoOpenAtBank
				end,
				set = function(_, value)
					local settings = GetRestockerSettings()
					if settings then
						settings.autoOpenAtBank = value
					end
				end,
			},
			spaceWindow3 = Spacer(26),
			toggleRestockerMerchant = {
				type = "toggle",
				name = L["OPTIONS_RESTOCKER_OPEN_MERCHANT"],
				desc = L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"],
				order = 27,
				width = "full",
				get = function()
					local settings = GetRestockerSettings()
					return settings and settings.autoOpenAtMerchant
				end,
				set = function(_, value)
					local settings = GetRestockerSettings()
					if settings then
						settings.autoOpenAtMerchant = value
					end
				end,
			},

			--[[
			    Restock List Position: forgets where the window was dragged and
			    moves it back if open. Grayed while it has never been dragged.
			]]
			spaceWindow4 = Spacer(28),
			labelResetPosition = ns.OptionsRowLabel(
				GetColor("BODY") .. L["RESTOCKER_RESET_LIST_POSITION"] .. "|r",
				28.1
			),
			resetPosition = {
				type = "execute",
				name = L["OPTIONS_RESET"],
				desc = L["OPTIONS_RESET_POSITION_DESCRIPTION"],
				order = 28.2,
				width = ns.OPTIONS_CONTROL_WIDTH,
				disabled = function()
					return not ns.HasSavedRestockWindowPosition()
				end,
				func = function()
					ns.ResetRestockWindowPosition()
					ns.RefreshSettings()
				end,
			},

			--[[
			    Inventory Report: the counts Features/Inventory-Report.lua adds to
			    item tooltips. It sits on this panel, as well as in the General panel's
			    Features section, because the block carries
			    the Restocker's name and its Bags line is the Restock List's own
			    have/keep count. The header is the block's title, so the panel
			    and the tooltip cannot name it two ways.

			    Read at every tooltip, so switching it takes effect on the next
			    one without a reload. Not a Restocker settings key: it sits on
			    ns.db.global itself (Data/Default-Settings.lua), so it goes
			    through the database rather than the settings accessor.
			]]
			spaceInventory0 = Spacer(30),
			headerInventory = Header(L["INVENTORY_REPORT_TITLE"], 31),
			spaceInventory1 = Spacer(32),
			descInventory = Desc(GetColor("BODY") .. L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] .. "|r", 33),
			spaceInventory2 = Spacer(34),
			toggleInventoryReport = ns.OptionsFeatureSwitch("InventoryReport", 35),

			--[[
			    Praise. Restocker is not original work -- the feature is adopted
			    code, and the people who wrote it and kept it alive are named
			    here rather than only in the README, because the players using
			    it are the ones who should see it. This credit names all
			    three authors; README.md's History section lists only the two
			    whose projects are still reachable, since ChiliFajita's Auto
			    Restocker is gone from both CurseForge and GitHub. The two lists
			    are deliberately different and must not be synchronised.

			    Names are proper nouns and stay as written in every locale
			    (localization allowlist), like the service names on General.
			]]
			spacePraise0 = Spacer(900),
			headerPraise = Header(L["OPTIONS_RESTOCKER_PRAISE_HEADER"], 901),
			spacePraise1 = Spacer(902),
			descPraise = Desc(GetColor("BODY") .. L["OPTIONS_RESTOCKER_PRAISE"] .. "|r", 903),
		},
	}
	local keep = {
		"descRestocker",
		"spaceEnabled",
		"toggleRestockerEnabled",
		"spaceInventory0",
		"headerInventory",
		"spaceInventory1",
		"descInventory",
		"spaceInventory2",
		"toggleInventoryReport",
		"spacePraise0",
		"headerPraise",
		"spacePraise1",
		"descPraise",
	}
	for _, key in ipairs(AddRecordedCharacters(options.args, 36)) do
		keep[#keep + 1] = key
	end
	HideAllExcept(options.args, RestockerOff, keep)
	return options
end
