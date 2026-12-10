local L = LibStub("AceLocale-3.0"):NewLocale("Connoisseur", "esES")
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

L["MACRO_BANDAGE"] = "- Venda"
L["MACRO_EXPLOSIVES"] = "- Explosivos"
L["MACRO_FEED_PET"] = "- Alim. mascota"
L["MACRO_FOOD"] = "- Comida"
L["MACRO_HEALTH_POTION"] = "- Poc. Salud"
L["MACRO_HEALTHSTONE"] = "- Piedra"
L["MACRO_MANA_GEM"] = "- Gema de maná"
L["MACRO_MANA_POTION"] = "- Poc. Maná"
L["MACRO_POISONS"] = "- Venenos"
L["MACRO_SOULSTONE"] = "- Piedra de alma"
L["MACRO_WATER"] = "- Agua"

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

L["DIET_BREAD"] = "Pan"
L["DIET_CHEESE"] = "Queso"
L["DIET_FISH"] = "Pescado"
L["DIET_FRUIT"] = "Fruta"
L["DIET_FUNGUS"] = "Hongo"
L["DIET_MEAT"] = "Carne"

--------------------------------------------------------------------------------
-- Chat Messages
--------------------------------------------------------------------------------

-- { item link, item ID, zone, subzone, map ID, Discord link }
L["MESSAGE_BUG_REPORT"] =
	"¡Parece que has encontrado un error! %s (%s) no se puede usar en %s > %s (%s). Por favor, avísanos para que podamos corregirlo. ¡Gracias! %s"
L["MESSAGE_NO_ITEM"] = "No hay ningún objeto adecuado de tipo %s en tus bolsas."
L["MESSAGE_MACRO_SLOTS_FULL"] =
	"No se pudieron crear algunas macros de Connoisseur & Restocker porque tus espacios para macros están llenos. Libera un espacio borrando macros que ya no uses, o desactiva las macros de Connoisseur & Restocker que no necesites en Opciones > Addons > Connoisseur & Restocker > Macros."
--[[
    Printed once after the add-on creates one or more of its macros, so a new
    player learns they exist. %s is "/m", the game's own macro command, colored
    at the call site. "General" is the macro window's tab for account-wide
    macros; use the client's own name for that tab. The macro names are this
    locale's own MACRO_FOOD and MACRO_WATER values, written exactly as this
    locale ships them.
]]
L["MESSAGE_MACROS_READY"] =
	"Tus macros están listas. Escribe %s, abre la pestaña Macros generales y arrastra - Comida, - Agua y las demás a tus barras de acción."
-- The mini-map menu's Ignore row and its click-to-remove rows. %s is the item's link.
L["MESSAGE_IGNORE_ADDED"] = "%s ya está en la lista de ignorados de este personaje."
L["MESSAGE_IGNORE_REMOVED"] = "%s ya no está en la lista de ignorados de este personaje."
-- %d is how many items Clear Ignore List took off the list: exactly one, or two or more.
L["MESSAGE_IGNORE_CLEARED_ONE"] = "Se ha quitado 1 objeto de la lista de ignorados de este personaje."
L["MESSAGE_IGNORE_CLEARED_MANY"] = "Se han quitado %d objetos de la lista de ignorados de este personaje."

L["CHAT_LOADED"] =
	"Versión %s. Los ajustes (incluida la opción de desactivar este mensaje) están en Opciones > Addons > Connoisseur & Restocker. ¿Te gusta este addon? Cuéntaselo a un amigo, márcalo como favorito en CurseForge o pulsa Star en su página de GitHub. (="

L["CHAT_END_OF_SUPPORT"] =
	"Fin del soporte: este add-on ahora forma parte de Good to Go y esta es su última versión. Instala Good to Go para seguir recibiendo actualizaciones y luego podrás desinstalar Connoisseur & Restocker."

L["CHAT_OPTIONS_IN_COMBAT"] = "Como medida de seguridad, la interfaz de opciones no se puede abrir durante el combate."
L["CHAT_CONSUMABLE_MACRO_TOO_LONG"] =
	'La macro "%s" ocupa %d bytes, más de los %d que admite una macro, así que su última línea queda cortada.'

