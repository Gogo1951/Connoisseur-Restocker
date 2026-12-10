local L = LibStub("AceLocale-3.0"):NewLocale("Connoisseur", "ruRU")
if not L then
	return
end

--------------------------------------------------------------------------------
-- Brand
--------------------------------------------------------------------------------

--[[
    The add-on has two names. ADDON_TITLE, the full name, is for window
    titles and anywhere the add-on is talked about; ADDON_SHORT_NAME is for
    tooltips and the chat prints ("C & R // ..."). Both are proper nouns and
    stay as written in every locale, as does the full name inside any
    sentence below.
]]
L["ADDON_TITLE"] = "Connoisseur & Restocker"
L["ADDON_SHORT_NAME"] = "C & R"

--------------------------------------------------------------------------------
-- Macro Names
--------------------------------------------------------------------------------

--[[
    Macro names cannot exceed 16 total characters. Macros are found by name, so
    a shipped name never changes: a new translation creates a second macro and
    leaves every player's existing one stale on their action bar.
]]

L["MACRO_BANDAGE"] = "- Бинты"
L["MACRO_EXPLOSIVES"] = "- Взрывчатка"
L["MACRO_FEED_PET"] = "- Корм. питомца"
L["MACRO_FOOD"] = "- Еда"
L["MACRO_HEALTH_POTION"] = "- Леч. зелье"
L["MACRO_HEALTHSTONE"] = "- Кам. здоровья"
L["MACRO_MANA_GEM"] = "- Мана-камень"
L["MACRO_MANA_POTION"] = "- Зелье маны"
L["MACRO_POISONS"] = "- Яды"
L["MACRO_SOULSTONE"] = "- Кам. души"
L["MACRO_WATER"] = "- Вода"

--------------------------------------------------------------------------------
-- Common
--------------------------------------------------------------------------------

-- Joins the items of a list: a Readiness Report clause, the Restocker's "Couldn't move" list, or the characters on a Restock List.
L["LIST_SEPARATOR"] = ", "
-- The decimal mark in a number the code prints, such as the Readiness Report's 2.5-minute choice.
L["DECIMAL_SEPARATOR"] = ","

--------------------------------------------------------------------------------
-- Pet Diets
--------------------------------------------------------------------------------

--[[
    Diet names as returned by the pet diet reader, which is localized. These
    values MUST match the client's strings exactly (verify in-game with a pet
    out: /dump GetPetFoodTypes() on Era and TBC,
    /dump C_PetInfo.GetPetFoodTypes() on Forever). Used to build
    ns.PET_DIET_MAP in Data/Data.lua.

    They are ALSO the food checkbox labels in the staples pop-up, so they
    read as ordinary labels while carrying that hard constraint. Translate them
    as the client's own diet words, never as the nicer label they look like --
    a locale that "improves" one here stops matching that client's strings and
    silently breaks pet-food selection for everyone playing in it.
]]

L["DIET_BREAD"] = "Хлеб"
L["DIET_CHEESE"] = "Сыр"
L["DIET_FISH"] = "Рыба"
L["DIET_FRUIT"] = "Фрукты"
L["DIET_FUNGUS"] = "Грибы"
L["DIET_MEAT"] = "Мясо"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"Похоже, вы нашли ошибку! Предмет %s (%s) нельзя использовать в локации %s > %s (%s). Пожалуйста, сообщите об этом, чтобы мы могли её исправить. Спасибо! %s"
L["MESSAGE_NO_ITEM"] = "В ваших сумках нет подходящих предметов типа %s."
L["MESSAGE_MACRO_SLOTS_FULL"] =
	"Не удалось создать некоторые макросы Connoisseur & Restocker, так как все ячейки для макросов заняты. Освободите ячейку, удалив макросы, которыми вы больше не пользуетесь, или отключите ненужные макросы Connoisseur & Restocker в меню Параметры > Модификации > Connoisseur & Restocker > Макросы."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. %s is "/m", the game's own macro command, colored
    at the call site. "General" is the macro window's tab for account-wide
    macros; use the client's own name for that tab. The macro names are this
    locale's own MACRO_FOOD and MACRO_WATER values, written exactly as this
    locale ships them.
]]
L["MESSAGE_MACROS_READY"] =
	'Ваши макросы готовы. Введите %s, откройте вкладку "Общие макросы" и перетащите "- Еда", "- Вода" и остальные на панели команд.'
-- The mini-map menu's Ignore row and its click-to-remove rows. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s теперь в списке игнорирования этого персонажа."
L["MESSAGE_IGNORE_REMOVED"] =
	"%s больше не в списке игнорирования этого персонажа."
-- %d is how many items Clear Ignore List took off the list: exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] =
	"Из списка игнорирования этого персонажа убран 1 предмет."
L["MESSAGE_IGNORE_CLEARED_MANY"] =
	"Из списка игнорирования этого персонажа убраны предметы (%d)."

L["CHAT_LOADED"] =
	"Версия %s. Настройки (включая возможность отключить это сообщение) находятся в меню Параметры > Модификации > Connoisseur & Restocker. Нравится этот аддон? Расскажите другу, добавьте его в избранное на CurseForge или нажмите Star на его странице GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"Поддержка прекращена: этот аддон теперь входит в состав Good to Go, и это его последняя версия. Установите Good to Go, чтобы и дальше получать обновления, после чего Connoisseur & Restocker можно удалить."

L["CHAT_OPTIONS_IN_COMBAT"] =
	"В целях безопасности интерфейс настроек нельзя открыть в бою."
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'Макрос "%s" занимает %d байт, больше %d, которые вмещает макрос, поэтому его последняя строка обрезана.'

--------------------------------------------------------------------------------
-- Handover (Handover-Kit's link popup)
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} теперь входит в состав {new}. Все ваши настройки перенесены, а {old} отключён."
L["HANDOVER_DISABLED_AGAIN"] =
	"{old} теперь входит в состав {new}, поэтому он снова отключён."
L["HANDOVER_RELOAD"] = "Перезагрузить интерфейс сейчас, чтобы завершить?"
L["HANDOVER_RELOAD_NOW"] = "Перезагрузить сейчас"
L["HANDOVER_LATER"] = "Позже"
L["HANDOVER_INSTALL"] =
	"{old} теперь входит в состав {new}. Установите {new}, чтобы и дальше получать обновления."
L["HANDOVER_COPY_HINT"] = "Нажмите {keys}, чтобы скопировать ссылку."
L["HANDOVER_OKAY"] = "ОК"

--------------------------------------------------------------------------------
-- Readiness Report
--------------------------------------------------------------------------------

--[[
    Printed when a ready check starts, as a header plus up to three lines. Each
    line is a set of "Label : a, b, c" clauses joined by ". ", and every part of
    it is dropped when it has nothing to say -- a clean character prints nothing
    at all, so there is no all-clear string here and must not be one.

    The joins are keys of their own so a locale can use its own punctuation:
    READINESS_CLAUSE_FORMAT puts a clause's label before its items, the items
    are joined with LIST_SEPARATOR, and the clauses with
    READINESS_CLAUSE_SEPARATOR.
]]

L["READINESS_TITLE"] = "Отчёт о готовности"
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "Не хватает баффов:"
L["READINESS_EXPIRING"] = "Скоро истекает:"
L["READINESS_MISSING_ITEMS"] = "Не хватает предметов:"
L["READINESS_DAMAGED_GEAR"] = "Повреждённое снаряжение:"
L["READINESS_CHARACTER"] = "Персонаж:"
L["READINESS_QUESTIONABLE_GEAR"] = "Надето небоевое снаряжение:"

--[[
    What the report calls each thing. The Readiness Report panel labels its
    switches with these same keys, so a switch names exactly the line it
    controls; a switch that needs other words than its line (Main Hand, Off
    Hand, PvP Flag On) keeps an OPTIONS_READINESS_* label of its own.
    Well Fed, Main Hand and Off Hand are the client's own names (the buff,
    MAINHANDSLOT and SECONDARYHANDSLOT), so they have no keys here, and
    READINESS_PET_FORMAT puts Well Fed in the pet's line (%s is that name).

    Deliberately its own set rather than the shared LABEL_* keys the macro
    messages use: those name an item you are being offered ("Health Potion"),
    these name a gap in your preparation ("Healing Potion"), and the two want
    to be reworded independently.
]]
L["READINESS_FLASK"] = "Настой или 2 эликсира"
L["READINESS_PET_FORMAT"] = "%s (питомец)"
L["READINESS_SCROLLS"] = "Свитки"
L["READINESS_SOULSTONE"] = "Камень души не активен"
L["READINESS_HEALTHSTONE"] = "Камень здоровья"
L["READINESS_MANA_GEM"] = "Мана-камень"
L["READINESS_HEALING_POTION"] = "Лечебное зелье"
L["READINESS_MANA_POTION"] = "Зелье маны"
L["READINESS_BANDAGES"] = "Бинты"
L["READINESS_PVP_ON"] = "PvP включён"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d мин"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s меньше 1 мин"
-- { dominant talent tree, slash-joined point spread }
L["READINESS_SPECIALIZATION_FORMAT"] = "%s (%s)"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 нераспределённое очко талантов"
L["READINESS_UNSPENT_TALENTS_MANY"] = "Нераспределённых очков талантов: %d"

