local _, ns = ...

--[[
    Utilities -- stateless, cross-cutting helpers used by multiple files: the
    color accessor, cross-client API shims, and small game-state predicates.
    No SavedVariables, and no module state beyond the hidden tooltip Era and
    TBC read tooltip text through.
]]

--------------------------------------------------------------------------------
-- Colors
--------------------------------------------------------------------------------

--[[
    Derived color table and accessor. The raw hex palette lives in
    Data/Data.lua (ns.PALETTE); this file prefixes each entry with the
    |cff escape and exposes ns.GetColor. Append |r at the point of use.
]]
local COLOR_PREFIX = "|cff"

local COLORS = {}
for key, hex in pairs(ns.PALETTE) do
	COLORS[key] = COLOR_PREFIX .. hex
end

ns.COLORS = COLORS

function ns.GetColor(key)
	return COLORS[key] or COLORS.TEXT
end

--[[
    "RRGGBB" to the {r, g, b} 0-1 triple the frame APIs take. Exposed rather than
    kept private to the palette loop below because the Restock window converts
    its own colors (ns.RESTOCKER_WINDOW_COLORS in Data/Data.lua) with it too, so
    every color is kept as the hex it was chosen as, never as hand-divided decimals.
]]
function ns.HexToRGB(hex)
	return {
		r = tonumber(hex:sub(1, 2), 16) / 255,
		g = tonumber(hex:sub(3, 4), 16) / 255,
		b = tonumber(hex:sub(5, 6), 16) / 255,
	}
end

--[[
    The same palette as numbers, for the APIs that take components rather than
    an escape string -- SetTextColor, SetColorTexture, SetVertexColor. Derived
    from ns.PALETTE at load rather than written out again, so a palette edit
    reaches the drawn frames and the coloured text together instead of moving
    one and leaving the other behind.
]]
ns.COLORS_RGB = {}
for key, hex in pairs(ns.PALETTE) do
	ns.COLORS_RGB[key] = ns.HexToRGB(hex)
end

-- A line in the middle of the screen, where the game puts its own "can't do that" messages, in OFF red.
function ns.ShowUIError(text)
	local color = ns.COLORS_RGB.OFF
	UIErrorsFrame:AddMessage(text, color.r, color.g, color.b)
end

--[[
    A class's color as an escape, for a character's name: the hex from
    ns.CLASS_COLORS (Data/Data.lua) behind the same prefix. nil for no class
    and for one the table does not hold, so each caller says what a name of
    unknown class falls back to. Append |r at the point of use.
]]
function ns.GetClassColor(classToken)
	local hex = classToken and ns.CLASS_COLORS[classToken]
	return hex and (COLOR_PREFIX .. hex) or nil
end

--------------------------------------------------------------------------------
-- Money
--------------------------------------------------------------------------------

--[[
    Each coin: its worth in copper, its color, and the client's own letter for
    it, with a fallback for a client without one.
]]
local COINS = {
	{ 10000, "FFD700", "GOLD_AMOUNT_SYMBOL", "g" },
	{ 100, "C7C7CF", "SILVER_AMOUNT_SYMBOL", "s" },
	{ 1, "EDA55F", "COPPER_AMOUNT_SYMBOL", "c" },
}

local function CoinText(coin, count)
	return COLOR_PREFIX .. coin[2] .. count .. (_G[coin[3]] or coin[4]) .. "|r"
end