--------------------------------------------------------------------------------
-- Handover (Handover-Kit's link popup)
--------------------------------------------------------------------------------

L["HANDOVER_TAKEN_OVER"] =
	"{old} ahora forma parte de {new}. Todos tus ajustes se han transferido y {old} se ha desactivado."
L["HANDOVER_DISABLED_AGAIN"] = "{old} ahora forma parte de {new}, así que se ha vuelto a desactivar."
L["HANDOVER_RELOAD"] = "¿Recargar ahora para terminar?"
L["HANDOVER_RELOAD_NOW"] = "Recargar ahora"
L["HANDOVER_LATER"] = "Más tarde"
L["HANDOVER_INSTALL"] = "{old} ahora forma parte de {new}. Instala {new} para seguir recibiendo actualizaciones."
L["HANDOVER_COPY_HINT"] = "Pulsa {keys} para copiar el enlace."
L["HANDOVER_OKAY"] = "Aceptar"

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

L["READINESS_TITLE"] = "Informe de preparación"
-- { clause label, its items }
L["READINESS_CLAUSE_FORMAT"] = "%s %s"
L["READINESS_CLAUSE_SEPARATOR"] = ". "

-- Clause labels, in the order the lines print them.
L["READINESS_MISSING_BUFFS"] = "Beneficios que faltan:"
L["READINESS_EXPIRING"] = "A punto de expirar:"
L["READINESS_MISSING_ITEMS"] = "Objetos que faltan:"
L["READINESS_DAMAGED_GEAR"] = "Equipo dañado:"
L["READINESS_CHARACTER"] = "Personaje:"
L["READINESS_QUESTIONABLE_GEAR"] = "Equipo no apto para combate:"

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
L["READINESS_FLASK"] = "Frasco o 2x elixires"
L["READINESS_PET_FORMAT"] = "%s (mascota)"
L["READINESS_SCROLLS"] = "Pergaminos"
L["READINESS_SOULSTONE"] = "Piedra de alma inactiva"
L["READINESS_HEALTHSTONE"] = "Piedra de salud"
L["READINESS_MANA_GEM"] = "Gema de maná"
L["READINESS_HEALING_POTION"] = "Poción de curación"
L["READINESS_MANA_POTION"] = "Poción de maná"
L["READINESS_BANDAGES"] = "Vendas"
L["READINESS_PVP_ON"] = "JcJ activado"

-- { buff name, whole minutes left }
L["READINESS_TIME_MINUTES"] = "%s %d min"
-- %s is the buff name; used when under a minute is left.
L["READINESS_TIME_EXPIRING"] = "%s menos de 1 min"
-- { dominant talent tree, slash-joined point spread }
L["READINESS_SPECIALIZATION_FORMAT"] = "%s (%s)"
-- Talent points the character has not spent: exactly one, or %d for two or more.
L["READINESS_UNSPENT_TALENTS_ONE"] = "1 punto de talento sin gastar"
L["READINESS_UNSPENT_TALENTS_MANY"] = "%d puntos de talento sin gastar"

--------------------------------------------------------------------------------
-- ConnoisseurTip Messages
--------------------------------------------------------------------------------

-- Printed in chat by macro bodies via /run ConnoisseurTip("key") or ConnoisseurTipIf, and TIP_EMPTY_* via ConnoisseurNoItem. See Features/Macros/Runtime.lua.

L["TIP_PET_NO_FOOD"] = "Actualmente no tienes ninguna comida útil para tu mascota."
-- The four %s are the client's names for Call Pet, Dismiss Pet, Feed Pet and Revive Pet, in that order.
L["TIP_PET_NO_SKILLS_FORMAT"] = "Actualmente no conoces %s, %s, %s o %s."
L["TIP_PET_NO_MEND"] = "Actualmente no conoces Sanar mascota."
L["TIP_NO_HAND_POISON"] = "Te has quedado sin el veneno elegido para esta arma."

-- %s is the localized spell name, resolved at print time.
L["TIP_DONT_KNOW_SPELL"] = "Actualmente no conoces %s."

--[[
    A Mage's Food, Water or Mana Gem macro, or a Warlock's Healthstone or
    Soulstone macro, pressed with none in the bags by a character who knows the
    spell that makes it. { LABEL_* name, MACRO_* name }: "No Water in your
    bags. Right-Click - Water to conjure more." Mages conjure, warlocks create,
    the same verbs as NOTE_CONJURE and NOTE_CREATE.
]]
L["TIP_EMPTY_CONJURE"] = "No tienes %s en las bolsas. Haz clic derecho en %s para conjurar más."
L["TIP_EMPTY_CREATE"] = "No tienes %s en las bolsas. Haz clic derecho en %s para crear una."

--------------------------------------------------------------------------------
-- Mini-map Menu
--------------------------------------------------------------------------------

--[[
    The two Food macro features. Both names fill OPTIONS_MODE_DESCRIPTION's %s.
    In every *_FORMAT key that names the buff, here and below, %s is the
    client's name for "Well Fed".
]]
L["FEATURE_BUFF_FOOD"] = "Comida con beneficio"
L["FEATURE_SCROLL_BUFFS"] = "Beneficios de pergaminos"

--[[
    The mini-map menu's Buff Food & Scrolls block: its title and the line
    under it. Buff Food and Scroll Buffs share one block and one Toggle row,
    which turns both on or off together.
]]
L["MINIMAP_BUFF_FOOD_SCROLLS"] = "Comida con beneficio y pergaminos"
L["MINIMAP_BUFF_FOOD_SCROLLS_DESCRIPTION_FORMAT"] =
	'Usa comida que otorga "%s" y aplica los beneficios de pergaminos que te faltan antes de comer.'

--[[
    The menu's Current Food heading, over the food the button's icon shows;
    with nothing to show, MESSAGE_NO_ITEM takes the item's row.
]]
L["MINIMAP_BEST_FOOD"] = "Comida actual"

-- The Ignore List block's heading, the Ignore row under Current Food, and the row that empties the list.
L["MINIMAP_IGNORE_LIST"] = "Lista de ignorados"
L["MENU_IGNORE"] = "Ignorar"
L["MENU_CLEAR_IGNORE"] = "Borrar lista de ignorados"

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
L["MINIMAP_RESTOCKER_STOCKED"] = "¡Felicidades, lo tienes todo abastecido!"
L["MINIMAP_RESTOCKER_EMPTY"] = "Tu lista está vacía."

--[[
    The Restocker block's line saying what the list is for. "Your list" in the
    description and in MINIMAP_RESTOCKER_EMPTY is this list. MENU_OPTIONS is
    the menu's last row.
]]
L["MENU_RESTOCKER_DESCRIPTION"] = "Compra y guarda en el banco los objetos de tu lista."
L["MENU_OPTIONS"] = "Opciones de C & R"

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
L["NOTE_MACRO_FEED_PET"] = "Macro de Alim. mascota"
L["NOTE_MACRO_FOOD_WATER"] = "Macros de Comida y Agua"
L["NOTE_MACRO_MANA_GEM"] = "Macro de Gema de maná"
L["NOTE_MACRO_HEALTHSTONE"] = "Macro de Piedra"
L["NOTE_MACRO_SOULSTONE"] = "Macro de Piedra de alma"
L["NOTE_MACRO_POISONS"] = "Macro de Venenos"

-- Hunter. NOTE_PET_MEND_CLICK is the click that casts Mend Pet: a Right-Click, or any click during combat.
L["NOTE_PET_CALL_FEED_REVIVE"] = "Llamar, alimentar o revivir"
L["NOTE_PET_MEND_CLICK"] = "Clic derecho o en combate"
L["NOTE_HOLD_SHIFT"] = "Mantén Mayús"
L["NOTE_PET_FORCE_REVIVE"] = "Forzar revivir"
L["NOTE_HOLD_CONTROL"] = "Mantén Ctrl"
L["NOTE_PET_DISMISS"] = "Retirar"

--[[
    Mage and Warlock. The verb tracks the real spell names, which differ by
    class: mages Conjure, warlocks Create. A second Right-Click makes the next
    rank down (NOTE_CONJURE_LOWER_RANK, NOTE_CREATE_LOWER_RANK), since the bags
    hold one of each rank.

    Target downranking is per-macro, not block-wide: it applies only to the
    mage's Food and Water and the warlock's Healthstone, so each line closes
    the group it belongs to. "One" in the warlock's line is a Healthstone.
]]
L["NOTE_CONJURE"] = "Conjurar"
L["NOTE_CREATE"] = "Crear"
L["NOTE_RIGHT_CLICK_AGAIN"] = "Otro clic derecho"
L["NOTE_CONJURE_LOWER_RANK"] = "Conjurar rango inferior"
L["NOTE_CREATE_LOWER_RANK"] = "Crear rango inferior"
L["NOTE_MAGE_TARGET_LEVEL"] = "Selecciona a un jugador de menor nivel para conjurar lo adecuado a su nivel."
L["NOTE_WARLOCK_TARGET_LEVEL"] = "Selecciona a un jugador de menor nivel para crear una adecuada a su nivel."

-- Rogue. What a Left-Click, a Right-Click and a Middle-Click on the Poisons macro do.
L["NOTE_APPLY_OFF_HAND"] = "Aplicar a la mano secundaria"
L["NOTE_APPLY_MAIN_HAND"] = "Aplicar a la mano principal"
L["NOTE_OPEN_POISONS_WINDOW"] = "Abrir la ventana de Venenos"
L["NOTE_POISONS_REPLACED"] = "Reemplaza automáticamente los venenos anteriores."

--------------------------------------------------------------------------------
-- Item Labels
--------------------------------------------------------------------------------

--[[
    One label per macro type, dropped as-is into MESSAGE_NO_ITEM ("No suitable
    %s found...") from ConnoisseurNoItem and the mini-map menu. LABEL_WATER
    is also the staples pop-up's Water checkbox.
]]

L["LABEL_BANDAGE"] = "Venda"
L["LABEL_EXPLOSIVE"] = "Explosivo"
L["LABEL_FOOD"] = "Comida"
L["LABEL_HEALTH_POTION"] = "Poción de salud"
L["LABEL_HEALTHSTONE"] = "Piedra de salud"
L["LABEL_MANA_GEM"] = "Gema de maná"
L["LABEL_MANA_POTION"] = "Poción de maná"
L["LABEL_PET_FOOD"] = "Comida de mascota"
L["LABEL_POISON"] = "Veneno"
L["LABEL_SOULSTONE"] = "Piedra de alma"
L["LABEL_WATER"] = "Agua"

--------------------------------------------------------------------------------
-- UI Labels
--------------------------------------------------------------------------------

-- Generic labels used in the mini-map menu: the Toggle and Open rows, and the clicks the macro notes name.

L["MENU_TOGGLE"] = "Alternar"
L["MENU_OPEN"] = "Abrir"
L["MENU_CLICK_LEFT"] = "Clic izquierdo"
L["MENU_CLICK_RIGHT"] = "Clic derecho"
L["MENU_CLICK_MIDDLE"] = "Clic central"

-- The words on the right of a block's title.
L["MENU_ON"] = "Activado"
L["MENU_OFF"] = "Desactivado"

-- The note after a list cut short at eight rows: %d is how many more there are, so it is never one.
L["MENU_MORE"] = "%d más"

--[[
    More Features, the row that opens the flyout of every feature without a
    block of its own, and its right side: how many of those are off and on,
    side by side, so each count can take its own color.
]]
L["MENU_MORE_FEATURES"] = "Más funciones"
L["MENU_FEATURE_COUNT_ON"] = "%d activadas"
L["MENU_FEATURE_COUNT_OFF"] = "%d desactivadas"

-- The row opening the class's macro notes, in the class color. %s is the client's name for the player's class.
L["MENU_CLASS_MACROS"] = "Macros de %s"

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
L["GROUP_CONTEXT_SOLO"] = "Solo"
L["GROUP_CONTEXT_SOLO_DESCRIPTION"] = "Cuando no estás en un grupo o banda."
L["GROUP_CONTEXT_PARTY"] = "Grupo"
L["GROUP_CONTEXT_PARTY_DESCRIPTION"] = "Cuando estás en un grupo, también en una mazmorra del buscador de grupos."
L["GROUP_CONTEXT_RAID"] = "Banda"
L["GROUP_CONTEXT_RAID_DESCRIPTION"] =
	"Cuando estás en una banda. La banda de un campo de batalla cuenta como Campo de batalla."
L["GROUP_CONTEXT_BATTLEGROUND"] = "Campo de batalla"
L["GROUP_CONTEXT_BATTLEGROUND_DESCRIPTION"] = "Cuando estás en un campo de batalla o una arena, sea cual sea tu grupo."
L["GROUP_CONTEXT_NEVER"] = "Nunca"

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
	'Elige en qué niveles tu macro de Comida ofrece "%s". Escoge cualquier nivel, solo mientras subes de nivel o solo al nivel máximo. Las casillas de abajo eligen en qué grupos.'
L["OPTIONS_MODE_CAPTION"] = "Cuándo usar"
L["OPTIONS_GROUPS_NONE"] = "No hay nada marcado, así que esto nunca se usa."
L["LEVEL_FILTER_ANY"] = "A cualquier nivel"
L["LEVEL_FILTER_LEVELING"] = "Subiendo de nivel"
L["LEVEL_FILTER_MAX_LEVEL"] = "Al nivel máximo"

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
L["INVENTORY_REPORT_TITLE"] = "Informe de inventario"
-- A character's bags, then its bank: "39 Bag, 1 Bank". Each count shows white and the words gray.
L["INVENTORY_REPORT_COUNTS"] = "%s Bolsas, %s Banco"
-- The same row when only one of the two holds some; a place holding none is left out.
L["INVENTORY_REPORT_BAG"] = "%s Bolsas"
L["INVENTORY_REPORT_BANK"] = "%s Banco"
-- The last line's left, in gold: every character on the realm added up, its count white at the right edge.
L["INVENTORY_REPORT_TOTAL"] = "Total"

--------------------------------------------------------------------------------
-- Options Panel
--------------------------------------------------------------------------------

L["OPTIONS_DESCRIPTION"] =
	"Macros que usan automáticamente tu mejor comida, agua, pociones, piedras de salud, vendas, venenos y comida de mascota, además de una lista de reabastecimiento que compra automáticamente tus consumibles, los guarda en el banco y los mejora conforme subes de nivel. Automatización de calidad de vida para un rendimiento máximo."

-- Welcome Message
L["OPTIONS_WELCOME_MESSAGE"] = "Activar mensaje de bienvenida"
L["OPTIONS_WELCOME_MESSAGE_DESCRIPTION"] = "Muestra un mensaje de bienvenida en el chat al iniciar sesión."

-- Minimap Button
L["OPTIONS_MINIMAP_BUTTON"] = "Activar botón del minimapa"
L["OPTIONS_MINIMAP_BUTTON_DESCRIPTION"] = "Muestra el botón del minimapa."

-- Features: each feature's master switch, also on the panel that configures it.
L["OPTIONS_FEATURES_HEADER"] = "Funciones"
L["OPTIONS_MACROS_ENABLE"] = "Activar actualización de macros"
L["OPTIONS_MACROS_ENABLE_DESCRIPTION"] =
	"Mantiene tus macros de Connoisseur & Restocker apuntando a tus mejores objetos conforme cambian tus bolsas. Desactivado, cada macro se queda como estaba la última vez."
L["OPTIONS_RESTOCKER_ENABLE"] = "Activar Restocker"
L["OPTIONS_RESTOCKER_ENABLE_DESCRIPTION"] =
	"Compra y guarda en el banco según tu lista de reabastecimiento, y te avisa cuando te quedas corto. Desactivado, lo apaga todo, incluida la ventana de la lista de reabastecimiento."
-- Mirrors Thanks for the Buff's OPTIONS_FEATURES_NOTE.
L["OPTIONS_FEATURES_NOTE"] =
	'Los cambios que llegan con WoW Forever podrían llevarnos a reestructurar "Connoisseur & Restocker". Ya hay bastante posible solapamiento con nuestro otro addon, "Thanks for the Buff", así que algunas cosas podrían cambiar de sitio, o todo podría unirse en un addon más grande, quizá "Buttons, Buffs, & Bags". Danos tu opinión en Discord, CurseForge o GitHub. ¡Gracias!'

-- The label before a panel's Example line, which shows a chat print as it will arrive.
L["SAMPLE_EXAMPLE"] = "Ejemplo: %s"

--[[
    /Commands. Both halves of each line are locale keys: the literal, which
    stays identical in every locale since a slash command has nothing to
    translate, and its description.
]]
L["OPTIONS_COMMANDS_HEADER"] = "/Commands"
L["OPTIONS_COMMAND"] = "/foodie"
L["OPTIONS_COMMAND_DESCRIPTION"] = "Abre la interfaz de opciones de este addon."
L["RESTOCKER_COMMAND"] = "/crs"
L["RESTOCKER_COMMAND_DESCRIPTION"] = "Abre tu lista de reabastecimiento."

-- Options: Feedback & Support Panel
L["OPTIONS_LEVEL_UP_TITLE"] = "Ayuda a Connoisseur & Restocker a subir de nivel"
L["OPTIONS_LEVEL_UP_INTRO"] =
	"Este addon lo han creado jugadores que aman este juego y quieren que sea lo más divertido posible para todos. Nunca pediremos donaciones. La verdadera satisfacción es saber que nuestro trabajo hace que el juego sea un poco mejor para ti. Si es así, ¡nos encantaría saberlo!"
L["OPTIONS_LEVEL_UP_WAYS"] = "Estas son algunas formas en que puedes ayudarnos a llegar a más jugadores."
L["OPTIONS_LEVEL_UP_FEEDBACK"] =
	"• Comparte tu opinión: ¿Has encontrado un error o tienes una idea? Dínoslo en Discord. Tus comentarios nos ayudan a mejorar el addon, y las pull requests siempre son bienvenidas."
L["OPTIONS_LEVEL_UP_FRIEND"] =
	"• Cuéntaselo a un amigo: ¿Conoces a alguien a quien le podría gustar este addon? Háblale de él. El boca a boca ayuda a que más jugadores descubran grandes addons."
L["OPTIONS_LEVEL_UP_CURSEFORGE"] =
	"• Favorito en CurseForge: Abre el enlace de CurseForge de abajo, inicia sesión y haz clic en la estrella bajo el botón Download. Los favoritos ayudan a que más jugadores descubran el addon."
L["OPTIONS_LEVEL_UP_GITHUB"] =
	"• Star en GitHub: Abre el enlace de GitHub de abajo, inicia sesión y haz clic en Star, arriba a la derecha. Las estrellas ayudan al proyecto a optar a más herramientas gratuitas para desarrolladores."
L["OPTIONS_LEVEL_UP_THANKS"] = "¡Gracias por elegir Connoisseur & Restocker!"

L["OPTIONS_FEEDBACK"] = "Comentarios y soporte"
L["OPTIONS_FEEDBACK_LINKS_HEADER"] = "Enlaces de comentarios y soporte"
L["OPTIONS_CURSEFORGE"] = "CurseForge"
L["OPTIONS_GITHUB"] = "GitHub"
L["OPTIONS_DISCORD"] = "Discord"
L["OPTIONS_WAGO"] = "Wago"
L["OPTIONS_COPY_LINK"] = "Para copiar un enlace, haz clic en su casilla y pulsa Ctrl+A y Ctrl+C."
L["OPTIONS_VERSION"] = "Versión %s"

--[[
    Macros panel. TAB_MACROS is the panel's label in the settings tree and the
    title on the page; OPTIONS_MACROS_DESCRIPTION is the intro beneath it, which
    orients the player to the page's two halves -- which macros exist, then how
    each one behaves. The Which Macros to Create header below titles the first
    section, after the page's two headerless toggles, Enable Macro Updates and
    Macro Names on Buttons.
]]
L["TAB_MACROS"] = "Macros"
L["OPTIONS_MACROS_DESCRIPTION"] =
	"Connoisseur & Restocker crea una macro por consumible y la mantiene al día conforme cambian tus bolsas, de modo que el botón de tu barra siempre busca el mejor objeto que llevas encima. Elige abajo qué macros crear y luego ajusta cómo elige su objeto cada una."

-- Macro Names on Buttons
L["OPTIONS_MACRO_NAMES"] = "Activar nombres de macro en los botones"
L["OPTIONS_MACRO_NAMES_DESCRIPTION"] =
	"Muestra el nombre de la macro en los botones de tu barra de acción, un texto que Connoisseur & Restocker oculta por defecto."

--[[
    Which Macros to Create. "General" in the description is the Macros
    window's tab for account-wide macros; use the client's own name for it. The
    button under the checkboxes opens that window.
]]
L["OPTIONS_MACROS_TO_CREATE_HEADER"] = "Qué macros crear"
L["OPTIONS_ENABLE_MACROS_DESCRIPTION"] =
	"Elige qué macros crea y mantiene Connoisseur & Restocker. Al desactivar una, también se elimina. Están en la pestaña Macros generales de la ventana de macros, listas para arrastrarlas a tus barras de acción."
L["OPTIONS_OPEN_MACRO_WINDOW"] = "Abrir ventana de macros"
L["OPTIONS_OPEN_MACRO_WINDOW_DESCRIPTION"] =
	"Abre la ventana de macros del juego en su pestaña Macros generales, donde están estas macros."
--[[
    Hover text on each Which Macros to Create toggle, whose own label names
    the macro. It says "this macro" because a LABEL_* is not every macro's
    name: Feed Pet's label is Pet Food.
]]
L["OPTIONS_MACRO_TOGGLE_DESCRIPTION"] = "Crea y mantiene esta macro, y la elimina al desmarcar la casilla."

--[[
    Food & Water: Prioritize Buff Food, Enable Scroll Buffs, Use Conjured
    Food & Water First, and Use Restock List Food & Water Last, in page
    order. One description serves all four, so each option's hover text says
    what it does.
]]
L["OPTIONS_FOOD_WATER_HEADER"] = "Comida y agua"
L["OPTIONS_FOOD_WATER_DESCRIPTION"] =
	"Tus macros de Comida y Agua usan la mejor comida y bebida de tus bolsas. Estas opciones pueden poner primero la comida con beneficio, los pergaminos o la comida y el agua mágicas, y al final la comida y el agua de la lista de reabastecimiento."

--[[
    Buff Food, the first option under Food & Water. Its hover text carries the
    arena exception, which the mini-map menu's shared Buff Food & Scrolls
    line has no room for.
]]
L["OPTIONS_BUFF_FOOD"] = "Priorizar comida con beneficio"
L["OPTIONS_BUFF_FOOD_DESCRIPTION_FORMAT"] =
	'Prioriza la comida que otorga el beneficio "%s" cuando te falta, excepto en las Arenas.'

-- Scroll Buffs, the second option under Food & Water.
L["OPTIONS_USE_SCROLLS"] = "Activar beneficios de pergaminos"
L["OPTIONS_USE_SCROLLS_DESCRIPTION"] =
	"Tu macro de Comida aplica los pergaminos que faltan con la primera pulsación y come con la siguiente; omite los pergaminos si seleccionas a un jugador amistoso o estás en una Arena."
L["OPTIONS_SCROLL_TYPES"] = "Incluir tipos de pergaminos en la comprobación"
-- The other five scroll types are labeled with the client's stat names (SPELL_STAT1_NAME to SPELL_STAT5_NAME); Protection has none.
L["OPTIONS_SCROLL_PROTECTION"] = "Protección"
-- Hover text on each scroll type and pet food type; %s is the scroll type's label or the pet food's item name.
L["OPTIONS_BUFF_TYPE_DESCRIPTION"] = "Incluye %s al comprobar los beneficios que faltan."

-- Use Conjured Food & Water First, the third option under Food & Water.
L["OPTIONS_CONJURED_FIRST"] = "Usar primero la comida y el agua mágicas"
L["OPTIONS_CONJURED_FIRST_DESCRIPTION"] =
	'Tus macros de Comida y Agua usan la comida y el agua mágicas antes que cualquier otra cosa, aunque algo de tus bolsas restaure más, ya que no cuestan nada y desaparecen poco después de cerrar sesión. La comida con beneficio sigue yendo primero mientras "Priorizar comida con beneficio" esté activado.'
L["OPTIONS_CONJURED_FIRST_MODE_DESCRIPTION"] =
	"Elige en qué niveles la comida y el agua mágicas van primero. Escoge cualquier nivel, solo mientras subes de nivel o solo al nivel máximo. Las casillas de abajo eligen en qué grupos."

-- Use Restock List Food & Water Last, the fourth option under Food & Water.
L["OPTIONS_RESTOCK_LAST"] = "Usar al final la comida y el agua de la lista de reabastecimiento"
L["OPTIONS_RESTOCK_LAST_DESCRIPTION"] =
	"Entre dos comidas o bebidas que restauran la misma cantidad, tus macros de Comida y Agua usan la que no está en tu lista de reabastecimiento, y guardan para más tarde lo que tu lista compra."

-- Potions & Healthstones
L["OPTIONS_POTIONS_HEADER"] = "Pociones y Piedras de salud"
L["OPTIONS_POTIONS_DESCRIPTION"] =
	"Las macros no pueden cambiar durante el combate (es una restricción de Blizzard), por lo que cada macro de Poción y Piedra de salud se crea previamente con tu mejor objeto más hasta dos alternativas. En combates largos, el icono y la descripción pueden quedar obsoletos y mostrar un objeto equivocado, pero al hacer clic en la macro siempre se usará el mejor objeto que realmente tengas en tus bolsas."
L["OPTIONS_POTIONS_USE_FOOD_AND_WATER"] = "Usar comida y agua en las macros de Poción fuera de combate"
L["OPTIONS_POTIONS_USE_FOOD_AND_WATER_DESCRIPTION"] =
	"Fuera de combate, tu macro de Poción de salud come tu mejor comida y tu macro de Poción de maná bebe tu mejor agua. En combate, usan tus pociones como siempre. Los pergaminos, la comida de mascota y los hechizos de conjuración siguen en las macros de Comida y Agua."
L["OPTIONS_COMBINE_HEALTHSTONES"] = "Combinar Piedras de salud en la macro de Poción de salud"
L["OPTIONS_COMBINE_HEALTHSTONES_DESCRIPTION"] =
	"Añade tu mejor Piedra de salud al final de la macro de Poción de salud, para que al presionar una vez se use una poción y una Piedra de salud."

-- Mana Gems & Runes
L["OPTIONS_MANA_GEMS_HEADER"] = "Gemas de maná y runas"
-- In both Mana Gem texts the two %s are the client's names for Demonic Rune and Dark Rune, in that order, each with its icon.
L["OPTIONS_MANA_GEMS_DESCRIPTION_FORMAT"] =
	"%s, %s y algunos otros objetos de maná comparten tiempo de reutilización con las Gemas de maná. Las runas cuestan salud al usarlas, así que la macro de Gema de maná los deja fuera a todos a menos que los añadas."
L["OPTIONS_INCLUDE_MANA_RUNES"] = "Añadir runas y otros objetos de maná a la macro de Gema de maná"
L["OPTIONS_INCLUDE_MANA_RUNES_DESCRIPTION_FORMAT"] =
	"Clasifica %s, %s y cualquier otro objeto de maná que comparta tiempo de reutilización con las Gemas de maná, junto a tus gemas, para que la macro de Gema de maná use uno de ellos cuando sea tu mejor opción o cuando te quedes sin gemas."

-- Buff Re-Application
L["OPTIONS_REAPPLY_HEADER"] = "Renovación de beneficios"
L["OPTIONS_REAPPLY_SECTION_DESCRIPTION"] =
	"Las macros no pueden cambiar durante el combate, así que si un beneficio expira en pleno combate, seguirás sin él hasta que el combate termine."
L["OPTIONS_REAPPLY"] = "Renovar beneficios a punto de expirar"
L["OPTIONS_REAPPLY_DESCRIPTION"] =
	"Considera expirados Comida con beneficio, Beneficios de pergaminos y Beneficios de comida de mascota cuando les quede menos tiempo que tu umbral, para que tus macros ofrezcan uno nuevo antes del combate."
--[[
    Threshold dropdown, beside the Re-Apply toggle. It has no caption, so the
    values carry the "when" themselves.
]]
L["OPTIONS_REAPPLY_THRESHOLD_DESCRIPTION"] =
	"Define cuánto puede acercarse un beneficio a expirar antes de que tus macros ofrezcan uno nuevo."
L["REAPPLY_THRESHOLD_ONE"] = "Cuando quede < 1 minuto"
L["REAPPLY_THRESHOLD_MANY"] = "Cuando queden < %d minutos"

-- Pet Food Buffs
L["OPTIONS_PET_HEADER"] = "Beneficios de comida de mascota"
L["OPTIONS_PET_SECTION_DESCRIPTION_FORMAT"] = 'Algunas comidas dan a tu mascota su propio beneficio "%s".'
L["OPTIONS_USE_PET_BUFFS"] = "Usar beneficios de comida de mascota"
L["OPTIONS_USE_PET_BUFFS_DESCRIPTION_FORMAT"] =
	'Añade comida de mascota a tu macro de Comida cuando a tu mascota le falta el beneficio "%s", excepto en las Arenas.'
-- The pet food toggles under this heading carry the client's own item names, so they have no keys here.
L["OPTIONS_PET_BUFF_TYPES"] = "Incluir tipos de comida de mascota en la comprobación"
-- Avoid Crafting Reagents, in the Pet Food section (WoW Forever). The format's %s are the client's names for Big Bear Meat, then Oily Blackmouth; the plain line shows until they load.
L["OPTIONS_PET_FOOD_AVOID_REAGENTS"] = "Evitar componentes de profesión"
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION"] =
	"Alimentar mascota omite la carne y el pescado que se usan en cocina o en profesiones."
L["OPTIONS_PET_FOOD_AVOID_REAGENTS_DESCRIPTION_FORMAT"] =
	"Alimentar mascota omite la carne y el pescado que se usan en cocina o en profesiones, como %s y %s."

-- Explosives
L["OPTIONS_EXPLOSIVES_HEADER"] = "Explosivos"
L["OPTIONS_EXPLOSIVES_DESCRIPTION"] =
	"La opción @player omite la retícula de selección y detona el explosivo justo a tus pies. Ideal cuando tu objetivo está a distancia cuerpo a cuerpo. Tu otro clic lanza el explosivo como siempre."
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT"] = "Asignación de clics"
L["OPTIONS_EXPLOSIVES_CLICK_LAYOUT_DESCRIPTION"] = "Elige qué clic lanza el explosivo y cuál lo detona a tus pies."
-- Each layout names its Left-Click alone: Right-Click always does the other, and the short value fits the standard dropdown.
L["EXPLOSIVES_MODE_ATPLAYER"] = "Clic izquierdo @player"
L["EXPLOSIVES_MODE_TOSS"] = "Clic izquierdo Lanzar"

--[[
    Class & Race panel (Options-Class-Race.lua), nested under Macros. TAB_CLASS_RACE
    is its label in the settings tree and the title on the page;
    OPTIONS_CLASS_RACE_DESCRIPTION is the intro beneath it.
]]
L["TAB_CLASS_RACE"] = "Clase y raza"
L["OPTIONS_CLASS_RACE_DESCRIPTION"] =
	"Estas opciones ajustan tus macros para una clase o raza concreta. Todas las secciones se muestran en todos los personajes."

-- The class and race sections' headers; %s is the client's name for the class or race, or OPTIONS_FORSAKEN_HEADER.
L["OPTIONS_CLASS_HEADER_FORMAT"] = "Opciones de clase: %s"
L["OPTIONS_RACE_HEADER_FORMAT"] = "Opciones raciales: %s"

-- Druids
L["OPTIONS_DRUID_DESCRIPTION"] =
	"Necesita el addon DruidMacroHelper. Si está activado, tus macros de Poción de salud, Poción de maná y Piedra de salud te sacan de la forma, usan el objeto y te devuelven a Forma de oso o Forma felina, la que elijas junto a la casilla."
L["OPTIONS_DRUID_MACRO_HELPER"] = "Activar integración con DruidMacroHelper"
L["OPTIONS_DRUID_MACRO_HELPER_DESCRIPTION"] =
	"Crea macros de cambio de forma para pociones de salud, pociones de maná y piedras de salud usando DruidMacroHelper (/dmh)."
--[[
    Return-form dropdown, beside the DruidMacroHelper toggle. The macro
    powershifts out of form, uses the consumable, then returns to this one, so
    the values name that return, which is why the dropdown needs no caption.
]]
L["OPTIONS_DRUID_RETURN_FORM_DESCRIPTION"] =
	"Elige la forma a la que te devuelven tus macros de cambio de forma después de usar el objeto."
L["DRUID_FORM_BEAR"] = "Volver a Oso"
L["DRUID_FORM_CAT"] = "Volver a Gato"

-- Rogues
L["OPTIONS_POISONS_DESCRIPTION"] =
	"Mantiene la macro de Venenos cargada con el mejor rango utilizable de cada tipo de veneno. Clic izquierdo aplica a tu mano secundaria, clic derecho a tu mano principal, y los venenos existentes se reemplazan automáticamente."
L["OPTIONS_POISON_MAIN_HAND"] = "Tipo de veneno de mano principal"
L["OPTIONS_POISON_OFF_HAND"] = "Tipo de veneno de mano secundaria"
L["OPTIONS_POISON_MAIN_HAND_DESCRIPTION"] =
	"Elige el veneno que tu macro de Venenos aplica a tu mano principal con clic derecho."
L["OPTIONS_POISON_OFF_HAND_DESCRIPTION"] =
	"Elige el veneno que tu macro de Venenos aplica a tu mano secundaria con clic izquierdo."
--[[
    Shared by the Rogue (Stealth) and Night Elf (Shadowmeld) eating toggles.
    In both hover texts %s is the client's name for the spell the macro
    appends.
]]
L["OPTIONS_STEALTH_EATING"] = "Activar sigilo al comer"
L["OPTIONS_STEALTH_EATING_SPELL_DESCRIPTION"] = "Añade %s a tu macro de Comida para entrar en sigilo mientras comes."

-- Night Elves
L["OPTIONS_STEALTH_DRINKING"] = "Activar sigilo al beber"
L["OPTIONS_STEALTH_DRINKING_SPELL_DESCRIPTION"] = "Añade %s a tu macro de Agua para entrar en sigilo mientras bebes."
L["OPTIONS_STEALTH_PICK_ONE"] =
	"Consejo experto: Elige uno. Puedes comer y beber a la vez, pero comer o beber después de entrar en sigilo lo romperá."

--[[
    Forsaken. Headed with our own word, the race's lore name, since the client
    names it Undead; in the five texts after the header, %s is the client's
    name for Cannibalize. Drinking shows only where Cannibalize restores mana.
]]
L["OPTIONS_FORSAKEN_HEADER"] = "Renegados"
L["OPTIONS_CANNIBALIZE_DESCRIPTION"] =
	"Selecciona como objetivo a un humanoide o no-muerto que hayas matado y tu macro lanzará %s mientras el hechizo esté listo, ahorrando tu comida y bebida. Si no puede (el cadáver está fuera de alcance o el hechizo está en reutilización), come o bebe como siempre."
L["OPTIONS_CANNIBALIZE_EATING"] = "Usar %s en lugar de comer"
L["OPTIONS_CANNIBALIZE_EATING_DESCRIPTION"] =
	"Mientras tu objetivo sea un cadáver en el que funcione %s y el hechizo esté listo, tu macro de Comida lo lanza en lugar de comer. Si no, come como siempre. Los pergaminos y la comida con beneficio siguen teniendo prioridad."
L["OPTIONS_CANNIBALIZE_DRINKING"] = "Usar %s en lugar de beber"
L["OPTIONS_CANNIBALIZE_DRINKING_DESCRIPTION"] =
	"Mientras tu objetivo sea un cadáver en el que funcione %s y el hechizo esté listo, tu macro de Agua lo lanza en lugar de beber. Si no, bebe como siempre. Las bebidas con beneficio siguen teniendo prioridad."

--[[
    Trolls, headed with the client's name for the race. In the five texts
    below, %s is the client's name for Rapid Regeneration. WoW Forever only.
]]
L["OPTIONS_RAPID_REGENERATION_DESCRIPTION"] =
	"%s te cura incluso en combate, donde no puedes comer. Tu macro de Comida puede lanzarlo en combate y tu macro de Venda fuera de él, y así ahorras vendas."
L["OPTIONS_RAPID_REGENERATION_EATING"] = "Usar %s en lugar de comer en combate"
L["OPTIONS_RAPID_REGENERATION_EATING_DESCRIPTION"] =
	"En combate, donde no puedes comer, tu macro de Comida lanza %s en su lugar. Fuera de combate come como siempre."
L["OPTIONS_RAPID_REGENERATION_BANDAGE"] = "Usar %s en lugar de vendarte fuera de combate"
L["OPTIONS_RAPID_REGENERATION_BANDAGE_DESCRIPTION"] =
	"Fuera de combate, mientras %s esté disponible, tu macro de Venda lo lanza en su lugar y así ahorras vendas. En reutilización, o en combate, se venda como siempre."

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
L["TAB_IGNORE_LIST"] = "Lista de ignorados"
L["OPTIONS_IGNORE_LIST_DESCRIPTION"] =
	"Ninguna macro elige nunca los objetos ignorados. Comida, agua, pociones, lo que sea. La lista Global se aplica a todos los personajes; la de un personaje, solo a ese."
L["OPTIONS_IGNORE_GLOBAL"] = "Global"
L["OPTIONS_IGNORE_PROMOTE_DESCRIPTION"] =
	"Mueve este objeto a la lista Global, para que se ignore en todos los personajes."
L["OPTIONS_IGNORE_ADD_FROM_BAGS"] = "Añadir desde las bolsas"
L["OPTIONS_IGNORE_ADD_FROM_BAGS_DESCRIPTION"] =
	"Elige cualquier cosa que lleves. Las bolsas se cierran al abrir la interfaz de opciones, así que esto sustituye a arrastrar un objeto hasta aquí."
L["OPTIONS_IGNORE_ADD_ID"] = "Añadir por ID de objeto"
L["OPTIONS_IGNORE_ADD_ID_DESCRIPTION"] =
	"Escribe un ID de objeto, o haz Mayús + Clic izquierdo en un enlace de objeto del chat mientras este campo está activo."
L["OPTIONS_IGNORE_ADD_ID_INVALID"] =
	"Escribe un ID de objeto, o haz Mayús + Clic izquierdo en un enlace de objeto del chat."
L["OPTIONS_IGNORE_REMOVE"] = "Quitar"
L["OPTIONS_IGNORE_EMPTY"] = "Esta lista está vacía."
L["OPTIONS_IGNORE_CLEAR"] = "Vaciar lista"
L["OPTIONS_IGNORE_CLEAR_DESCRIPTION"] =
	"Quita todos los objetos de esta lista. Un personaje con la lista vacía desaparece de la lista de la izquierda, salvo que sea el que estás jugando."
L["OPTIONS_IGNORE_CLEAR_CONFIRM"] = "¿Quitar todos los objetos de esta lista? No se puede deshacer."
-- %d is the item ID, shown while the client is still resolving the item.
L["LOADING_ITEM"] = "Cargando ID: %d"
-- %d is how many of an item the bags hold, after its name on a menu's item row.
L["ITEM_QUANTITY"] = "x%d"

--[[
    Restocker options panel. The tree label stays "Restocker" in every locale:
    it is the feature's proper name, so there is nothing in it to translate.
]]
L["TAB_RESTOCKER"] = "Restocker"
L["OPTIONS_RESTOCKER_DESCRIPTION"] =
	"Mantiene tus bolsas abastecidas según tu lista de reabastecimiento, comprando a los mercaderes y moviendo objetos desde y hacia el banco automáticamente. Escribe %s para abrir la lista."
L["OPTIONS_RESTOCKER_OPEN_BANK"] = "Abrir en el banco"
L["OPTIONS_RESTOCKER_OPEN_BANK_DESCRIPTION"] = "Abre tu lista de reabastecimiento al visitar el banco."
L["OPTIONS_RESTOCKER_OPEN_MERCHANT"] = "Abrir con el mercader"
L["OPTIONS_RESTOCKER_OPEN_MERCHANT_DESCRIPTION"] = "Abre tu lista de reabastecimiento al visitar a un mercader."
-- Restock List Position: a Reset row on the Restocker page; the button puts the window back where it first appears.
L["RESTOCKER_RESET_LIST_POSITION"] = "Posición de la lista de reabastecimiento"
L["OPTIONS_RESET"] = "Restablecer"
L["OPTIONS_RESET_POSITION_DESCRIPTION"] = "Devuelve la ventana a donde aparece al principio."
-- The header over the three reminder rows below, which follow the Staples Pop-Up and Gold Reserve rows on the page.
L["OPTIONS_RESTOCKER_REMINDERS_HEADER"] = "Recordatorios"
-- Low Means Under, the dropdown above the three reminders: the share of a row's Keep amount below which they call it low. Its values are percentages, written the same in every locale.
L["OPTIONS_RESTOCKER_LOW_THRESHOLD"] = "Poco significa menos del"
L["OPTIONS_RESTOCKER_LOW_THRESHOLD_DESCRIPTION"] =
	"Un objeto cuenta como poco cuando tienes menos de esta parte de lo que pide tu lista de reabastecimiento, y como agotado cuando no tienes ninguno. Por encima, no se menciona."
L["OPTIONS_RESTOCKER_REMIND"] = "Activar recordatorios de reabastecimiento en la ciudad"
L["OPTIONS_RESTOCKER_REMIND_DESCRIPTION"] =
	"Muestra un recordatorio en el chat cuando a tu lista de reabastecimiento le falta algo y llegas a una posada o una ciudad, o ya estás en una al iniciar sesión."
L["OPTIONS_RESTOCKER_MERCHANT_REMIND"] = "Activar recordatorios de reabastecimiento en el mercader"
L["OPTIONS_RESTOCKER_MERCHANT_REMIND_DESCRIPTION"] =
	"Informa de cualquier pedido de reabastecimiento pendiente al cerrar la ventana de un mercader."
L["OPTIONS_RESTOCKER_BANK_REMIND"] = "Activar recordatorios de reabastecimiento en el banco"
L["OPTIONS_RESTOCKER_BANK_REMIND_DESCRIPTION"] =
	"Informa de cualquier pedido de reabastecimiento pendiente al cerrar el banco."

--[[
    The Gold Reserve: the floor the merchant restock never spends below. The
    dropdown beside it writes each amount as a number and the gold coin, so
    its values have no strings; AMOUNT_DESCRIPTION is its hover text.
]]
L["OPTIONS_RESTOCKER_GOLD_RESERVE"] = "Activar reserva de oro"
L["OPTIONS_RESTOCKER_GOLD_RESERVE_DESCRIPTION"] = "El reabastecimiento nunca gasta el oro que apartes aquí."
L["OPTIONS_RESTOCKER_GOLD_RESERVE_AMOUNT_DESCRIPTION"] = "Establece cuánto oro te deja siempre el reabastecimiento."

--[[
    The staples pop-up (STARTER_POPUP_TITLE below). This toggle and the
    pop-up's own "Don't Show This Again" box are the same per-character choice
    read from opposite ends, which is why one ships on and the other off: a
    settings row reads naturally as "enable", a dismissal reads naturally as
    "stop".
]]
L["OPTIONS_RESTOCKER_STARTER_LIST"] =
	"Activar la ventana emergente de básicos cuando la lista de reabastecimiento esté vacía"
L["OPTIONS_RESTOCKER_STARTER_LIST_DESCRIPTION"] =
	"Ofrece los básicos de tu clase al iniciar sesión siempre que la lista de reabastecimiento de este personaje esté vacía."

--[[
    How much each reminder says. Simple is the headline alone; Verbose adds a
    line per item, showing how many you have against how many you want.

    One word each, deliberately: they sit in the dropdown beside each reminder,
    which has no caption, and read there as how much it says.
]]
L["OPTIONS_RESTOCKER_REMIND_MODE_DESCRIPTION"] =
	"Elige si el recordatorio es una sola línea o añade una línea por cada objeto que te falta."
L["OPTIONS_RESTOCKER_MODE_SIMPLE"] = "Simple"
L["OPTIONS_RESTOCKER_MODE_VERBOSE"] = "Detallado"

L["OPTIONS_RESTOCKER_REMIND_SOUND"] = "Reproducir sonido"
L["OPTIONS_RESTOCKER_REMIND_SOUND_DESCRIPTION"] =
	"Reproduce un aviso junto al recordatorio, para cuando el chat está muy movido."
L["OPTIONS_RESTOCKER_SOUND_PREVIEW"] = "Haz clic para oír el aviso."

L["OPTIONS_RESTOCKER_WINDOW_HEADER"] = "Ventana de la lista de reabastecimiento"
L["OPTIONS_RESTOCKER_WINDOW_DESCRIPTION"] = "Elige cuándo se abre sola tu lista de reabastecimiento."

--[[
    The Inventory Report's switch, under a header that is the report's own
    title (INVENTORY_REPORT_TITLE, in the Inventory Report section above).
]]
L["OPTIONS_INVENTORY_REPORT_SECTION_DESCRIPTION"] =
	"Muestra en la descripción de un objeto cuántas unidades tienes entre todos tus personajes de este reino."
L["OPTIONS_INVENTORY_REPORT"] = "Activar el informe de inventario en las descripciones de objetos"
L["OPTIONS_INVENTORY_REPORT_DESCRIPTION"] =
	"Añade a la descripción de un objeto cuántas unidades tienes en tus bolsas, en tu banco y en tus otros personajes. Desactívalo si otro addon ya muestra estos recuentos."

--[[
    Recorded Characters: under the switch, each other character on this realm
    the Inventory Report holds, with a remove icon whose hover text is
    INVENTORY_REPORT_FORGET_CHARACTER. Its confirm's %s is the character's
    name in its class color.
]]
L["INVENTORY_REPORT_RECORDED_CHARACTERS_HEADER"] = "Personajes registrados"
L["INVENTORY_REPORT_FORGET_CHARACTER"] = "Olvidar"
L["INVENTORY_REPORT_FORGET_CHARACTER_CONFIRM"] =
	"¿Olvidar a %s? Sus bolsas y su banco desaparecen de la descripción de todos los objetos, y se borra su elección de lista de reabastecimiento. Al iniciar sesión con ese personaje se vuelve a registrar."

--[[
    Praise for the adopted Restocker code. The three names are proper nouns and
    stay as written in every locale; the sentences around them translate.
]]
L["OPTIONS_RESTOCKER_PRAISE_HEADER"] = "Agradecimientos"
L["OPTIONS_RESTOCKER_PRAISE"] =
	"Siempre me ha encantado Restocker, y agradezco la oportunidad de que siga vivo dentro de Connoisseur & Restocker. Muchísimas gracias a ChiliFajita, que escribió el Auto Restocker original, y a kvakvs y guardycmw, que lo mantuvieron con vida a lo largo de Classic y Mists of Pandaria."

-- Readiness Report
L["TAB_READINESS_REPORT"] = "Informe de preparación"
L["OPTIONS_READINESS_ENABLE"] = "Activar el informe de preparación al comprobar quiénes están listos"
L["OPTIONS_READINESS_ENABLE_DESCRIPTION"] =
	"Activa el informe de preparación para todos los personajes de esta cuenta."
--[[
    Says what the report does AND that it stays quiet, because the quiet is the
    feature: a player who turns this on and sees nothing for three pulls has to
    know that is the report working rather than the report broken.
]]
L["OPTIONS_READINESS_DESCRIPTION"] =
	"Cuando empieza una comprobación de quiénes están listos, muestra una lista privada de lo que aún falta por arreglar, y no dice nada en absoluto si estás preparado."

--[[
    The reset button under the master toggle. It needs a control of its own
    because these settings are account-wide: the stock Reset Profile reaches
    only the active profile, so nothing else on any panel can return them to
    their defaults.

    The report's own on/off switch is left as it is, so resetting never
    empties the page, and the button grays out while every setting is at its
    default.
]]
L["OPTIONS_READINESS_RESET"] = "Restablecer ajustes del informe de preparación"
L["OPTIONS_READINESS_RESET_DESCRIPTION"] =
	"Restablece a sus valores por defecto todas las casillas y ambos umbrales de esta página."
L["OPTIONS_READINESS_RESET_CONFIRM"] =
	"¿Restablecer todos los ajustes del informe de preparación a sus valores por defecto?"

--[[
    The three sections, each a real header over the switches it covers. They
    name what the line is called in chat, so the panel and the report read as
    the same feature.
]]
L["OPTIONS_READINESS_BUFFS_HEADER"] = "Beneficios que faltan"
L["OPTIONS_READINESS_ITEMS_HEADER"] = "Objetos que faltan"
L["OPTIONS_READINESS_CHARACTER_HEADER"] = "Personaje"
-- The summary line under each of the Readiness Report's three headers.
L["OPTIONS_READINESS_BUFFS_SUMMARY"] = "Beneficios que deberías tener antes del combate."
L["OPTIONS_READINESS_ITEMS_SUMMARY"] = "Consumibles que deberías llevar encima y equipo que vale la pena reparar."
L["OPTIONS_READINESS_CHARACTER_SUMMARY"] = "Ajustes de tu personaje que es fácil olvidar."

-- Missing Buffs
L["OPTIONS_READINESS_FLASK_DESCRIPTION"] =
	"Avisa si te falta un frasco. Un frasco, o un elixir de batalla y un elixir guardián, cuenta como cubierto."
L["OPTIONS_READINESS_WELL_FED_DESCRIPTION_FORMAT"] =
	'Avisa si te falta el beneficio "%s". Requiere activar Comida con beneficio en Macros.'
L["OPTIONS_READINESS_PET_WELL_FED_DESCRIPTION_FORMAT"] =
	'Avisa si a tu mascota le falta el beneficio "%s". Requiere activar Beneficios de comida de mascota en Macros, y tener una mascota invocada.'
L["OPTIONS_READINESS_SCROLLS_DESCRIPTION"] =
	"Avisa si te faltan beneficios de pergaminos. Requiere activar Beneficios de pergaminos en Macros, y solo comprueba los tipos de pergamino seleccionados allí."
--[[
    The one entry that asks about the GROUP rather than the player's own bags,
    which the helper text has to say outright: a raid carrying seven unused
    stones is not covered, and one deployed stone covers it.
]]
L["OPTIONS_READINESS_SOULSTONE_DESCRIPTION"] =
	"Avisa cuando nadie de tu grupo tiene una Piedra de alma activa; una guardada en una bolsa no cuenta. Solo avisa a los brujos que pueden crearla."
L["OPTIONS_READINESS_MAIN_HAND"] = "Mano principal"
--[[
    Says the Shaman exemption outright, because a main-hand line that goes quiet
    the moment a Shaman joins reads as a broken switch otherwise.
]]
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION"] =
	"Avisa si el arma de tu mano principal no tiene un encantamiento temporal. Cuenta cualquier encantamiento, y guarda silencio cuando hay un chamán en tu grupo."
-- WoW Forever, where Windfury Totem leaves the weapon alone, so no Shaman sentence.
L["OPTIONS_READINESS_MAIN_HAND_DESCRIPTION_FOREVER"] =
	"Avisa si el arma de tu mano principal no tiene un encantamiento temporal. Cuenta cualquier encantamiento, como una piedra, un aceite, un veneno o un beneficio de arma de chamán."
L["OPTIONS_READINESS_OFF_HAND"] = "Mano secundaria"
L["OPTIONS_READINESS_OFF_HAND_DESCRIPTION"] =
	"Avisa si el arma de tu mano secundaria no tiene un encantamiento temporal. Cuenta cualquier encantamiento, como una piedra, un aceite, un veneno o un beneficio de arma de chamán."
--[[
    Names the OTHER threshold so the two cannot be mistaken for each other: the
    Macros panel has one that decides when a macro treats a buff as spent, and
    this one only decides when the report mentions it.
]]
L["OPTIONS_READINESS_EXPIRING"] = "A punto de expirar"
L["OPTIONS_READINESS_EXPIRING_DESCRIPTION"] =
	"Nombra todos los beneficios que tienes a punto de expirar, no solo los que aplica Connoisseur & Restocker, y es independiente de Renovación de beneficios en Macros."
-- %s is a whole or half number of minutes.
L["OPTIONS_READINESS_EXPIRING_MINUTES"] = "%s minutos"
-- The one-minute entry alone; one plural template cannot render it grammatically.
L["OPTIONS_READINESS_EXPIRING_MINUTES_ONE"] = "1 minuto"
L["OPTIONS_READINESS_EXPIRING_THRESHOLD_DESCRIPTION"] =
	"Define cuánto debe acercarse un beneficio a expirar para que el informe lo nombre."

-- Missing Items
L["OPTIONS_READINESS_HEALTHSTONE_DESCRIPTION"] =
	"Avisa cuando no llevas ninguna Piedra de salud. Solo avisa cuando hay un brujo en tu grupo al que pedirla, o cuando el brujo eres tú."
L["OPTIONS_READINESS_MANA_GEM_DESCRIPTION"] =
	"Avisa cuando no llevas ninguna Gema de maná. Solo avisa a los magos que pueden conjurarla."
L["OPTIONS_READINESS_HEALING_POTION_DESCRIPTION"] =
	"Avisa cuando no llevas ninguna poción de curación, ya que nadie puede darte una en plena pelea."
L["OPTIONS_READINESS_MANA_POTION_DESCRIPTION"] =
	"Avisa cuando no llevas ninguna poción de maná. Solo avisa cuando juegas con una clase que usa maná."
-- %s is the client's name for the First Aid skill line.
L["OPTIONS_READINESS_BANDAGES_SKILL_DESCRIPTION"] =
	"Avisa cuando no llevas ninguna venda que tu habilidad de %s te permita usar."
L["OPTIONS_READINESS_DURABILITY"] = "Equipo dañado"
L["OPTIONS_READINESS_DURABILITY_DESCRIPTION"] =
	"Enlaza cada objeto equipado por debajo de esta durabilidad, medida por objeto para que un arma rota siga apareciendo."
-- %d is a durability percentage.
L["OPTIONS_READINESS_DURABILITY_PERCENT"] = "%d%%"
L["OPTIONS_READINESS_DURABILITY_THRESHOLD_DESCRIPTION"] =
	"Define cuánto debe bajar la durabilidad de un objeto para que el informe lo enlace."

-- Character
L["OPTIONS_READINESS_SPECIALIZATION"] = "Especialización actual"
L["OPTIONS_READINESS_SPECIALIZATION_DESCRIPTION"] = "Muestra tu reparto de talentos y los puntos que no hayas gastado."
L["OPTIONS_READINESS_PVP"] = "Marca JcJ activada"
L["OPTIONS_READINESS_PVP_DESCRIPTION"] = "Avisa cuando tu marca JcJ está activa."
L["OPTIONS_READINESS_QUESTIONABLE_GEAR"] = "Equipo no apto para combate"
L["OPTIONS_READINESS_NONCOMBAT_GEAR_DESCRIPTION"] =
	"Enlaza los objetos equipados que no tienen cabida en un combate, como el equipo de montar o de pesca."

--------------------------------------------------------------------------------
-- Restocker Window & Chat
--------------------------------------------------------------------------------

-- Chat messages printed by the Restocker feature (Features/Restocker/).
L["RESTOCKER_PROFILE_EXISTS"] = 'Ya existe una lista llamada "%s".'
--[[
    %d is the item ID the player typed. Written into the add box itself while
    the window is open, so it shares that box's width with
    RESTOCKER_ADD_PLACEHOLDER and has to stay as short; printed to chat when the
    window is closed.
]]
L["RESTOCKER_UNKNOWN_ITEM"] = "El ID %d no existe."
L["RESTOCKER_BANK_NOT_OPEN"] = "El banco no está abierto."
L["RESTOCKER_DISABLED"] = "El Restocker está desactivado. Actívalo en Opciones > Addons > Connoisseur & Restocker."
--[[
    %s is the /crs slash command, colored at the call site. Only the bank flow
    prints this, the first time in a session, so the Shift hint names the bank;
    later visits print RESTOCKER_COMPLETE_SHORT. Shift is read as the window
    opens (ns.OnRestockerBankFrameOpened), not stored as a preference.
]]
L["RESTOCKER_COMPLETE"] =
	"Reabastecimiento completado. Mantén Mayús al abrir el banco para omitir el reabastecimiento. Escribe %s para editar tu lista de reabastecimiento."
L["RESTOCKER_COMPLETE_SHORT"] = "Reabastecimiento completado."
L["RESTOCKER_STOPPED_BOTH_FULL"] = "Reabastecimiento detenido. Tus bolsas y tu banco están llenos."
L["RESTOCKER_STOPPED_BANK_FULL"] =
	"Reabastecimiento detenido. Tu banco está lleno; libera un espacio y vuelve a abrirlo."
L["RESTOCKER_STOPPED_BAG_FULL"] =
	"Reabastecimiento detenido. Tus bolsas están llenas; libera un espacio y vuelve a abrir el banco."
L["RESTOCKER_STOPPED_NO_PROGRESS"] = "Reabastecimiento detenido. No se pudo avanzar."
L["RESTOCKER_STOPPED_COULD_NOT_MOVE"] = "Reabastecimiento detenido. No se pudo mover %s."
-- { count, item name }
L["RESTOCKER_STUCK_ITEM_FORMAT"] = "%dx %s"
L["RESTOCKER_STUCK_ITEM_EXTRA_FORMAT"] = "%dx %s (sobrante)"
L["RESTOCKER_STOPPED_ERROR"] = "Reabastecimiento detenido por un error. %s"
--[[
    Printed during a merchant restock when the crafting-reagent buyer stands
    down: this merchant stocks some of the reagents the Restock List needs but
    not all of them, and reagents buy all-or-nothing (VendorStocksAllReagents in
    Features/Restocker/Restocker-Merchant.lua). Silent at vendors stocking none.
]]
L["RESTOCKER_REAGENTS_SKIPPED"] =
	"Este mercader no tiene todos los ingredientes que necesitan tus venenos. No se comprará ninguno."
-- Printed on reaching an inn or a city while something on the Restock List is low or out. %s is the counts sentence (RESTOCKER_LOW_ONE and the rest, below).
L["RESTOCKER_TOWN_REMINDER"] = "¡Recuerda reabastecerte ahora que estás en la ciudad! %s"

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
L["RESTOCKER_SHORT_BUY"] = "Faltan %d objetos, %d para comprar."
L["RESTOCKER_SHORT_ONE_BUY"] = "Falta 1 objeto, 1 para comprar."
L["RESTOCKER_SHORT_NONE_TO_BUY"] = "Faltan %d objetos. Sácalos de tu banco."
L["RESTOCKER_SHORT_ONE_NONE_TO_BUY"] = "Falta 1 objeto. Sácalo de tu banco."
L["RESTOCKER_SHORT_ITEMS_TITLE"] = "Objetos que faltan"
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
L["RESTOCKER_LOW_ONE"] = "Te queda poco de 1 objeto."
L["RESTOCKER_LOW_MANY"] = "Te queda poco de %d objetos."
L["RESTOCKER_OUT_ONE"] = "Se te ha agotado 1 objeto."
L["RESTOCKER_OUT_MANY"] = "Se te han agotado %d objetos."
L["RESTOCKER_OUT_AND_LOW_ONE"] = "Se te ha agotado 1 objeto, y te queda poco de %d."
L["RESTOCKER_OUT_AND_LOW_MANY"] = "Se te han agotado %d objetos, y te queda poco de %d."
L["RESTOCKER_STILL_LOW_ONE"] = "Aún te queda poco de 1 objeto."
L["RESTOCKER_STILL_LOW_MANY"] = "Aún te queda poco de %d objetos."
L["RESTOCKER_STILL_OUT_ONE"] = "Aún tienes agotado 1 objeto."
L["RESTOCKER_STILL_OUT_MANY"] = "Aún tienes agotados %d objetos."
L["RESTOCKER_STILL_OUT_AND_LOW_ONE"] = "Aún tienes agotado 1 objeto, y te queda poco de %d."
L["RESTOCKER_STILL_OUT_AND_LOW_MANY"] = "Aún tienes agotados %d objetos, y te queda poco de %d."

--[[
    Level-up upgrades. The headline makes the Restock List the subject, so
    there is no item count to agree with and one string covers any number of
    swaps; the line under it is { old link, old amount, new link, new amount },
    outgoing tier on the left and incoming on the right.

    Both amounts are carried because they are not always equal: a swap onto a
    tier the list already holds merges the two rows, so the new amount is the
    sum rather than the old amount moved across.
]]
L["RESTOCKER_UPGRADED"] = "Tu lista de reabastecimiento se ha mejorado."
L["RESTOCKER_UPGRADED_ITEM"] = "%sx%d pasa a %sx%d."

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
L["RESTOCKER_RESTOCKED_ONE"] = "1 pedido de reabastecimiento completado."
L["RESTOCKER_RESTOCKED_MANY"] = "%d pedidos de reabastecimiento completados."

--[[
    The vendor had some of what an order asked for but not all of it. Its own
    sentence rather than a clause on the one above, so the two counts stay
    independent and a mixed run needs no combined string -- both print when
    both are non-zero, and a run with no partials never mentions them.

    Without this line, a partial buy would spend gold and say nothing, since
    "filled" has to stay false for it.
]]
L["RESTOCKER_RESTOCKED_PARTIAL_ONE"] = "1 pedido de reabastecimiento completado en parte."
L["RESTOCKER_RESTOCKED_PARTIAL_MANY"] = "%d pedidos de reabastecimiento completados en parte."
--[[
    Follows the counts above on the same line: %s is what arrived, each item as
    RESTOCKER_PURCHASED_ITEM and joined with LIST_SEPARATOR; the second %s is
    what it cost, in gold, silver and copper. "Purchased [Item] x28, [Item] x20
    for 1g 12s 40c."
]]
L["RESTOCKER_PURCHASED"] = "Compraste %s por %s."
-- One item in RESTOCKER_PURCHASED: { item link, units that arrived }. Wordless, kept a key so a locale can reorder it.
L["RESTOCKER_PURCHASED_ITEM"] = "%s x%d"
-- Joins the summary's sentences into one chat line: { what comes before, next sentence }.
L["RESTOCKER_SUMMARY_FORMAT"] = "%s %s"
-- Printed after the counts above when the bags ran out of room before every order was bought.
L["RESTOCKER_BAGS_FULL_PARTIAL"] = "Tus bolsas se han llenado antes de poder comprarlo todo."
-- Printed after the counts above when gold ran out before every order was bought, while the Gold Reserve is off or the purse started above it.
L["RESTOCKER_OUT_OF_GOLD"] = "No tienes oro suficiente para terminar el reabastecimiento."
--[[
    RESTOCKER_OUT_OF_GOLD's line while the Gold Reserve is on, whole so each
    locale joins its sentences its own way. %s is the reserve with the gold
    coin. Nothing waits at this merchant: the next merchant visit buys whatever
    fits above the reserve, which is what the second sentence says.
]]
L["RESTOCKER_OUT_OF_GOLD_RESERVE"] =
	"Se ha dejado de comprar al llegar a tu reserva de oro (%s). Lo que falta se comprará en tu próxima visita, cuando te sobre oro."

-- /crs help lines. The command literals stay in code; these are the descriptions, and the show line reuses RESTOCKER_COMMAND_DESCRIPTION.

-- Stands for the list name the player types after a /crs profile subcommand.
L["RESTOCKER_HELP_TITLE"] = "Comandos de la lista de reabastecimiento"
L["RESTOCKER_HELP_NAME_PLACEHOLDER"] = "[nombre]"
L["RESTOCKER_HELP_PROFILE_ADD"] = "Añade una lista con ese nombre."
L["RESTOCKER_HELP_PROFILE_DELETE"] = "Elimina la lista con ese nombre."
L["RESTOCKER_HELP_PROFILE_RENAME"] = "Renombra la lista actual a ese nombre."
L["RESTOCKER_HELP_PROFILE_COPY"] = "Reemplaza la lista actual por una copia de la lista con ese nombre."
L["RESTOCKER_HELP_PROFILE_USE"] = "Hace que este personaje use la lista con ese nombre."
--[[
    /crs: RESTOCKER_LIST_NOT_FOUND is printed for a name after profile use,
    delete or copy that matches no list (%s, the name typed).
    RESTOCKER_SLASH_UNKNOWN is printed for a word the command doesn't know,
    before the command list (the first %s, the word typed; the second, /crs
    help in blue). Then the profile copy confirm (%s, the list in use, then the
    list copied), the line naming the other characters on the list in use, and
    the confirm's button.
]]
L["RESTOCKER_LIST_NOT_FOUND"] = 'No hay ninguna lista de reabastecimiento llamada "%s".'
L["RESTOCKER_SLASH_UNKNOWN"] = 'Comando de Restocker desconocido "%s". Escribe %s para ver la lista.'
L["RESTOCKER_PROFILE_COPY_CONFIRM"] = "¿Reemplazar todo el contenido de %s por una copia de %s? No se puede deshacer."
L["RESTOCKER_PROFILE_COPY_CONFIRM_ALSO_USED_BY"] = "%s también es usada por %s."
L["RESTOCKER_REPLACE"] = "Reemplazar"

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
L["STARTER_POPUP_TITLE"] = "Básicos"
L["STARTER_POPUP_INTRO_LOGIN"] = "Hemos marcado algunos básicos de tu clase para que empieces."
L["STARTER_POPUP_INTRO_EMPTY"] =
	"Tu lista de reabastecimiento está vacía, así que vamos a añadir algunos objetos para empezar."
-- Shown instead when the window is opened over a list that already has items on it.
L["STARTER_POPUP_INTRO_STOCKED"] = "Elige los básicos que quieres mantener abastecidos."
L["STARTER_POPUP_INTRO_HOW"] =
	"Todo lo que marques se reabastece automáticamente cada vez que visitas a un mercader o tu banco. La mayoría de los básicos se mejoran solos según subes de nivel, así que siempre tendrás lo mejor disponible."
-- %s is the /crs slash command, colored at the call site.
L["STARTER_POPUP_COMMAND_HINT"] =
	"Siempre puedes ajustar esta lista, o añadir más objetos más adelante, escribiendo %s."
--[[
    The first section's heading names the Water row that closes its grid as
    well; the food-only heading is the fallback for a section with no Water row.
]]
L["STARTER_POPUP_FOOD_AND_WATER_HEADER"] = "Comida y agua"
L["STARTER_POPUP_FOOD_HEADER"] = "Comida"
L["STARTER_POPUP_AMMO_HEADER"] = "Munición"
-- The two ammo staples; the Water label reuses LABEL_WATER above.
L["STARTER_POPUP_BULLETS"] = "Balas"
L["STARTER_POPUP_ARROWS"] = "Flechas"
--[[
    The Reagents & Tools section: the Hearthstone, plus each class's tools and
    spell reagents. Rogues additionally get a Poisons section of their own,
    whose note under the header opens with the client's name for the class
    (rogue-colored at the call site) to say the ingredients take care of
    themselves. Both sections name their rows with the client's own item
    names, so neither has row labels here.
]]
L["STARTER_POPUP_REAGENTS_HEADER"] = "Componentes y herramientas"
L["STARTER_POPUP_POISONS_HEADER"] = "Venenos"
-- %s is the client's name for the Rogue class, rogue-colored.
L["STARTER_POPUP_POISONS_NOTE"] =
	"%s. Añade el veneno terminado a tu lista y Connoisseur & Restocker comprará los ingredientes automáticamente en cualquier mercader que los venda todos."
--[[
    Checkbox tooltips: { item name, amount }. The first is for ladder items;
    the second for single-tier reagents, which never upgrade.
]]
L["STARTER_POPUP_ITEM_DESCRIPTION"] =
	"Añade %s a tu lista de reabastecimiento, manteniendo %d en tus bolsas y mejorándolos según subes de nivel."
L["STARTER_POPUP_ITEM_DESCRIPTION_STATIC"] = "Añade %s a tu lista de reabastecimiento y mantiene %d en tus bolsas."
--[[
    The stacks dropdown beside each staple that takes an amount. The label is
    unit-agnostic, since a stack is whatever its item stacks to; the tooltip
    below carries that item's own stack size as %d.
]]
L["STARTER_POPUP_STACK_ONE"] = "1 montón"
L["STARTER_POPUP_STACK_MANY"] = "%d montones"
L["STARTER_POPUP_STACKS_DESCRIPTION"] = "Cuántos montones mantener abastecidos, a razón de %d por montón."
--[[
    The same dropdown where the staple does not stack (Soul Shards): the
    choices are bare numbers, so only the tooltip needs words.
]]
L["STARTER_POPUP_COUNT_DESCRIPTION"] =
	"Cuántos mantener abastecidos, cada uno en su propio espacio de la bolsa, ya que no se apilan."
L["STARTER_POPUP_DISMISS"] = "No volver a mostrar esto en este personaje"
L["STARTER_POPUP_DISMISS_DESCRIPTION"] =
	"Evita que estas sugerencias vuelvan a aparecer al iniciar sesión con tu lista de reabastecimiento vacía."

--[[
    Restock List window UI. The title names what the window holds, after the
    add-on's full name (ADDON_TITLE // RESTOCKER_WINDOW_TITLE); the feature
    that acts on it stays "Restocker".
]]
L["RESTOCKER_WINDOW_TITLE"] = "Lista de reabastecimiento"
L["RESTOCKER_FILTER_PLACEHOLDER"] = "Filtrar objetos..."
L["RESTOCKER_FILTER_CLEAR_TOOLTIP"] = "Borrar"
L["RESTOCKER_ADD_BUTTON"] = "Añadir"
--[[
    The button that opens the staples pop-up over the window, on the control
    row and on an empty list, and its tooltip. "Check" is the pop-up's own
    word (STARTER_POPUP_INTRO_HOW).
]]
L["RESTOCKER_PICK_STAPLES_BUTTON"] = "Elegir básicos"
L["RESTOCKER_PICK_STAPLES_TOOLTIP"] =
	"Elige entre los básicos de tu clase y nivel: comida, agua, munición, venenos y componentes. Al marcar uno se añade a esta lista, y al desmarcarlo se quita."
L["RESTOCKER_ADD_TOOLTIP_TITLE"] = "Añadir un objeto"
L["RESTOCKER_ADD_TOOLTIP_BODY"] =
	"Suelta un objeto de tus bolsas aquí o en cualquier parte de esta ventana, o escribe un ID de objeto y pulsa Intro."
--[[
    In-box placeholder for the add box; the tooltip above carries the detail.
    Kept to a phrase rather than a sentence: the box shares its row with two
    other fields and is sized to this English hint, so a longer one is cut off.
]]
L["RESTOCKER_ADD_PLACEHOLDER"] = "Suelta objeto o escribe ID"
--[[
    Written into the add box, in place of the placeholder above, when what was
    typed is neither an item ID nor an item the client can place by name. Same
    width budget as the placeholder. RESTOCKER_UNKNOWN_ITEM, for an ID with no
    item behind it, shows the same way.
]]
L["RESTOCKER_ADD_NOT_FOUND"] = "Escribe el ID del objeto."
-- Written into the add box the same way, when the item dropped or typed is already on the list.
L["RESTOCKER_ADD_DUPLICATE"] = "Ya está en esta lista."
--[[
    The bag menu on the control row, between the filter and the add box. The
    caption is all the closed menu shows and is its tooltip's title; it has
    room for about 24 characters, and a longer one is cut off. NONE is the one
    line the open menu holds when the bags have nothing the list lacks. Title
    case and no terminal punctuation for both, like every menu entry.
]]
L["RESTOCKER_ADD_FROM_BAGS"] = "Añadir desde tus bolsas"
L["RESTOCKER_ADD_FROM_BAGS_TOOLTIP"] =
	"Todos los objetos de tus bolsas que aún no están en esta lista. Haz clic en uno para añadirlo."
L["RESTOCKER_ADD_FROM_BAGS_NONE"] = "Nada en tus bolsas que añadir"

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
L["RESTOCKER_PROFILE_LABEL"] = "Lista"
L["RESTOCKER_PROFILE_TOOLTIP"] =
	"Haz clic para que este personaje use otra lista de reabastecimiento, o para empezar una nueva."
L["RESTOCKER_USED_BY"] = "Usada por %s"
L["RESTOCKER_LIST_USED_BY_NOTE"] = "Usada por %s."
L["RESTOCKER_LIST_USED_BY_COUNT"] = "Usada por %d"
L["RESTOCKER_MANAGE"] = "Gestionar listas"
L["RESTOCKER_MANAGE_TOOLTIP"] = "Empieza una lista nueva, o copia, renombra o elimina esta."
--[[
    The Manage Lists menu, top to bottom. Menu entries take title case and no
    terminal punctuation, like every title in the window. New List is also the
    last entry on the selector's own menu.
]]
L["RESTOCKER_NEW_PROFILE"] = "Lista nueva"
L["RESTOCKER_MANAGE_COPY"] = "Copiar esta lista en una nueva"
L["RESTOCKER_RENAME_PROFILE"] = "Renombrar esta lista"
L["RESTOCKER_MANAGE_DELETE"] = "Eliminar esta lista"
-- %s becomes "<list name> Copy"; numbered if that name is taken.
L["RESTOCKER_PROFILE_COPY_NAME"] = "%s - copia"
-- The button that commits a rename, beside the field Rename This List opens, and that button's tooltip.
L["RESTOCKER_RENAME_LABEL"] = "Renombrar"
L["RESTOCKER_RENAME_TOOLTIP"] = "Renombra esta lista para todos los personajes que la usan."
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
L["RESTOCKER_DELETE_LIST_QUESTION"] = "¿Seguro que quieres eliminar esta lista?"
L["RESTOCKER_DELETE_LIST_SHARED_ONE"] =
	"%s también la usa y, al iniciar sesión, encontrará una lista vacía con el mismo nombre."
L["RESTOCKER_DELETE_LIST_SHARED_MANY"] =
	"%s también la usan y, al iniciar sesión, cada uno encontrará una lista vacía con el mismo nombre."
L["RESTOCKER_DELETE_LIST_SWITCH"] = "Pasarás a usar %s."
L["RESTOCKER_DELETE_LIST_LAST"] = "Es la única lista que queda, así que empezarás con una nueva y vacía."
L["RESTOCKER_DELETE_LIST_FINAL"] = "Esto no se puede deshacer."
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
L["RESTOCKER_UPGRADE_TOOLTIP_TITLE"] = "Mejorar al subir de nivel"
L["RESTOCKER_UPGRADE_TOOLTIP_BODY"] =
	"Permite que Connoisseur & Restocker mejore la comida, el agua, la munición, los venenos, las pociones y los componentes de clase a objetos mejores según subes de nivel."

--[[
    The band labels drawn over the Bank and Merchant column groups, and the
    Upgrade column's caption. The bands name the place an item moves to or
    from, so the column captions under them can stay one word each.
]]
L["RESTOCKER_ROW_BANK"] = "Banco"
L["RESTOCKER_ROW_MERCHANT"] = "Mercader"
L["RESTOCKER_ROW_UPGRADE"] = "Mejora"

--[[
    Column headings over the list.

    Keep these SHORT. Every heading but Item can widen its column, and every
    pixel a heading takes comes out of the item name beside it. Six full-length
    headings do not fit beside a readable name at the smallest window size.

    "Take" and "Store" are short because they never appear alone: both sit
    under a "Bank" band, which is what makes them exact. Translate them as a
    pair with that band in mind, and keep them a single short word each.
]]
L["RESTOCKER_COLUMN_ITEM"] = "Objeto"
L["RESTOCKER_COLUMN_WITHDRAW"] = "Sacar"
L["RESTOCKER_COLUMN_DEPOSIT"] = "Guardar"
L["RESTOCKER_COLUMN_REPUTATION"] = "Rep."
--[[
    The row's target, beside the item's name: how many the list keeps in the
    bags. "Keep" rather than "Amount" because the number is a standing target,
    not a quantity to buy, and because 0 then reads as what it does -- keep
    none, which with Store on sends the whole stock to the bank. The keys, the
    code and the saved rows still call it the amount.
]]
L["RESTOCKER_COLUMN_AMOUNT"] = "Mantener"

--[[
    A toggle column's heading sets the column for every item shown. HINT closes
    the heading's tooltip; ON and OFF are the two entries of the menu a click on
    the heading opens, and SHOWN sits on the right of each, where %d is how many
    of the items shown the column can be set on. Menu entries: title case, no
    terminal punctuation.
]]
L["RESTOCKER_COLUMN_BULK_HINT"] = "Haz clic en el encabezado para ajustarlo en todos los objetos mostrados."
L["RESTOCKER_BULK_ON"] = "Activar"
L["RESTOCKER_BULK_OFF"] = "Desactivar"
L["RESTOCKER_BULK_SHOWN"] = "%d mostrados"

L["RESTOCKER_GROUP_OTHER"] = "Otros"
--[[
    Temporary group holding items added during this viewing of the window. It
    sorts above every real item type and disappears when the window closes.
]]
L["RESTOCKER_GROUP_NEW"] = "Nuevos"
--[[
    The category pane's first entry, above the item types. Selected by default,
    and the way back to the whole list once a type has been picked, so it has
    to read as "everything" rather than as another type.
]]
L["RESTOCKER_GROUP_ALL"] = "Todos los objetos"
--[[
    What the list area shows in place of rows. EMPTY_ is a list with nothing on
    it: a heading (title case), a body of two sentences (the two ways to add,
    then what the list does with what is on it), the Pick Staples button
    (RESTOCKER_PICK_STAPLES_BUTTON), and a hint under it. NO_MATCH_ is one line
    for a list that has items and is showing none: the filter matches nothing,
    or the selected category just lost its last item.
]]
L["RESTOCKER_EMPTY_TITLE"] = "Aún no hay nada en esta lista"
L["RESTOCKER_EMPTY_BODY"] =
	"Elige básicos como comida, agua o componentes de clase, o añade cualquier cosa de tus bolsas con el menú de arriba. Los objetos de esta lista se mantienen abastecidos o se guardan en tu banco automáticamente, para que tus bolsas queden despejadas."
L["RESTOCKER_EMPTY_DROP_HINT"] = "Soltar un objeto en cualquier parte de esta ventana también lo añade."
L["RESTOCKER_NO_MATCH_FILTER"] = "Nada de esta lista coincide con tu filtro."
L["RESTOCKER_NO_MATCH_GROUP"] = "No queda nada en esta categoría."

--[[
    The status line under the list. Its counts are RESTOCKER_SHORT_BUY and the
    rest above, and the all-stocked line is MINIMAP_RESTOCKER_STOCKED, so the
    window and the mini-map menu say the same thing in the same words.

    REPORT_MORE closes the short items tooltip when the list is longer than it
    shows: %d is how many were left out. REMOVED_ITEM's %s is the item's icon and name,
    and UNDO is the button beside it that puts the item back; UNDO_TOOLTIP
    renders in the title slot.
]]
L["RESTOCKER_REPORT_MORE"] = "y %d más"
L["RESTOCKER_REMOVED_ITEM"] = "Se ha quitado %s."
L["RESTOCKER_UNDO"] = "Deshacer"
L["RESTOCKER_UNDO_TOOLTIP"] = "Devolver este objeto a la lista"

-- Title slot: title case, no terminal period. The line under it is body text.
L["RESTOCKER_REMOVE_TOOLTIP"] = "Quitar este objeto de la lista de reabastecimiento"
L["RESTOCKER_REMOVE_TOOLTIP_UNDO"] = "Puedes deshacerlo desde la parte inferior de la ventana."
--[[
    The Keep box and its heading, which share one tooltip: the title, and KEEP
    under it, which explains the number. There is no editing hint: the box
    saves as it is typed in, so nothing has to be pressed.
]]
L["RESTOCKER_AMOUNT_TOOLTIP_TITLE"] = "Mantener en tus bolsas"
L["RESTOCKER_AMOUNT_TOOLTIP_KEEP"] =
	"Cuántos mantener en tus bolsas. El número se muestra en amarillo mientras tus bolsas tengan menos, y 0 con Guardar activado lo envía todo al banco."
L["RESTOCKER_BUY_LABEL"] = "Comprar"
L["RESTOCKER_BUY_TOOLTIP_TITLE"] = "Comprar al mercader"
L["RESTOCKER_BUY_TOOLTIP_BODY"] =
	"Compra al mercader la cantidad necesaria cuando la ventana del mercader está abierta."

--[[
    Some vendor slots hold only a few units and trickle back over time, which is
    how Classic sells its scarce consumables. Extra empties those slots outright
    rather than buying the shortfall, so the tooltip has to say what it buys and
    that only limited stock counts.
]]
L["RESTOCKER_EXTRA_LABEL"] = "Extra"
L["RESTOCKER_EXTRA_TOOLTIP_TITLE"] = "Comprar de más"
L["RESTOCKER_EXTRA_TOOLTIP_STOCK"] =
	"Compra todas las existencias limitadas que un mercader tenga de este objeto, esos pocos artículos que repone lentamente, incluso por encima de tu cifra de Mantener."
L["RESTOCKER_DEPOSIT_TOOLTIP_TITLE"] = "Guardar en el banco"
--[[
    Both this line and the Extra one above name the Keep column, so they are
    coupled to RESTOCKER_COLUMN_AMOUNT: a locale that renders that heading
    differently has to say the same word here, or the sentence points at a
    column the player cannot find.
]]
L["RESTOCKER_DEPOSIT_TOOLTIP_BODY"] =
	"Guarda en el banco los objetos sobrantes cuando el banco está abierto, o todos ellos si pones 0 en la columna Mantener."
L["RESTOCKER_WITHDRAW_TOOLTIP_TITLE"] = "Sacar del banco"
L["RESTOCKER_WITHDRAW_TOOLTIP_BODY"] = "Saca del banco los objetos necesarios cuando el banco está abierto."

--[[
    Required-reputation control (per-item vendor gate). DISCOUNT is a standing's
    discount percent, on the right of its row in the standings menu. The
    standings are the client's own labels (FACTION_STANDING_LABEL5 to 8), so
    only "Any" has a key here.

    Run through string.format, so its literal percent sign is escaped as %%,
    as is RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS' below.
]]
L["RESTOCKER_REPUTATION_DISCOUNT"] = "%d%% de descuento"
L["RESTOCKER_REPUTATION_ANY"] = "Cualquiera"
L["RESTOCKER_REPUTATION_TOOLTIP_TITLE"] = "Reputación requerida con el mercader"
--[[
    The four %s are the client's labels for Friendly, Honored, Revered and
    Exalted, in that order, each followed by its discount; the percent signs are
    escaped as %% because the line goes through string.format. With no standing
    required the cell draws a dash rather than the word "Any", which is why the
    last sentence names the dash; "Any" is still the menu's first entry.
]]
L["RESTOCKER_REPUTATION_TOOLTIP_DISCOUNTS"] =
	"Haz clic para elegir la reputación necesaria con un mercader antes de que Connoisseur & Restocker le compre, lo que además rebaja el precio (%s 5%%, %s 10%%, %s 15%%, %s 20%%). Con un guion, compra a cualquier mercader."

--[[
    Why a cell cannot be set on its row: the tooltip a dimmed cell shows under
    its column's title, in place of the column's own explanation. Extra and
    Rep ride on Buy; Upgrade needs a ladder with somewhere to go, which a quest
    item lacks outright and the Hearthstone lacks for having one tier.
]]
L["RESTOCKER_EXTRA_NOT_APPLICABLE"] =
	"Comprar está desactivado para este objeto, así que no hay nada extra que comprar."
L["RESTOCKER_REPUTATION_NOT_APPLICABLE"] =
	"Comprar está desactivado para este objeto, así que no se aplica ninguna reputación."
L["RESTOCKER_UPGRADE_NOT_APPLICABLE"] = "Este objeto no tiene ninguna versión superior a la que mejorar."