--------------------------------------------------------------------------------
-- ConnoisseurTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run ConnoisseurTip("key") or ConnoisseurTipIf, and TIP_EMPTY_* via ConnoisseurNoItem. See Features/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] =
	"В данный момент у вас нет подходящей еды для питомца."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] =
	"В данный момент вы не знаете способности %s, %s, %s или %s."
L["TIP_PET_NO_MEND"] =
	"В данный момент вы не знаете способность Лечение питомца."
L["TIP_NO_HAND_POISON"] = "Выбранный яд для этого оружия закончился."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "В данный момент вы не знаете способность %s."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] =
	"В сумках нет предметов типа %s. ПКМ по %s, чтобы сотворить ещё."
L["TIP_EMPTY_CREATE"] =
	"В сумках нет предметов типа %s. ПКМ по %s, чтобы создать новый."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

--[[
    The two Food macro features. Both names fill OPTIONS_MODE_DESCRIPTION's %s.
    In every *_FORMAT key that names the buff, here and below, %s is the
    client's name for "Well Fed".
]]
L["FEATURE_BUFF_FOOD"] = "Еда с эффектом"
L["FEATURE_SCROLL_BUFFS"] = "Баффы от свитков"

--[[
    The mini-map menu's Buff Food & Scrolls block: its title and the line
    under it. Buff Food and Scroll Buffs share one block and one Toggle row,
    which turns both on or off together.
]]
L["MINIMAP_BUFF_FOOD_SCROLLS"] = "Еда с эффектом и свитки"
L["MINIMAP_BUFF_FOOD_SCROLLS_DESCRIPTION_FORMAT"] =
	'Использует еду, дающую эффект "%s", и применяет недостающие баффы от свитков, прежде чем вы начнёте есть.'

--[[
    The menu's Current Food heading, over the food the button's icon shows;
    with nothing to show, MESSAGE_NO_ITEM takes the item's row.
]]
L["MINIMAP_BEST_FOOD"] = "Текущая еда"

-- The Ignore List block's heading, the Ignore row under Current Food, and the row that empties the list.
L["MINIMAP_IGNORE_LIST"] = "Список игнорирования"
L["MENU_IGNORE"] = "Игнорировать"
L["MENU_CLEAR_IGNORE"] = "Очистить список игнорирования"

--[[
    The Restocker's orders, in the mini-map menu's Restocker block. An order
    is one Restock List row with Buy switched on that is still short in your
    bags. ITEM_COUNT is the right-hand value of an order's row: { have,
    wanted }, the ratio RESTOCKER_REMINDER_ITEM prints. Wordless, so there is
    nothing to translate, but a key anyway for the same reason that one is.

    STOCKED replaces the orders when nothing is short, so it can be a full
    sentence. EMPTY is the line in their place when the list holds nothing at
    all, which is not the same as being stocked.
]]
L["MINIMAP_RESTOCKER_ITEM_COUNT"] = "%d/%d"
L["MINIMAP_RESTOCKER_STOCKED"] = "Поздравляем, запасы полностью пополнены!"
L["MINIMAP_RESTOCKER_EMPTY"] = "Ваш список пуст."

--[[
    The Restocker block's line saying what the list is for. "Your list" in the
    description and in MINIMAP_RESTOCKER_EMPTY is this list. MENU_OPTIONS is
    the menu's last row.
]]
L["MENU_RESTOCKER_DESCRIPTION"] =
	"Покупает предметы из вашего списка и складывает их в банк."
L["MENU_OPTIONS"] = "Настройки C & R"

--------------------------------------------------------------------------------
-- Class Notes
--------------------------------------------------------------------------------

--[[
    The mini-map menu's [Class] Macros flyout. MENU_CLASS_MACROS, with the UI
    Labels, titles it with the client's name for the player's class. The items
    the class's own macros will use (a Hunter's pet food, a Rogue's two poisons)
    list under that title in the menu, each beside the client's slot name or
    LABEL_PET_FOOD.
]]

--[[
    A group is the macro's name, then one row per click: what it does on the
    left and the click on the right. Neither side wraps, so each stays a few
    words. A spell the row casts is named by the client (Mend Pet, Ritual of
    Refreshment, Ritual of Souls) and has no key here, and a plain click
    reuses MENU_CLICK_LEFT, MENU_CLICK_RIGHT or MENU_CLICK_MIDDLE.
]]
L["NOTE_MACRO_FEED_PET"] = 'Макрос "Корм. питомца"'
L["NOTE_MACRO_FOOD_WATER"] = 'Макросы "Еда" и "Вода"'
L["NOTE_MACRO_MANA_GEM"] = 'Макрос "Мана-камень"'
L["NOTE_MACRO_HEALTHSTONE"] = 'Макрос "Кам. здоровья"'
L["NOTE_MACRO_SOULSTONE"] = 'Макрос "Кам. души"'
L["NOTE_MACRO_POISONS"] = 'Макрос "Яды"'

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "Призвать, накормить или воскресить"
L["NOTE_PET_MEND_CLICK"] = "ПКМ или в бою"
L["NOTE_HOLD_SHIFT"] = "Удерживая Shift"
L["NOTE_PET_FORCE_REVIVE"] = "Принудительно воскресить"
L["NOTE_HOLD_CONTROL"] = "Удерживая Ctrl"
L["NOTE_PET_DISMISS"] = "Прогнать"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "Сотворить"
L["NOTE_CREATE"] = "Создать"
L["NOTE_RIGHT_CLICK_AGAIN"] = "Ещё раз ПКМ"
L["NOTE_CONJURE_LOWER_RANK"] = "Сотворить ранг ниже"
L["NOTE_CREATE_LOWER_RANK"] = "Создать ранг ниже"
L["NOTE_MAGE_TARGET_LEVEL"] =
	"Выберите целью игрока более низкого уровня, чтобы сотворить еду или воду для его уровня."
L["NOTE_WARLOCK_TARGET_LEVEL"] =
	"Выберите целью игрока более низкого уровня, чтобы создать Камень здоровья для его уровня."

-- Rogue. What a Left-Click, a Right-Click and a Middle-Click on the Poisons macro do.
L["NOTE_APPLY_OFF_HAND"] = "Нанести на левую руку"
L["NOTE_APPLY_MAIN_HAND"] = "Нанести на правую руку"
L["NOTE_OPEN_POISONS_WINDOW"] = "Открыть окно ядов"
L["NOTE_POISONS_REPLACED"] = "Автоматически заменяет старые яды."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from ConnoisseurNoItem and the mini-map menu. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "Бинты"
L["LABEL_EXPLOSIVE"] = "Взрывчатка"
L["LABEL_FOOD"] = "Еда"
L["LABEL_HEALTH_POTION"] = "Лечебное зелье"
L["LABEL_HEALTHSTONE"] = "Камень здоровья"
L["LABEL_MANA_GEM"] = "Мана-камень"
L["LABEL_MANA_POTION"] = "Зелье маны"
L["LABEL_PET_FOOD"] = "Еда для питомца"
L["LABEL_POISON"] = "Яд"
L["LABEL_SOULSTONE"] = "Камень души"
L["LABEL_WATER"] = "Вода"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle and Open rows, and the clicks the macro notes name.

L["MENU_TOGGLE"] = "Переключить"
L["MENU_OPEN"] = "Открыть"
L["MENU_CLICK_LEFT"] = "ЛКМ"
L["MENU_CLICK_RIGHT"] = "ПКМ"
L["MENU_CLICK_MIDDLE"] = "СКМ"

-- The words on the right of a block's title.
L["MENU_ON"] = "Вкл."
L["MENU_OFF"] = "Выкл."

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "Ещё %d"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are off and on,
    side by side, so each count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "Другие функции"
L["MENU_FEATURE_COUNT_ON"] = "Вкл.: %d"
L["MENU_FEATURE_COUNT_OFF"] = "Выкл.: %d"

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "Макросы (%s)"

--------------------------------------------------------------------------------
-- Group Contexts
--------------------------------------------------------------------------------

--[[
    The checkboxes for when a feature acts by group, on every panel that has
    them, always in this order. Each description is the checkbox's hover text,
    saying when that context holds: a battleground or arena is always
    Battleground, even though its group is a raid. GROUP_CONTEXT_NEVER is the
    mini-map menu's label for a feature on with none of them ticked.
]]
L["GROUP_CONTEXT_SOLO"] = "Соло"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "Когда вы не в группе или рейде."
L["GROUP_CONTEXT_PARTY"] = "Группа"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] =
	"Когда вы в группе, в том числе в подземелье через поиск группы."
