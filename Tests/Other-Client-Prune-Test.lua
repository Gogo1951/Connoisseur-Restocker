--[[
    Headless test for the prune of characters copied in from another game
    version (no WoW client needed).

    Run it with:   lua Tests/Other-Client-Prune-Test.lua        (from the add-on root)

    This does NOT model the prune. Features/Core.lua's own source, from
    `local REALM_KEY_SEPARATOR` to the end of PruneOtherClientCharacters, is
    lifted out by its text and run in a sandbox holding only type, pairs,
    ipairs, GetRealmName and ns.db, so nothing else in the file loads. It runs
    in both directions against AceDB-shaped tables: a Forever load drops a
    copied "Name - Realm" character and a realm load drops a copied
    "First Last" one, keeping a character on another realm. Each drops the
    other client's Inventory Report records too.
]]

local ROOT = arg[1] or "."

local failures = 0

local function check(label, got, want)
	if got == want then
		print(("  ok    %s = %s"):format(label, tostring(got)))
	else
		failures = failures + 1
		print(("  FAIL  %s: got %s, want %s"):format(label, tostring(got), tostring(want)))
	end
end

local function readFile(path)
	local file = assert(io.open(ROOT .. "/" .. path, "rb"))
	local source = file:read("*a")
	file:close()
	return source
end

local function loadPrune()
	local source = readFile("Features/Core.lua")
	local first = source:find("local REALM_KEY_SEPARATOR", 1, true)
	local header = source:find("local function PruneOtherClientCharacters", 1, true)
	local last = header and source:find("\nend\n", header, true)
	if not (first and last) then
		return nil
	end
	local chunk = assert(loadstring(source:sub(first, last + 4) .. "return PruneOtherClientCharacters", "Core prune"))
	return function(db)
		setfenv(chunk, {
			ns = { db = db },
			type = type,
			pairs = pairs,
			ipairs = ipairs,
			GetRealmName = function()
				return "Realm"
			end,
		})
		chunk()()
	end
end

-- An AceDB-shaped saved table holding each character key, each on a profile of its own name.
local function seededDB(currentKey, characterKeys, records)
	local sv = { char = {}, profileKeys = {}, profiles = { Default = { kept = true } } }
	for _, key in ipairs(characterKeys) do
		sv.char[key] = { seen = true }
		sv.profileKeys[key] = key
		sv.profiles[key] = { restockList = "Mage" }
	end
	return { keys = { char = currentKey, profile = currentKey }, sv = sv, global = { inventory = records } }
end

local function kept(db, key)
	return db.sv.char[key] ~= nil and db.sv.profileKeys[key] ~= nil and db.sv.profiles[key] ~= nil
end

local function gone(db, key)
	return db.sv.char[key] == nil and db.sv.profileKeys[key] == nil and db.sv.profiles[key] == nil
end

local Prune = loadPrune()
check("the prune reads from Features/Core.lua", Prune ~= nil, true)
if not Prune then
	os.exit(1)
end

print("1. WoW Forever: a realm client's character goes, Default stays")
local forever = seededDB("First Last", { "First Last", "Name - Realm", "First - PvE" }, {
	["First Last-Realm"] = { name = "First Last", realm = "Realm" },
	["Name-OtherRealm"] = { name = "Name", realm = "OtherRealm" },
	["First-Realm"] = { name = "First", realm = "Realm" },
})
Prune(forever)
check("drops a copied realm character", gone(forever, "Name - Realm"), true)
check("keeps its own character", kept(forever, "First Last"), true)
check("leaves the Default profile", forever.sv.profiles.Default ~= nil, true)
-- MIGRATION (no remove-after date: kept in the final release)
check("keeps an older Forever name", kept(forever, "First - PvE"), true)
check("keeps its own Inventory Report record", forever.global.inventory["First Last-Realm"] ~= nil, true)
check("drops a copied realm character's record", forever.global.inventory["Name-OtherRealm"], nil)
check("keeps a no-surname record on this realm", forever.global.inventory["First-Realm"] ~= nil, true)

print("2. A realm client: a Forever character goes, another realm's character stays")
local realm = seededDB("Me - Realm", { "Me - Realm", "First Last", "Other - OtherRealm" }, {
	["Me-Realm"] = { name = "Me", realm = "Realm" },
	["Other-OtherRealm"] = { name = "Other", realm = "OtherRealm" },
	["First Last-PvE"] = { name = "First Last", realm = "PvE" },
})
Prune(realm)
check("drops a copied Forever character", gone(realm, "First Last"), true)
check("keeps another realm's character", kept(realm, "Other - OtherRealm"), true)
check("keeps its own character", kept(realm, "Me - Realm"), true)
check("drops a copied Forever character's record", realm.global.inventory["First Last-PvE"], nil)
check("keeps another realm's record", realm.global.inventory["Other-OtherRealm"] ~= nil, true)
check("keeps its own record", realm.global.inventory["Me-Realm"] ~= nil, true)

print("3. A profile a staying character still uses stays")
local shared = seededDB("Me - Realm", { "Me - Realm" }, {})
shared.sv.profileKeys["First Last"] = "Me - Realm"
shared.sv.char["First Last"] = {}
Prune(shared)
check("drops the copied character's choice", shared.sv.profileKeys["First Last"], nil)
check("keeps the profile it shared", shared.sv.profiles["Me - Realm"] ~= nil, true)

print("")
if failures == 0 then
	print("ALL OTHER-CLIENT PRUNE SCENARIOS PASSED")
else
	print(("%d OTHER-CLIENT PRUNE CHECK(S) FAILED"):format(failures))
	os.exit(1)
end