-- Copper as "1g 12s 40c", each coin in its color, a coin at zero left out. Nothing at all reads "0c".
function ns.FormatMoney(copper)
	copper = math.max(0, math.floor(copper or 0))
	local parts = {}
	for _, coin in ipairs(COINS) do
		local count = math.floor(copper / coin[1])
		copper = copper % coin[1]
		if count > 0 then
			parts[#parts + 1] = CoinText(coin, count)
		end
	end
	if #parts == 0 then
		return CoinText(COINS[#COINS], 0)
	end
	return table.concat(parts, " ")
end

--------------------------------------------------------------------------------
-- One Refresh
--------------------------------------------------------------------------------

--[[
    Every change shows everywhere at once: every panel repaints, the open menu
    redraws and the button's icon follows (Style Guide → MINIMAP MENU → One
    Refresh). A change with side effects (registering events, a chat line) does
    them first, then calls this.
]]
function ns.RefreshSettings()
	local AceConfigRegistry = LibStub("AceConfigRegistry-3.0")
	for _, registryName in pairs(ns.OPTIONS_REGISTRY or {}) do
		AceConfigRegistry:NotifyChange(registryName)
	end
	if ns.RefreshMenu then
		ns.RefreshMenu()
	end
	if ns.UpdateMinimapIcon then
		ns.UpdateMinimapIcon()
	end
end

--------------------------------------------------------------------------------
-- Spell Knowledge
--------------------------------------------------------------------------------

--[[
    On Forever the IsSpellKnown and IsPlayerSpell globals exist only in
    Blizzard's deprecation layer, which the loadDeprecationFallbacks CVar
    switches off. C_SpellBook ships on all three clients, so these read it
    directly: ns.IsSpellKnown is exactly the deprecated IsSpellKnown (in the
    spellbook, overrides excluded) and ns.IsPlayerSpell is IsPlayerSpell.
    Callers wanting "does the player know it" test both.
]]
function ns.IsSpellKnown(spellID)
	return C_SpellBook.IsSpellInSpellBook(spellID, Enum.SpellBookSpellBank.Player, false)
end

function ns.IsPlayerSpell(spellID)
	return C_SpellBook.IsSpellKnown(spellID)
end

--------------------------------------------------------------------------------
-- Game Names
--------------------------------------------------------------------------------

-- The client's names for game records our strings mention, read by ID (Style Guide → GAME NAMES).

function ns.GetWellFedName()
	return C_Spell.GetSpellName(ns.WELL_FED_SPELL_ID) or ""
end

-- The First Aid skill line's name, as the skill list shows it.
function ns.GetFirstAidName()
	return C_TradeSkillUI.GetTradeSkillDisplayName(ns.FIRST_AID_SKILL_LINE_ID) or ""
end

--[[
    A required-reputation standing's label, by its reaction code. No requirement
    is our own word; a standing is the client's, in the player's gender, picked
    the way the reputation pane picks it.
]]
function ns.GetStandingLabel(reaction)
	if not reaction or reaction == 0 then
		return ns.L["RESTOCKER_REPUTATION_ANY"]
	end
	return GetText("FACTION_STANDING_LABEL" .. reaction, UnitSex("player"))
end

--------------------------------------------------------------------------------
-- Client Differences
--------------------------------------------------------------------------------

--[[
    One accessor per API the engines differ on, resolved once here so every
    caller agrees and Diagnostics' API Endpoints show which side a client took.
    Each answers on every client, neutrally where the client lacks the API:

      ns.FetchPurchasedBankTabIDs()  Forever's character bank is the C_Bank
                                     tabs the player bought; nil on Era and
                                     TBC, which have BANK_CONTAINER and bags.
      ns.GetReagentBagID()           Forever's equipped reagent bag; nil on
                                     Era and TBC, which have none.
      ns.GetNumTalentTabs()          The classic talent trees; nil on Forever,
                                     whose talents are Retail's.
      ns.UnitCharacterPoints(unit)   Unspent talent points; nil on Forever.
      ns.IsSecretValue(value)        Forever's secret values; false elsewhere.
      ns.GetPlayerFullName()         This character's name: the first name and
                                     surname on Forever, the one name on Era
                                     and TBC.
]]
if C_Bank and C_Bank.FetchPurchasedBankTabIDs then
	function ns.FetchPurchasedBankTabIDs()
		return C_Bank.FetchPurchasedBankTabIDs(Enum.BankType.Character)
	end
else
	function ns.FetchPurchasedBankTabIDs()
		return nil
	end
end

--[[
    The equipped reagent bag's container ID, or nil on a client without the slot.
    Only Forever defines NUM_REAGENTBAG_SLOTS; on Era and TBC the container after
    the player's bags is a bank bag, so it must never be read as one of theirs.
]]
if (NUM_REAGENTBAG_SLOTS or 0) > 0 then
	local reagentBagID = Enum.BagIndex and Enum.BagIndex.ReagentBag or (NUM_BAG_SLOTS + 1)
	function ns.GetReagentBagID()
		return reagentBagID
	end
else
	function ns.GetReagentBagID()
		return nil
	end
end

-- The bags the player carries, backpack first, then Forever's reagent bag where there is one.
ns.CARRIED_BAG_IDS = {}
for bagID = 0, NUM_BAG_SLOTS do
	ns.CARRIED_BAG_IDS[#ns.CARRIED_BAG_IDS + 1] = bagID
end
if ns.GetReagentBagID() then
	ns.CARRIED_BAG_IDS[#ns.CARRIED_BAG_IDS + 1] = ns.GetReagentBagID()
end

if GetNumTalentTabs then
	ns.GetNumTalentTabs = GetNumTalentTabs
else
	function ns.GetNumTalentTabs()
		return nil
	end
end

if UnitCharacterPoints then
	ns.UnitCharacterPoints = UnitCharacterPoints
else
	function ns.UnitCharacterPoints()
		return nil
	end
end

if issecretvalue then
	ns.IsSecretValue = issecretvalue
else
	function ns.IsSecretValue()
		return false
	end
end

--[[
    A Forever character has a first name and a surname, unique together across
    the region, and the client hands them back as two values. Only a client
    with that system has RegionalUniqueNamesEnabled, and what it writes between
    the two is a constant of its own. On Era and TBC a name's second value is a
    realm, which for the player is nil.

    UnitNameUnmodified rather than UnitName, as AceDB keys its own records:
    this is the name a character is saved under, so it must not follow
    anything that restyles names for display.

    The surname is added only to a first value that does not already end with
    it. An earlier beta build's UnitName gave the whole name first, and saved
    files from it hold keys in that shape.

    Wherever the add-on saves or names a character -- a Restock List's
    characters, the Inventory Report, the character's own profile -- a Forever
    character is this whole name, never its first name alone.
]]
if RegionalUniqueNamesEnabled then
	local separatorConstants = Constants.CharacterNameSeparatorConsts
	local SURNAME_SEPARATOR = separatorConstants and separatorConstants.CHARACTERNAME_SURNAME_SEPARATOR or " "

	function ns.GetPlayerFullName()
		local name, surname = UnitNameUnmodified("player")
		if name and surname and surname ~= "" and RegionalUniqueNamesEnabled() then
			local ending = SURNAME_SEPARATOR .. surname
			if name:sub(-#ending) ~= ending then
				name = name .. ending
			end
		end
		return name
	end
else
	function ns.GetPlayerFullName()
		return (UnitName("player"))
	end
end

--------------------------------------------------------------------------------
-- Item Stats
--------------------------------------------------------------------------------

--[[
    An item's stat table from its link. WoW Forever ships C_Item.GetItemStats;
    Classic Era and TBC Anniversary have only the legacy global GetItemStats,
    which returns the same table. Resolved once at load, modern first; both are
    rows in the Diagnostic Tools API report.
]]
ns.GetItemStats = C_Item.GetItemStats or GetItemStats

--------------------------------------------------------------------------------
-- Tooltip Text
--------------------------------------------------------------------------------

--[[
    An item's or spell's tooltip as plain lines, a right-hand column kept after
    " >> ". kind is "item" or "spell". C_TooltipInfo hands the lines over as
    data where the client ships its GetItemByID and GetSpellByID getters (WoW
    Forever); elsewhere they are read off a hidden tooltip that is never shown
    (Classic Era and TBC Anniversary). Color escapes are stripped so each line
    reads as its words. Resolved once at load. A read can throw on an odd id, so
    callers protect it.
]]
local SCAN_TOOLTIP_NAME = "ConnoisseurScanTooltip"
local TOOLTIP_DATA_GETTERS = C_TooltipInfo
	and C_TooltipInfo.GetItemByID
	and C_TooltipInfo.GetSpellByID
	and { item = C_TooltipInfo.GetItemByID, spell = C_TooltipInfo.GetSpellByID }
local scanTooltip

local function PlainText(text)
	if type(text) ~= "string" then
		return nil
	end
	return (text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", ""))
end

local function JoinTooltipLine(left, right)
	left = PlainText(left) or ""
	right = PlainText(right)
	if right and right ~= "" then
		return left .. " >> " .. right
	end
	return left
end

local function ReadTooltipData(kind, id)
	local lines = {}
	local data = TOOLTIP_DATA_GETTERS[kind](id)
	for _, line in ipairs(data and data.lines or {}) do
		lines[#lines + 1] = JoinTooltipLine(line.leftText, line.rightText)
	end
	return lines
end

local function ReadScanTooltip(kind, id)
	if not scanTooltip then
		scanTooltip = CreateFrame("GameTooltip", SCAN_TOOLTIP_NAME, nil, "GameTooltipTemplate")
	end
	scanTooltip:SetOwner(WorldFrame, "ANCHOR_NONE")
	scanTooltip:ClearLines()
	scanTooltip:SetHyperlink(kind .. ":" .. id)
	local lines = {}
	for index = 1, scanTooltip:NumLines() do
		local left = _G[SCAN_TOOLTIP_NAME .. "TextLeft" .. index]
		local right = _G[SCAN_TOOLTIP_NAME .. "TextRight" .. index]
		lines[#lines + 1] = JoinTooltipLine(left and left:GetText(), right and right:IsShown() and right:GetText())
	end
	scanTooltip:Hide()
	return lines
end

ns.GetTooltipLines = TOOLTIP_DATA_GETTERS and ReadTooltipData or ReadScanTooltip

--------------------------------------------------------------------------------
-- Character Profile Names
--------------------------------------------------------------------------------

--[[
    AceDB keeps each character's profile choice in the saved file's
    profileKeys, under a name it builds for the character, and a new character
    gets a profile of that same name. On Era and TBC it is "Name - Realm". On
    WoW Forever, where a whole name is unique across the region, it is the
    first name and surname with a space between and no realm (AceDB-3.0 from
    minor 39, which is the copy in Includes/Libraries). These three are the
    only places that spell the format out:

      ns.GetCharacterProfileName()
          This character's. nil while the client has not named the character,
          when it answers with its "Unknown" placeholder.
      ns.ProfileNameForCharacter(name, realm)
          Any character's, from its whole name and its realm as the client
          writes them.
      ns.SplitCharacterProfileName(profileKey)
          The name and realm back out of one; no realm on Forever. nil for a
          key that names no character: one written while the client had not
          named the character, or on Forever the first name and rule set an
          AceDB older than minor 39 wrote ("Name - PvE").

    This is not the add-on's own character key (ns.GetCharacterKey,
    "Name-Realm" with the realm's spaces closed up), which everything the
    add-on saves by character is keyed by.
]]
local function HasRegionalNames()
	return RegionalUniqueNamesEnabled ~= nil and RegionalUniqueNamesEnabled()
end

function ns.ProfileNameForCharacter(name, realm)
	if HasRegionalNames() then
		return name
	end
	return name .. " - " .. realm
end

--[[
    Every recorded character's class token, by the name AceDB keys the
    character under (ns.ProfileNameForCharacter). Read off the records the
    Inventory Report keeps (ns.db.global.inventory, refreshed at every login
    by Features/Inventory-Report.lua), so a character's class is known from its
    first login on a build that keeps that record. The Restock List and the
    Ignore List color their character names by it.
]]
function ns.GetClassesByProfileName()
	local classes = {}
	for _, record in pairs(ns.db.global.inventory) do
		if type(record) == "table" and record.name and record.realm then
			classes[ns.ProfileNameForCharacter(record.name, record.realm)] = record.class
		end
	end
	return classes
end

function ns.GetCharacterProfileName()
	local name, surname = (UnitNameUnmodified or UnitName)("player")
	if not name or name == UNKNOWNOBJECT then
		return nil
	end
	if HasRegionalNames() then
		return surname and (name .. " " .. surname) or name
	end
	return name .. " - " .. GetRealmName()
end

function ns.SplitCharacterProfileName(profileKey)
	local name, realm
	if not HasRegionalNames() then
		name, realm = profileKey:match("^(.-) %- (.+)$")
	elseif not profileKey:find(" - ", 1, true) then
		name = profileKey
	end
	if not name or name == UNKNOWNOBJECT then
		return nil
	end
	return name, realm
end

--------------------------------------------------------------------------------
-- Quest, Skill, Pet & Merchant API Shims
--------------------------------------------------------------------------------

--[[
    Forever runs on the Retail client, which has dropped these legacy readers
    for namespaced ones that return a table; Era and TBC have only the legacy
    globals. Each shim gives its call sites one shape on all three clients: the
    legacy return order, except the quest reader (a quest ID, nil for a header
    line) and the pet diet reader (a list). The merchant reader's goes as far as
    the eighth value, whether the slot costs something besides gold.

    Spell names need no shim: every call site reads C_Spell.GetSpellName, which
    all three clients ship, and Forever has no GetSpellInfo.
]]
if C_QuestLog and C_QuestLog.GetInfo then
	ns.GetNumQuestLogEntries = C_QuestLog.GetNumQuestLogEntries

	function ns.GetQuestLogQuestID(questIndex)
		local info = C_QuestLog.GetInfo(questIndex)
		if info and not info.isHeader then
			return info.questID
		end
	end
else
	ns.GetNumQuestLogEntries = GetNumQuestLogEntries

	function ns.GetQuestLogQuestID(questIndex)
		local _, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(questIndex)
		if not isHeader then
			return questID
		end
	end
end

if C_SkillInfo and C_SkillInfo.GetSkillLineInfo then
	ns.GetNumSkillLines = C_SkillInfo.GetNumSkillLines

	function ns.GetSkillLineInfo(skillIndex)
		local info = C_SkillInfo.GetSkillLineInfo(skillIndex)
		if info then
			return info.name, info.isHeader, not info.isCollapsed, info.rank
		end
	end
else
	ns.GetNumSkillLines = GetNumSkillLines
	ns.GetSkillLineInfo = GetSkillLineInfo
end

-- Opening and closing a skill list header by its index; nil where the client has neither call.
ns.ExpandSkillHeader = (C_SkillInfo and C_SkillInfo.ExpandSkillHeader) or ExpandSkillHeader
ns.CollapseSkillHeader = (C_SkillInfo and C_SkillInfo.CollapseSkillHeader) or CollapseSkillHeader

if C_PetInfo and C_PetInfo.GetPetFoodTypes then
	ns.GetPetFoodTypes = C_PetInfo.GetPetFoodTypes
else
	function ns.GetPetFoodTypes()
		return { GetPetFoodTypes() }
	end
end

if C_MerchantFrame and C_MerchantFrame.GetItemInfo then
	function ns.GetMerchantItemInfo(index)
		local info = C_MerchantFrame.GetItemInfo(index)
		if info then
			return info.name,
				info.texture,
				info.price,
				info.stackCount,
				info.numAvailable,
				info.isPurchasable,
				info.isUsable,
				info.hasExtendedCost
		end
	end
else
	ns.GetMerchantItemInfo = GetMerchantItemInfo
end

-- The item a merchant slot sells, read off the slot itself; nil where the client has no such reader.
if GetMerchantItemID then
	ns.GetMerchantItemID = GetMerchantItemID
else
	function ns.GetMerchantItemID()
		return nil
	end
end

--------------------------------------------------------------------------------
-- Game-State Predicates
--------------------------------------------------------------------------------

--[[
    The level cap on this client, which the Leveling and Max Level filters
    compare against: the smaller of the expansion's cap and the player's own,
    the rule Blizzard's GameRulesUtil.GetEffectiveMaxLevelForPlayer applies on
    all three clients, which ship both readers. Show Connoisseur Context prints
    what each answers.
]]
function ns.GetMaxPlayerLevel()
	return math.min(GetMaxLevelForPlayerExpansion(), GetMaxPlayerLevel())
end

--[[
    Where the player is, for every setting that turns on or off by group: the
    first of these that holds, as one of ns.GROUP_CONTEXTS.
      battleground  inside a battleground or an arena, whatever the group
      raid          in a raid group, home or instance
      party         in any other group
      solo          in no group
    A feature asks ns.IsUseWhenActive, never IsInGroup or IsInRaid, to decide
    when it acts, or a battleground's raid would read as a raid.
]]
function ns.GetGroupContext()
	local _, instanceType = IsInInstance()
	if instanceType == "pvp" or instanceType == "arena" then
		return "battleground"
	end
	if IsInRaid() then
		return "raid"
	end
	if IsInGroup() then
		return "party"
	end
	return "solo"
end

--[[
    Whether a setting's { solo, party, raid, battleground } table is ticked for
    `context`, or for where the player is now. A missing table or entry reads
    as ticked, the way every such setting starts.
]]
function ns.IsGroupContextOn(showIn, context)
	if type(showIn) ~= "table" then
		return true
	end
	return showIn[context or ns.GetGroupContext()] ~= false
end

--[[
    The When to Use test behind Buff Food, Scroll Buffs, Pet Food Buffs, and
    Use Conjured Food & Water First, named by its settings' prefix (buffFood,
    scrolls, petBuffFood, conjuredFirst): the profile's <prefix>In
    checkboxes, one per group context (ns.IsGroupContextOn), then its
    <prefix>Level filter. Every group read here must stay inside the group
    signature (ns.GroupSignatureChanged), or a join, leave or battleground
    never rescans. The level filter needs no signature: PLAYER_LEVEL_UP
    already refreshes ns.cachedPlayerLevel and rebuilds every macro, and
    leveling means below the client's own max level (ns.GetMaxPlayerLevel),
    never a hard-coded one. An unknown level counts as any. Keys are built
    once per prefix: this runs on every player aura change and bag scan.
]]
local useWhenKeys = {}

function ns.IsUseWhenActive(settings, prefix)
	local keys = useWhenKeys[prefix]
	if not keys then
		keys = { prefix .. "In", prefix .. "Level" }
		useWhenKeys[prefix] = keys
	end
	if not ns.IsGroupContextOn(settings[keys[1]]) then
		return false
	end
	local level = settings[keys[2]]
	if level == "leveling" or level == "maxlevel" then
		local atMaxLevel = (ns.cachedPlayerLevel or UnitLevel("player")) >= ns.GetMaxPlayerLevel()
		if level == "maxlevel" then
			return atMaxLevel
		end
		return not atMaxLevel
	end
	return true
end

function ns.KnowsAny(spellList)
	if not spellList then
		return false
	end
	for _, data in ipairs(spellList) do
		if ns.IsSpellKnown(data[1]) or ns.IsPlayerSpell(data[1]) then
			return true
		end
	end
	return false
end