L["GROUP_CONTEXT_RAID"] = "Рейд"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] =
	"Когда вы в рейде. Рейд на поле боя считается полем боя."
L["GROUP_CONTEXT_BATTLEGROUND"] = "Поле боя"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] =
	"Когда вы на поле боя или арене, в любой группе."
L["GROUP_CONTEXT_NEVER"] = "Никогда"

--------------------------------------------------------------------------------
-- When to Use
--------------------------------------------------------------------------------

--[[
    Every consumable's When to Use (Prioritize Buff Food, Enable Scroll
    Buffs, Use Pet Food Buffs, and Use Conjured Food & Water First): the level
    filter dropdown on a row captioned OPTIONS_MODE_CAPTION, then the group
    context checkboxes (GROUP_CONTEXT_*) under it. %s in
    OPTIONS_MODE_DESCRIPTION is the feature's name, FEATURE_BUFF_FOOD,
    FEATURE_SCROLL_BUFFS or OPTIONS_PET_HEADER; the conjured dropdown has
    hover text of its own. Leveling means below the client's max level.
    OPTIONS_GROUPS_NONE shows in red under the checkboxes while none is
    ticked.

    In the mini-map menu, the Buff Food & Scrolls block, while a switch is
    on but its When to Use doesn't hold, shows the level label holding it back
    in place of MENU_ON, so every level label has to read as a state
    too. When the checkboxes hold it back, it lists the ticked contexts'
    labels instead, or GROUP_CONTEXT_NEVER with none.
]]
L["OPTIONS_MODE_DESCRIPTION"] =
	'Выбирает, на каких уровнях ваш макрос Еды предлагает "%s". Выберите любой уровень, только до максимального уровня или только на максимальном уровне. Флажки ниже выбирают, в каких группах.'
L["OPTIONS_MODE_CAPTION"] = "Когда использовать"
L["OPTIONS_GROUPS_NONE"] =
	"Ничего не отмечено, поэтому это никогда не используется."
L["LEVEL_FILTER_ANY"] = "На любом уровне"
L["LEVEL_FILTER_LEVELING"] = "До максимального уровня"
L["LEVEL_FILTER_MAX_LEVEL"] = "На максимальном уровне"

--------------------------------------------------------------------------------
-- Inventory Report
--------------------------------------------------------------------------------

--[[
    The block Features/Inventory-Report.lua adds under an item's own tooltip
    lines. Its header is "Inventory Report // C & R": the title in gold, then
    "//" and ADDON_SHORT_NAME in gray. Under it, one line per character
    holding some, this one first: the name on the left (the client's own
    character names, so no keys here), its counts at the right edge.
    "Total … 37" is the last line.

    Keep the counts short: they share a line with a name, and the tooltip is
    as wide as its longest line.
]]
L["INVENTORY_REPORT_TITLE"] = "Отчёт об инвентаре"
-- A character's bags, then its bank: "39 Bag, 1 Bank". Each count shows white and the words gray.
L["INVENTORY_REPORT_COUNTS"] = "%s в сумках, %s в банке"
-- The same row when only one of the two holds some; a place holding none is left out.
L["INVENTORY_REPORT_BAG"] = "%s в сумках"
L["INVENTORY_REPORT_BANK"] = "%s в банке"
-- The last line's left, in gold: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "Всего"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Макросы, которые автоматически используют вашу лучшую еду, воду, зелья, камни здоровья, бинты, яды и еду для питомца, а также список пополнения, который сам закупает ваши расходуемые предметы, складывает их в банк и улучшает по мере роста уровня. Удобная автоматизация для максимальной эффективности."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "Включить приветственное сообщение"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] =
	"Выводит приветственное сообщение в чат при входе в игру."

-- Minimap Button
L["OPTIONS_MINIMAP_BUTTON"] = "Включить кнопку на миникарте"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "Показывает кнопку на миникарте."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_FEATURES_HEADER"] = "Функции"
L["OPTIONS_MACROS_ENABLE"] = "Включить обновление макросов"
L["OPTIONS_MACROS_ENABLE_DESCRIPTION"] =
	"Держит ваши макросы Connoisseur & Restocker нацеленными на лучшие предметы по мере изменения содержимого сумок. Если выключено, каждый макрос остаётся таким, каким был в последний раз."
L["OPTIONS_RESTOCKER_ENABLE"] = "Включить Restocker"
L["OPTIONS_RESTOCKER_ENABLE_DESCRIPTION"] =
	"Покупает и убирает в банк предметы по вашему списку пополнения и напоминает, когда запасы на исходе. Если выключено, отключается всё, включая окно списка пополнения."
-- Mirrors Thanks for the Buff's OPTIONS_FEATURES_NOTE.
L["OPTIONS_FEATURES_NOTE"] =
	'Изменения в WoW Forever могут заставить нас перестроить "Connoisseur & Restocker". Возможных пересечений с нашим другим аддоном, "Thanks for the Buff", уже немало, поэтому что-то может переехать, или всё может объединиться в один большой аддон, например "Buttons, Buffs, & Bags". Поделитесь мнением в Discord, на CurseForge или GitHub. Спасибо!'

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "Пример: %s"

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/foodie"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Открывает интерфейс настроек этого аддона."
L["RESTOCKER_COMMAND"] = "/crs"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "Открывает ваш список пополнения."

-- Options: Feedback & Support Panel
L["OPTIONS_LEVEL_UP_TITLE"] = "Помогите Connoisseur & Restocker прокачаться"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Этот аддон создали игроки, которые любят эту игру и хотят сделать её как можно интереснее для всех. Мы никогда не попросим пожертвований. Больше всего нас радует знать, что наша работа хоть немного улучшает для вас игру. Если это так, мы будем рады об этом услышать!"
L["OPTIONS_LEVEL_UP_WAYS"] =
	"Вот несколько способов помочь нам охватить больше игроков."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Поделитесь отзывом: нашли ошибку или есть идея? Сообщите нам в Discord. Ваши отзывы помогают нам улучшать аддон, а пул-реквесты всегда приветствуются."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Расскажите другу: знаете кого-то, кому может понравиться этот аддон? Расскажите ему. Сарафанное радио помогает большему числу игроков находить отличные аддоны."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Добавьте в избранное на CurseForge: откройте ссылку на CurseForge ниже, войдите в аккаунт и нажмите на звёздочку под кнопкой Download. Избранное помогает большему числу игроков находить этот аддон."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Поставьте Star на GitHub: откройте ссылку на GitHub ниже, войдите в аккаунт и нажмите Star в правом верхнем углу. Звёзды помогают проекту получить доступ к большему числу бесплатных инструментов для разработчиков."
L["OPTIONS_LEVEL_UP_THANKS"] = "Спасибо, что выбрали Connoisseur & Restocker!"

L["OPTIONS_FEEDBACK"] = "Обратная связь и поддержка"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Ссылки для обратной связи и поддержки"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] =
	"Чтобы скопировать ссылку, щёлкните по её полю, затем нажмите Ctrl+A и Ctrl+C."
L["OPTIONS_VERSION"] = "Версия %s"

--[[
    Macros panel. TAB_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's two headerless toggles, Enable Macro Updates and
    Macro Names on Buttons.
]]
L["TAB_MACROS"] = "Макросы"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Connoisseur & Restocker создаёт по одному макросу на каждый тип расходуемых предметов и обновляет его вслед за содержимым сумок, так что кнопка на панели всегда тянется к лучшему предмету, который у вас есть. Выберите ниже, какие макросы создавать, а затем настройте, как каждый из них выбирает предмет."

-- Macro Names on Buttons
L["OPTIONS_MACRO_NAMES"] = "Включить названия макросов на кнопках"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Показывает названия макросов на кнопках панелей команд. По умолчанию Connoisseur & Restocker скрывает эти названия."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "Какие макросы создавать"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	'Выберите, какие макросы Connoisseur & Restocker будет создавать и поддерживать. Отключённый макрос также удаляется. Они находятся на вкладке "Общие макросы" окна макросов, и их можно сразу перетащить на панели команд.'
L["OPTIONS_OPEN_MACRO_WINDOW"] = "Открыть окно макросов"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	'Открывает игровое окно макросов на вкладке "Общие макросы", где хранятся эти макросы.'
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] =
	"Создаёт и поддерживает этот макрос, а при снятии флажка удаляет его."

--[[
    Food & Water: Prioritize Buff Food, Enable Scroll Buffs, Use Conjured
    Food & Water First, and Use Restock List Food & Water Last, in page
    order. One description serves all four, so each option's hover text says
    what it does.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "Еда и вода"
L["OPTIONS_FOOD_WATER_DESCRIPTION"] =
	"Ваши макросы Еды и Воды используют лучшую еду и питьё из ваших сумок. Эти настройки позволяют ставить на первое место еду с эффектом, свитки или сотворенные еду и воду, а еду и воду из списка пополнения ставить на последнее."

--[[
    Buff Food, the first option under Food & Water. Its hover text carries the
    arena exception, which the mini-map menu's shared Buff Food & Scrolls
    line has no room for.
]]
L["OPTIONS_BUFF_FOOD"] = "Предпочитать еду с эффектом"
L["OPTIONS_BUFF_FOOD_DESCRIPTION_FORMAT"] =
	'Предпочитает еду, дающую эффект "%s", если он отсутствует, кроме как на аренах.'

-- Scroll Buffs, the second option under Food & Water.
L["OPTIONS_USE_SCROLLS"] = "Включить баффы от свитков"
L["OPTIONS_USE_SCROLLS_DESCRIPTION"] =
	"Ваш макрос Еды при первом нажатии применяет недостающие свитки, а при следующем использует еду, пропуская свитки, если целью выбран дружественный игрок или вы находитесь на арене."
L["OPTIONS_SCROLL_TYPES"] = "Включить типы свитков в проверку"
-- The other five scroll types are labeled with the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME); Protection has none.
L["OPTIONS_SCROLL_PROTECTION"] = "Защита"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] =
	'Учитывает "%s" при проверке недостающих баффов.'

-- Use Conjured Food & Water First, the third option under Food & Water.
L["OPTIONS_CONJURED_FIRST"] = "Сначала использовать сотворенные еду и воду"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION"] =
	'Ваши макросы Еды и Воды используют сотворенные еду и воду раньше всего остального, даже если в сумках есть что-то, что восполняет больше, ведь они ничего не стоят и исчезают вскоре после выхода из игры. Еда с эффектом по-прежнему идёт первой, пока включено "Предпочитать еду с эффектом".'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"Выбирает, на каких уровнях сотворённые еда и вода идут первыми. Выберите любой уровень, только до максимального уровня или только на максимальном уровне. Флажки ниже выбирают, в каких группах."

-- Use Restock List Food & Water Last, the fourth option under Food & Water.
L["OPTIONS_RESTOCK_LAST"] =
	"Использовать еду и воду из списка пополнения в последнюю очередь"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"Из двух видов еды или питья, восполняющих одинаковое количество, ваши макросы Еды и Воды используют тот, которого нет в вашем списке пополнения, сохраняя купленное по списку на потом."

-- Potions & Healthstones
L["OPTIONS_POTIONS_HEADER"] = "Зелья и камни здоровья"
L["OPTIONS_POTIONS_DESCRIPTION"] =
	"Макросы не могут изменяться во время боя (это ограничение Blizzard), поэтому каждый макрос Зелья и Камня здоровья создаётся заранее с вашим лучшим предметом и до двух запасных вариантов. В затяжных боях иконка и подсказка могут устареть и показывать не тот предмет, но клик по макросу всегда будет использовать лучший предмет, который у вас действительно есть в сумках."
L["OPTIONS_POTIONS_USE_FOOD_AND_WATER"] =
	"Использовать еду и воду в макросах зелий вне боя"
L["OPTIONS_POTIONS_USE_FOOD_AND_WATER_DESCRIPTION"] =
	"Вне боя ваш макрос Лечебного зелья использует вашу лучшую еду, а макрос Зелья маны лучшую воду. В бою они, как и раньше, используют ваши зелья. Свитки, еда для питомца и сотворение остаются в макросах Еды и Воды."
L["OPTIONS_COMBINE_HEALTHSTONES"] =
	"Объединить Камни здоровья в макрос Лечебного зелья"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"Добавляет ваш лучший Камень здоровья в конец макроса Лечебного зелья, поэтому одно нажатие использует и зелье, и Камень здоровья."

-- Mana Gems & Runes
L["OPTIONS_MANA_GEMS_HEADER"] = "Мана-камни и руны"
-- In both Mana Gem texts the two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_MANA_GEMS_DESCRIPTION_FORMAT"] =
	"%s, %s и ещё несколько предметов для восполнения маны имеют общее время восстановления с мана-камнями. Использование рун отнимает здоровье, поэтому макрос Мана-камня не включает ни один из этих предметов, пока вы сами их не добавите."
L["OPTIONS_INCLUDE_MANA_RUNES"] =
	"Добавить руны и другие предметы для восполнения маны в макрос Мана-камня"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"Учитывает наравне с мана-камнями такие предметы, как %s и %s, а также любые другие предметы для восполнения маны с общим с ними временем восстановления, так что макрос Мана-камня использует такой предмет, когда это лучший вариант или когда у вас закончились камни."

-- Buff Re-Application
L["OPTIONS_REAPPLY_HEADER"] = "Обновление баффов"
L["OPTIONS_REAPPLY_SECTION_DESCRIPTION"] =
	"Макросы не могут изменяться во время боя, поэтому, если бафф истечёт посреди боя, его не будет до конца боя."
L["OPTIONS_REAPPLY"] = "Обновлять истекающие баффы"
L["OPTIONS_REAPPLY_DESCRIPTION"] =
	"Считает истёкшими баффы от еды с эффектом, свитков и еды для питомцев, если до их окончания осталось меньше заданного порога, чтобы макросы предложили новые ещё до начала боя."
--[[
    Threshold dropdown, beside the Re-Apply toggle. It has no caption, so the
    values carry the "when" themselves.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"Задаёт, за сколько времени до истечения баффа макросы предложат новый."
L["REAPPLY_THRESHOLD_ONE"] = "Когда осталось < 1 минуты"
L["REAPPLY_THRESHOLD_MANY"] = "Когда осталось < %d минут"

-- Pet Food Buffs
L["OPTIONS_PET_HEADER"] = "Баффы от еды для питомцев"
L["OPTIONS_PET_SECTION_DESCRIPTION_FORMAT"] =
	'Некоторая еда даёт вашему питомцу собственный эффект "%s".'
L["OPTIONS_USE_PET_BUFFS"] = "Использовать баффы от еды для питомцев"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'Добавляет еду для питомца в ваш макрос Еды, когда у питомца нет эффекта "%s", кроме как на аренах.'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "Включить типы еды для питомцев в проверку"
-- Avoid Crafting Reagents, in the Pet Food section (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "Не тратить материалы для ремесла"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] =
	'"Кормление питомца" пропускает мясо и рыбу, нужные для кулинарии или ремёсел.'
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	'"Кормление питомца" пропускает мясо и рыбу, нужные для кулинарии или ремёсел, например %s и %s.'

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "Взрывчатка"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"Вариант @player пропускает прицельный круг и подрывает взрывчатку прямо у ваших ног. Идеально, когда цель в ближнем бою. Другой кнопкой мыши вы бросаете взрывчатку как обычно."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "Назначение кнопок"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] =
	"Выбирает, какая кнопка мыши бросает взрывчатку, а какая подрывает её у ваших ног."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "ЛКМ @player"
L["EXPLOSIVES_MODE_TOSS"] = "ЛКМ Бросок"

--[[
    Class & Race panel (Options-Class-Race.lua), nested under Macros. TAB_CLASS_RACE
    is its label in the settings tree and the title on the page;
    OPTIONS_CLASS_RACE_DESCRIPTION is the intro beneath it.
]]
L["TAB_CLASS_RACE"] = "Класс и раса"
L["OPTIONS_CLASS_RACE_DESCRIPTION"] =
	"Эти настройки меняют ваши макросы для конкретного класса или расы. Все разделы видны на любом персонаже."

-- The class and race sections' headers; %s is the client's name for the class or race, or OPTIONS_FORSAKEN_HEADER.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "Настройки класса: %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "Расовые настройки: %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"Требуется аддон DruidMacroHelper. Если включено, ваши макросы Лечебного зелья, Зелья маны и Камня здоровья выводят вас из облика, используют предмет и возвращают в Облик медведя или Облик кошки, смотря что вы выберете рядом с флажком."
L["OPTIONS_DRUID_MACRO_HELPER"] = "Включить интеграцию DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"Создаёт макросы смены облика для лечебных зелий, зелий маны и камней здоровья с помощью DruidMacroHelper (/dmh)."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"Выбирает облик, в который вас возвращают макросы смены облика после использования предмета."
L["DRUID_FORM_BEAR"] = "Вернуться в облик медведя"
L["DRUID_FORM_CAT"] = "Вернуться в облик кошки"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"Держит макрос Ядов заряженным лучшим доступным рангом каждого типа яда. ЛКМ наносит яд на левую руку, ПКМ на правую, а нанесённые яды заменяются автоматически."
L["OPTIONS_POISON_MAIN_HAND"] = "Тип яда для правой руки"
L["OPTIONS_POISON_OFF_HAND"] = "Тип яда для левой руки"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"Выбирает яд, который ваш макрос Ядов наносит на правую руку по ПКМ."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"Выбирает яд, который ваш макрос Ядов наносит на левую руку по ЛКМ."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating toggles.
    In both hover texts %s is the client's name for the spell the macro
    appends.
]]
L["OPTIONS_STEALTH_EATING"] = "Включить незаметность при еде"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] =
	'Добавляет способность "%s" в макрос Еды, чтобы вы уходили в незаметность во время еды.'

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "Включить незаметность при питье"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] =
	'Добавляет способность "%s" в макрос Воды, чтобы вы уходили в незаметность во время питья.'
L["OPTIONS_STEALTH_PICK_ONE"] =
	"Совет профи: Выберите что-то одно. Есть и пить можно одновременно, но еда или питьё после ухода в незаметность прервёт её."

--[[
    Forsaken. Headed with our own word, the race's lore name, since the client
    names it Undead; in the five texts after the header, %s is the client's
    name for Cannibalize. Drinking shows only where Cannibalize restores mana.
]]
L["OPTIONS_FORSAKEN_HEADER"] = "Отрекшиеся"
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	'Возьмите в цель убитого гуманоида или нежить, и ваш макрос применит способность "%s", пока она готова, экономя еду и питьё. Если это невозможно (труп вне досягаемости или способность восстанавливается), он, как обычно, использует еду или питьё.'
L["OPTIONS_CANNIBALIZE_EATING"] = 'Использовать "%s" вместо еды'
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	'Пока в цели труп, на котором срабатывает способность "%s", и она готова, макрос Еды применяет её вместо еды. Иначе он, как обычно, использует еду. Свитки и еда с эффектом по-прежнему идут первыми.'
L["OPTIONS_CANNIBALIZE_DRINKING"] = 'Использовать "%s" вместо питья'
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	'Пока в цели труп, на котором срабатывает способность "%s", и она готова, макрос Воды применяет её вместо питья. Иначе он, как обычно, использует воду. Напитки с эффектом по-прежнему идут первыми.'

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	'Способность "%s" лечит даже в бою, где есть нельзя. Макрос Еды может применять её в бою, а макрос Бинтов вне боя, экономя бинты.'
L["OPTIONS_RAPID_REGENERATION_EATING"] = 'Использовать "%s" вместо еды в бою'
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	'В бою, где есть нельзя, макрос Еды применяет способность "%s" вместо еды. Вне боя он, как обычно, использует еду.'
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = 'Использовать "%s" вместо бинтов вне боя'
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	'Вне боя, пока способность "%s" готова, макрос Бинтов применяет её вместо бинтов, экономя их. Пока она восстанавливается, или в бою, макрос, как обычно, использует бинты.'

--[[
    Ignore List panel (Options-Ignore-List.lua). One tree scope per list: the
    Global list, then the character playing and every other character with
    something ignored, each under its profile's name, which is never
    translated and has no key here. The rows are items, so the copy here is
    the panel description, the scope and promote labels, the add box, Remove,
    the empty-list line, and LOADING_ITEM, the placeholder shown while the
    client is still resolving an item's name (the mini-map menu, the Macros
    panel, and the staples pop-up use it too). The mini-map menu's section
    keeps its own MINIMAP_IGNORE_LIST and MENU_CLEAR_IGNORE keys.
]]
L["TAB_IGNORE_LIST"] = "Список игнорирования"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	'Игнорируемые предметы никогда не выбираются ни одним макросом. Еда, вода, зелья, что угодно. Список "Общий" действует для всех персонажей; список персонажа действует только для него.'
L["OPTIONS_IGNORE_GLOBAL"] = "Общий"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] =
	'Переносит этот предмет в список "Общий", чтобы он игнорировался на всех персонажах.'
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "Добавить из сумок"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"Выберите любой предмет из тех, что вы несёте. Сумки закрываются при открытии интерфейса настроек, поэтому это заменяет перетаскивание предмета сюда."
L["OPTIONS_IGNORE_ADD_ID"] = "Добавить по ID предмета"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"Введите ID предмета или нажмите Shift + ЛКМ по ссылке на предмет в чате, пока это поле активно."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] =
	"Введите ID предмета или нажмите Shift + ЛКМ по ссылке на предмет в чате."
L["OPTIONS_IGNORE_REMOVE"] = "Убрать"
L["OPTIONS_IGNORE_EMPTY"] = "Список пуст."
L["OPTIONS_IGNORE_CLEAR"] = "Очистить список"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"Убирает все предметы из этого списка. Персонаж с пустым списком исчезает из списка слева, если только это не тот, за которого вы играете."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] =
	"Убрать все предметы из этого списка? Это действие нельзя отменить."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "Загрузка ID: %d"
-- %d is how many of an item the bags hold, after its name on a menu's item row.
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"Поддерживает запасы в ваших сумках по списку пополнения, автоматически покупая у торговцев и перемещая предметы в банк и из банка. Введите %s, чтобы открыть список."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "Открывать в банке"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] =
	"Открывает ваш список пополнения при посещении банка."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "Открывать у торговца"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] =
	"Открывает ваш список пополнения при посещении торговца."
-- Restock List Position: a Reset row on the Restocker page; the button puts the window back where it first appears.
L["RESTOCKER_RESET_LIST_POSITION"] = "Положение списка пополнения"
L["OPTIONS_RESET"] = "Сбросить"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] =
	"Возвращает окно туда, где оно появляется изначально."
-- The header over the three reminder rows below, which follow the Staples Pop-Up and Gold Reserve rows on the page.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "Напоминания"
-- Low Means Under, the dropdown above the three reminders: the share of a row's Keep amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "На исходе, если меньше"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"Предмет считается на исходе, когда у вас меньше этой доли от количества в списке пополнения, и закончившимся, когда его нет совсем. Выше порога он не упоминается."
L["OPTIONS_RESTOCKER_REMIND"] = "Включить напоминания о пополнении в городе"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"Выводит напоминание в чат, когда вам не хватает чего-то из списка пополнения и вы добираетесь до таверны или города либо уже находитесь в них при входе в игру."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] =
	"Включить напоминания о пополнении у торговца"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"Сообщает о невыполненных заказах на пополнение, если такие есть, когда вы закрываете окно торговца."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "Включить напоминания о пополнении в банке"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] =
	"Сообщает о невыполненных заказах на пополнение, если такие есть, когда вы закрываете банк."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "Включить запас золота"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] =
	"Пополнение никогда не тратит золото, отложенное здесь."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] =
	"Задаёт, сколько золота пополнение всегда оставляет вам."

--[[
    The staples pop-up (STARTER_POPUP_TITLE below). This toggle and the
    pop-up's own "Don't Show This Again" box are the same per-character choice
    read from opposite ends, which is why one ships on and the other off: a
    settings row reads naturally as "enable", a dismissal reads naturally as
    "stop".
]]
L["OPTIONS_RESTOCKER_STARTER_LIST"] =
	"Включить всплывающее окно припасов, когда список пополнения пуст"
L["OPTIONS_RESTOCKER_STARTER_LIST_DESCRIPTION"] =
	"Предлагает припасы для вашего класса при входе в игру, если список пополнения этого персонажа пуст."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item, showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown beside each reminder,
    which has no caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"Выбирает, состоит ли напоминание из одной строки или добавляет по строке на каждый недостающий предмет."
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "Кратко"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "Подробно"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "Проигрывать звук"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] =
	"Проигрывает сигнал вместе с напоминанием на случай, если в чате оживлённо."
L["OPTIONS_RESTOCKER_SOUND_PREVIEW"] = "Нажмите, чтобы прослушать сигнал."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "Окно списка пополнения"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] =
	"Выберите, когда ваш список пополнения будет открываться сам."

--[[
    The Inventory Report's switch, under a header that is the report's own
    title (INVENTORY_REPORT_TITLE, in the Inventory Report section above).
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"Показывает в подсказке предмета, сколько таких предметов есть у всех ваших персонажей в этом игровом мире."
L["OPTIONS_INVENTORY_REPORT"] =
	"Включить отчёт об инвентаре в подсказках предметов"
L["OPTIONS_INVENTORY_REPORT_DESCRIPTION"] =
	"Добавляет в подсказку предмета, сколько таких предметов у вас в сумках, в банке и у других ваших персонажей. Отключите отчёт, если другой аддон уже показывает эти числа."

--[[
    Recorded Characters: under the switch, each other character on this realm
    the Inventory Report holds, with a remove icon whose hover text is
    INVENTORY_REPORT_FORGET_CHARACTER. Its confirm's %s is the character's
    name in its class color.
]]
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "Сохранённые персонажи"
L["INVENTORY_REPORT_FORGET_CHARACTER"] = "Забыть"
L["INVENTORY_REPORT_FORGET_CHARACTER_CONFIRM"] =
	"Забыть персонажа %s? Его сумки и банк пропадут из всех подсказок предметов, а выбранный им список пополнения будет сброшен. При входе в игру этим персонажем данные запишутся снова."

--[[
    Praise for the adopted Restocker code. The three names are proper nouns and
    stay as written in every locale; the sentences around them translate.
]]
L["OPTIONS_RESTOCKER_PRAISE_HEADER"] = "Благодарности"
L["OPTIONS_RESTOCKER_PRAISE"] =
	"Я всегда любил Restocker и рад, что он продолжает жить внутри Connoisseur & Restocker. Огромное спасибо ChiliFajita, автору оригинального Auto Restocker, а также kvakvs и guardycmw, которые поддерживали его в Classic и Mists of Pandaria."

-- Readiness Report
L["TAB_READINESS_REPORT"] = "Отчёт о готовности"
L["OPTIONS_READINESS_ENABLE"] =
	"Включить отчёт о готовности при проверке готовности"
L["OPTIONS_READINESS_ENABLE_DESCRIPTION"] =
	"Включает отчёт о готовности для всех персонажей этой учётной записи."
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"Когда начинается проверка готовности, выводит видимый только вам список того, что ещё нужно исправить, а если вы готовы, не пишет ничего."

--[[
    The reset button under the master toggle. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.

    The report's own on/off switch is left as it is, so resetting never
    empties the page, and the button grays out while every setting is at its
    default.
]]
L["OPTIONS_READINESS_RESET"] = "Сбросить настройки отчёта о готовности"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] =
	"Возвращает все флажки и оба порога на этой странице к значениям по умолчанию."
L["OPTIONS_READINESS_RESET_CONFIRM"] =
	"Сбросить все настройки отчёта о готовности к значениям по умолчанию?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "Не хватает баффов"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "Не хватает предметов"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "Персонаж"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] =
	"Баффы, которые должны быть на вас до начала боя."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] =
	"Расходуемые предметы, которые стоит иметь при себе, и снаряжение, которое стоит починить."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] =
	"Настройки персонажа, о которых легко забыть."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"Сообщает об отсутствии настоя. Настой либо один боевой и один охранный эликсир засчитываются."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] =
	'Сообщает об отсутствии эффекта "%s". Требуется включить настройку "Еда с эффектом" в разделе "Макросы".'
L["OPTIONS_READINESS_PET_WELL_FED_DESCRIPTION_FORMAT"] =
	'Сообщает, если у питомца нет эффекта "%s". Требуется включить "Баффы от еды для питомцев" в разделе "Макросы" и призвать питомца.'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	'Сообщает об отсутствующих баффах от свитков. Требуется включить "Баффы от свитков" в разделе "Макросы"; проверяются только выбранные там типы свитков.'
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"Сообщает, когда ни на ком из вашей группы нет активного Камня души; камень в сумке не считается. Сообщается только чернокнижнику, который может его создать."
L["OPTIONS_READINESS_MAIN_HAND"] = "Правая рука"
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"Сообщает, если на оружии в правой руке нет временного улучшения. Засчитывается любое улучшение; если в вашей группе есть шаман, эта проверка не срабатывает."
-- WoW Forever, where Windfury Totem leaves the weapon alone, so no Shaman sentence.
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_FOREVER"] =
	"Сообщает, если на оружии в правой руке нет временного улучшения. Засчитывается любое улучшение, например камень, масло, яд или шаманский бафф оружия."
L["OPTIONS_READINESS_OFF_HAND"] = "Левая рука"
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"Сообщает, если на оружии в левой руке нет временного улучшения. Засчитывается любое улучшение, например камень, масло, яд или шаманский бафф оружия."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Macros panel has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "Скоро истекает"
L["OPTIONS_READINESS_EXPIRING_DESCRIPTION"] =
	'Называет каждый бафф на вас, который скоро истечёт, а не только наложенные Connoisseur & Restocker, и не зависит от настройки "Обновление баффов" в разделе "Макросы".'
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s мин"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 мин"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"Задаёт, за сколько времени до истечения баффа отчёт назовёт его."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"Сообщает, когда у вас нет Камня здоровья. Сообщается, только когда в группе есть чернокнижник, у которого можно попросить камень, или когда вы сами чернокнижник."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"Сообщает, когда у вас нет мана-камня. Сообщается только магу, который может его сотворить."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"Сообщает, когда у вас нет лечебного зелья, ведь посреди боя вам его никто не передаст."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"Сообщает, когда у вас нет зелья маны. Сообщается, только если вы играете за класс, использующий ману."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] =
	'Сообщает, когда у вас нет бинтов, которые позволяет использовать ваш навык "%s".'
L["OPTIONS_READINESS_DURABILITY"] = "Повреждённое снаряжение"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"Приводит ссылки на все надетые предметы с прочностью ниже этого значения, считая по каждому предмету отдельно, так что даже одно сломанное оружие будет видно."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"Задаёт, насколько низко должна упасть прочность предмета, чтобы отчёт привёл ссылку на него."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "Текущая специализация"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] =
	"Выводит распределение талантов и очки, которые вы ещё не потратили."
L["OPTIONS_READINESS_PVP"] = "Включён режим PvP"
L["OPTIONS_READINESS_PVP_DESCRIPTION"] =
	"Предупреждает, когда у вас включён режим PvP."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "Надето небоевое снаряжение"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"Приводит ссылки на надетые предметы, которым не место в бою, например снаряжение для верховой езды или рыбалки."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = 'Список с именем "%s" уже существует.'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "Нет предмета с ID %d."
L["RESTOCKER_BANK_NOT_OPEN"] = "Банк не открыт."
L["RESTOCKER_DISABLED"] =
	"Restocker выключен. Включите его в меню Параметры > Модификации > Connoisseur & Restocker."
--[[
    %s is the /crs slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session, so the Shift hint names the bank;
    later visits print RESTOCKER_COMPLETE_SHORT. Shift is read as the window
    opens (ns.OnRestockerBankFrameOpened), not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"Пополнение завершено. Удерживайте Shift при открытии банка, чтобы пропустить пополнение. Введите %s, чтобы изменить список пополнения."
L["RESTOCKER_COMPLETE_SHORT"] = "Пополнение завершено."
L["RESTOCKER_STOPPED_BOTH_FULL"] =
	"Пополнение остановлено. Ваши сумки и банк переполнены."
L["RESTOCKER_STOPPED_BANK_FULL"] =
	"Пополнение остановлено. Ваш банк переполнен; освободите ячейку и откройте его снова."
L["RESTOCKER_STOPPED_BAG_FULL"] =
	"Пополнение остановлено. Ваши сумки переполнены; освободите ячейку и откройте банк снова."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "Пополнение остановлено. Продвижения нет."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] =
	"Пополнение остановлено. Не удалось переместить %s."
-- { count, item name }
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%dx %s"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%dx %s (лишнее)"
L["RESTOCKER_STOPPED_ERROR"] = "Пополнение остановлено из-за ошибки. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"У этого торговца есть не все ингредиенты, необходимые для ваших ядов. Ни один из них не будет куплен."
-- Printed on reaching an inn or a city while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] =
	"Не забудьте пополнить запасы, пока вы в городе! %s"

--[[
    The Restock window's status line (Restocker-Window-Footer.lua): every row
    still short in your bags, Buy on or off, whatever the reminders' Low Means
    Under threshold, then how many of those a merchant would buy. The window
    is the full picture; the reminders say only what is low or out, in the
    counts sentence below.

    TRANSLATORS: the counts are of Restock List rows ("items"), each short by
    anything from one to a full stack. In SHORT_BUY the first %d is the short
    rows and the second the ones with Buy on. With none to buy, the rest come
    from the bank. SHORT_ITEMS_TITLE titles the line's hover, which lists
    every short item with SHORT_ITEMS_COUNT, { have, keep }, then
    RESTOCKER_REPORT_MORE when the list is longer than it shows.
]]
L["RESTOCKER_SHORT_BUY"] = "Не хватает предметов (%d), купить нужно %d."
L["RESTOCKER_SHORT_ONE_BUY"] = "Не хватает 1 предмета, купить нужно 1."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "Не хватает предметов (%d). Возьмите их из банка."
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] =
	"Не хватает 1 предмета. Возьмите его из банка."
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "Недостающие предметы"
L["RESTOCKER_SHORT_ITEMS_COUNT"] = "%d/%d"

--[[
    The counts sentence every reminder's headline is built on
    (ns.RestockReminderCounts). OUT counts rows the bags hold none of; LOW
    counts rows they hold some of but less than the Low Means Under share of
    their Keep amount (restockLowThreshold). Rows at or above that line are
    never mentioned. Out leads, so an empty slot is the first thing read.

    The plain forms follow RESTOCKER_TOWN_REMINDER on arriving in town; the
    STILL forms stand alone after closing a merchant or the bank, since you
    have just shopped. When both counts are present only the out count takes
    a noun, so OUT_AND_LOW_ONE is "out of 1 item" and the low %d needs none;
    a locale whose grammar wants a noun on both can add one in its own words.
]]
L["RESTOCKER_LOW_ONE"] = "На исходе 1 предмет."
L["RESTOCKER_LOW_MANY"] = "На исходе предметы (%d)."
L["RESTOCKER_OUT_ONE"] = "Закончился 1 предмет."
L["RESTOCKER_OUT_MANY"] = "Закончились предметы (%d)."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "Закончился 1 предмет, и ещё %d на исходе."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "Закончились предметы (%d), и ещё %d на исходе."
L["RESTOCKER_STILL_LOW_ONE"] = "Всё ещё на исходе 1 предмет."
L["RESTOCKER_STILL_LOW_MANY"] = "Всё ещё на исходе предметы (%d)."
L["RESTOCKER_STILL_OUT_ONE"] = "Всё ещё нет 1 предмета."
L["RESTOCKER_STILL_OUT_MANY"] = "Всё ещё нет предметов (%d)."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "Всё ещё нет 1 предмета, и ещё %d на исходе."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "Всё ещё нет предметов (%d), и ещё %d на исходе."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "Ваш список пополнения улучшен."
L["RESTOCKER_UPGRADED_ITEM"] = "%sx%d заменяется на %sx%d."

--[[
    Verbose follow-up line, one per short item: { have, wanted, item link }.
    Shared by all three reminders. Wordless on purpose -- the headline above it
    supplies the context, so there is nothing here to translate. It stays a
    locale key anyway so a locale that needs a different order can reorder it
    (same as RESTOCKER_STUCK_ITEM_FORMAT).
]]
L["RESTOCKER_REMINDER_ITEM"] = "%d/%d %s"

--[[
    Printed after buying at a vendor. Counts restocking orders FILLED -- Restock
    List rows and poison ingredients whose whole requested amount arrived --
    not BuyMerchantItem calls. Forty juice bought in two stacks of twenty is one
    order filled; six of a requested twenty is not one at all, and belongs to
    the partial line below.

    The claim has to be earned: the summary decides filled or partly filled
    once per order, after the buys have landed, from the units that reached
    the bags. What the vendor did not stock is
    deliberately not mentioned here: the mini-map menu's Restocker block owns the
    outstanding state, this line owns the event, and neither repeats the other.
]]
L["RESTOCKER_RESTOCKED_ONE"] = "1 заказ на пополнение выполнен."
L["RESTOCKER_RESTOCKED_MANY"] = "Выполнены заказы на пополнение (%d)."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    sentence rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "1 заказ на пополнение выполнен частично."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] =
	"Частично выполнены заказы на пополнение (%d)."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_SEPARATOR; the second %s is
    what it cost, in gold, silver and copper. "Purchased [Item] x28, [Item] x20
    for 1g 12s 40c."
]]
L["RESTOCKER_PURCHASED"] = "Куплено %s на сумму %s."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] =
	"Сумки заполнились раньше, чем удалось всё купить."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] =
	"Недостаточно золота, чтобы завершить пополнение."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing waits at this merchant: the next merchant visit buys whatever
    fits above the reserve, which is what the second sentence says.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"Покупки остановлены на вашем запасе золота (%s). Остальное будет куплено при следующем визите, если у вас будет лишнее золото."

-- /crs help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

-- Stands for the list name the player types after a /crs profile subcommand.
L["RESTOCKER_HELP_TITLE"] = "Команды списка пополнения"
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[имя]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "Добавляет список с этим именем."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "Удаляет список с этим именем."
L["RESTOCKER_HELP_PROFILE_RENAME"] = "Даёт текущему списку указанное имя."
L["RESTOCKER_HELP_PROFILE_COPY"] =
	"Заменяет текущий список копией списка с этим именем."
L["RESTOCKER_HELP_PROFILE_USE"] =
	"Переключает этого персонажа на список с этим именем."
--[[
    /crs: RESTOCKER_LIST_NOT_FOUND is printed for a name after profile use,
    delete or copy that matches no list (%s, the name typed).
    RESTOCKER_SLASH_UNKNOWN is printed for a word the command doesn't know,
    before the command list (the first %s, the word typed; the second, /crs
    help in blue). Then the profile copy confirm (%s, the list in use, then the
    list copied), the line naming the other characters on the list in use, and
    the confirm's button.
]]
L["RESTOCKER_LIST_NOT_FOUND"] = 'Нет списка пополнения с названием "%s".'
L["RESTOCKER_SLASH_UNKNOWN"] =
	'Неизвестная команда Restocker "%s". Введите %s, чтобы увидеть список.'
L["RESTOCKER_PROFILE_COPY_CONFIRM"] =
	"Заменить всё содержимое списка %s копией списка %s? Это действие нельзя отменить."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "Список %s выбран также у %s."
L["RESTOCKER_REPLACE"] = "Заменить"

--[[
    Starter List pop-up, the staples window: offers staples at login when the
    Restock List is empty, and on demand from the Restock List window's Pick
    Staples button. The staples logic is in
    Features/Restocker/Restocker-Starter-List.lua, the window in
    Options/Options-Starter-List-Popup.lua. The six
    food staples reuse the DIET_ keys above, so each food row carries the
    client's own pet diet name.

    The title is its own, and the call site puts the add-on's full name in
    front of it (ADDON_TITLE // STARTER_POPUP_TITLE): at login this window
    opens with nothing else of the add-on's on screen, so its title bar is
    all that says whose it is.

    The intro is one paragraph: an opening sentence that answers to how the
    window was reached (LOGIN when it opened by itself at login, which checks
    a few staples before it opens; otherwise EMPTY over an empty list and
    STOCKED over one that has items), then HOW, which says what a check
    does. The two are run together with a space at the call site, so each
    has to stand as whole sentences.
    The way back in (COMMAND_HINT) is a second paragraph, shown only when the
    window opened by itself at login; from the Pick Staples button the list it
    names is open right behind it.
]]
L["STARTER_POPUP_TITLE"] = "Припасы"
L["STARTER_POPUP_INTRO_LOGIN"] =
	"Для начала мы отметили несколько припасов для вашего класса."
L["STARTER_POPUP_INTRO_EMPTY"] =
	"Ваш список пополнения пуст, так что давайте добавим несколько предметов для начала."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] =
	"Выберите припасы, которые хотите держать в запасе."
L["STARTER_POPUP_INTRO_HOW"] =
	"Всё, что вы отметите, будет автоматически пополняться при открытии окна торговца или банка. Большинство припасов сами улучшаются по мере роста уровня, так что у вас всегда будет лучшее из доступного."
-- %s is the /crs slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] =
	"Вы всегда можете изменить этот список или добавить предметы позже, введя %s."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "Еда и вода"
L["STARTER_POPUP_FOOD_HEADER"] = "Еда"
L["STARTER_POPUP_AMMO_HEADER"] = "Боеприпасы"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "Пули"
L["STARTER_POPUP_ARROWS"] = "Стрелы"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header opens with the client's name for the class
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "Реагенты и инструменты"
L["STARTER_POPUP_POISONS_HEADER"] = "Яды"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"%s. Добавьте готовый яд в список, и Connoisseur & Restocker будет автоматически покупать ингредиенты у любого торговца, который продаёт их все."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"Добавляет предмет %s в список пополнения, держит в сумках %d шт. и улучшает их по мере роста уровня."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] =
	"Добавляет предмет %s в список пополнения и держит в сумках %d шт."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 стопка"
L["STARTER_POPUP_STACK_MANY"] = "Стопок: %d"
L["STARTER_POPUP_STACKS_DESCRIPTION"] =
	"Сколько стопок держать в запасе, по %d в каждой."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"Сколько держать в запасе, каждый предмет в отдельной ячейке сумки, так как они не складываются в стопки."
L["STARTER_POPUP_DISMISS"] = "Больше не показывать для этого персонажа"
L["STARTER_POPUP_DISMISS_DESCRIPTION"] =
	"Не даёт этим предложениям появляться снова при входе, когда список пополнения пуст."

--[[
    Restock List window UI. The title names what the window holds, after the
    add-on's full name (ADDON_TITLE // RESTOCKER_WINDOW_TITLE); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "Список пополнения"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "Фильтр предметов..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "Очистить"
L["RESTOCKER_ADD_BUTTON"] = "Добавить"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "Выбрать припасы"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"Выберите из припасов для вашего класса и уровня: еда, вода, боеприпасы, яды и реагенты. Отмеченный предмет добавляется в этот список, а при снятии отметки убирается из него."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "Добавить предмет"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"Перетащите предмет из сумок сюда или в любое место этого окна либо введите ID предмета и нажмите Enter."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "Перетащите или введите ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "Лучше введите ID предмета."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "Уже в этом списке."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. NONE is the one
    line the open menu holds when the bags have nothing the list lacks. Title
    case and no terminal punctuation for both, like every menu entry.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "Добавить из сумок"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] =
	"Все предметы из ваших сумок, которых ещё нет в этом списке. Нажмите на предмет, чтобы добавить его."
L["RESTOCKER_ADD_FROM_BAGS_NONE"] = "В сумках нечего добавить"

--[[
    The list bar across the top of the window: the selector, the characters on
    the list, and Manage Lists.

    USED_BY's %s is those characters, the client's own names joined with
    LIST_SEPARATOR, which also joins them in LIST_USED_BY_NOTE, the note under
    each list on the selector's menu, and in the delete confirmation. Each name
    is colored by its class at the call site. Keep USED_BY short: the line
    shares its row with the selector and the Manage Lists button, and
    truncates when it outgrows the space. LIST_USED_BY_COUNT's %d is how many
    characters use the list, on the right of the Manage Lists menu's Delete.
    MANAGE is that button's caption, the title of its tooltip and its menu's
    header.
]]
L["RESTOCKER_PROFILE_LABEL"] = "Список"
L["RESTOCKER_PROFILE_TOOLTIP"] =
	"Нажмите, чтобы переключить этого персонажа на другой список пополнения или создать новый."
L["RESTOCKER_USED_BY"] = "Используют: %s"
L["RESTOCKER_LIST_USED_BY_NOTE"] = "Этот список использует %s."
L["RESTOCKER_LIST_USED_BY_COUNT"] = "Используют: %d"
L["RESTOCKER_MANAGE"] = "Управлять списками"
L["RESTOCKER_MANAGE_TOOLTIP"] =
	"Создайте новый список либо скопируйте, переименуйте или удалите этот."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window. New List is also the
    last entry on the selector's own menu.
]]
L["RESTOCKER_NEW_PROFILE"] = "Новый список"
L["RESTOCKER_MANAGE_COPY"] = "Копировать этот список в новый"
L["RESTOCKER_RENAME_PROFILE"] = "Переименовать этот список"
L["RESTOCKER_MANAGE_DELETE"] = "Удалить этот список"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s (копия)"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "Переименовать"
L["RESTOCKER_RENAME_TOOLTIP"] =
	"Переименовывает этот список для всех персонажей, которые его используют."
--[[
    The delete confirmation, a paragraph per fact, joined with blank lines in
    code: QUESTION, the list's name (colored at the call site), what happens
    next, and FINAL.

    "What happens next" is SHARED followed by SWITCH or LAST, run together as
    one paragraph, so each has to stand as a full sentence. SHARED appears only
    when other characters are on the list; its %s is their names, joined with
    LIST_SEPARATOR, and ONE or MANY follows how many there are.

    SWITCH says where this character lands: %s is the top list in the List
    selector, colored at the call site. LAST stands in for it when the list
    being deleted is the only one, which is the one delete that makes a list.
]]
L["RESTOCKER_DELETE_LIST_QUESTION"] = "Вы уверены, что хотите удалить этот список?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] =
	"%s тоже использует этот список и при входе в игру получит пустой список с тем же именем."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s тоже используют этот список, и каждый при входе в игру получит пустой список с тем же именем."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "Вы переключитесь на список %s."
L["RESTOCKER_DELETE_LIST_LAST"] =
	"Это единственный оставшийся список, поэтому вы начнёте с нового пустого списка."
L["RESTOCKER_DELETE_LIST_FINAL"] = "Это нельзя отменить."
--[[
    The Upgrade toggle. One string serves both the column heading and every
    row's checkbox, so it has to read for a single item and for the whole
    column at once -- which is why it names categories rather than "this item".

    The categories are exactly the ladder kinds in each flavor folder's
    Consumable-Upgrade-Paths-{Game}.lua: food, water, arrow and bullet, poison,
    healing and mana potion, and the class reagents. Naming anything else here
    promises an upgrade that never arrives, since the toggle is disabled on any
    item that is not on a ladder -- which on a real list is most of them.
]]
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "Улучшать по мере роста уровня"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"Позволяет Connoisseur & Restocker заменять еду, воду, боеприпасы, яды, зелья и классовые реагенты на более качественные по мере роста уровня."

--[[
    The band labels drawn over the Bank and Merchant column groups, and the
    Upgrade column's caption. The bands name the place an item moves to or
    from, so the column captions under them can stay one word each.
]]
L["RESTOCKER_ROW_BANK"] = "Банк"
L["RESTOCKER_ROW_MERCHANT"] = "Торговец"
L["RESTOCKER_ROW_UPGRADE"] = "Улучшение"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "Предмет"
L["RESTOCKER_COLUMN_WITHDRAW"] = "Взять"
L["RESTOCKER_COLUMN_DEPOSIT"] = "Сложить"
L["RESTOCKER_COLUMN_REPUTATION"] = "Реп."
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "Норма"

--[[
    A toggle column's heading sets the column for every item shown. HINT closes
    the heading's tooltip; ON and OFF are the two entries of the menu a click on
    the heading opens, and SHOWN sits on the right of each, where %d is how many
    of the items shown the column can be set on. Menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_HINT"] =
	"Нажмите на заголовок, чтобы задать это для всех видимых предметов."
L["RESTOCKER_BULK_ON"] = "Включить"
L["RESTOCKER_BULK_OFF"] = "Отключить"
L["RESTOCKER_BULK_SHOWN"] = "Показано: %d"

L["RESTOCKER_GROUP_OTHER"] = "Прочее"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "Новые"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "Все предметы"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "В этом списке пока ничего нет"
L["RESTOCKER_EMPTY_BODY"] =
	"Выберите припасы, такие как еда, вода или классовые реагенты, либо добавьте что угодно из сумок через меню выше. Предметы из этого списка автоматически пополняются или складываются в банк, так что в ваших сумках всегда порядок."
L["RESTOCKER_EMPTY_DROP_HINT"] =
	"Предмет также можно добавить, перетащив его в любое место этого окна."
L["RESTOCKER_NO_MATCH_FILTER"] = "Ничто в этом списке не подходит под ваш фильтр."
L["RESTOCKER_NO_MATCH_GROUP"] = "В этой категории ничего не осталось."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REPORT_MORE closes the short items tooltip when the list is longer than it
    shows: %d is how many were left out. REMOVED_ITEM's %s is the item's icon and name,
    and UNDO is the button beside it that puts the item back; UNDO_TOOLTIP
    renders in the title slot.
]]
L["RESTOCKER_REPORT_MORE"] = "и ещё %d"
L["RESTOCKER_REMOVED_ITEM"] = "Убран предмет %s."
L["RESTOCKER_UNDO"] = "Отменить"
L["RESTOCKER_UNDO_TOOLTIP"] = "Вернуть этот предмет в список"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "Убрать этот предмет из списка пополнения"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "Это можно отменить внизу окна."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "Норма в сумках"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	'Сколько держать в сумках. Число становится жёлтым, пока в сумках меньше нормы, а норма 0 при включённом "Сложить" отправляет в банк всё.'
L["RESTOCKER_BUY_LABEL"] = "Купить"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "Покупать у торговца"
L["RESTOCKER_BUY_TOOLTIP_BODY"] =
	"Покупает нужное количество у торговца, когда открыто окно торговца."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "Сверх"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "Покупать сверх нормы"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"Выкупает у торговца весь ограниченный запас этого предмета, который он понемногу пополняет, даже сверх вашей нормы."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "Складывать в банк"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	'Складывает лишние предметы в банк, когда он открыт, или все, если в столбце "Норма" указан 0.'
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "Брать из банка"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] =
	"Берёт нужные предметы из банка, когда он открыт."

--[[
    Required-reputation control (per-item vendor gate). DISCOUNT is a standing's
    discount percent, on the right of its row in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "Скидка %d%%"
L["RESTOCKER_REPUTATION_ANY"] = "Любая"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "Требуемая репутация у торговца"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Нажмите, чтобы указать уровень репутации, начиная с которого Connoisseur & Restocker покупает у торговца; репутация также снижает цену (%s 5%%, %s 10%%, %s 15%%, %s 20%%). Прочерк означает покупку у любого торговца."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] =
	'Для этого предмета отключено "Купить", поэтому покупать сверх нормы нечего.'
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] =
	'Для этого предмета отключено "Купить", поэтому репутация не учитывается.'
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] =
	"Для этого предмета нет более качественной замены."
