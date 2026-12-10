# Connoisseur & Restocker // Notes

> Where Connoisseur & Restocker departs from the Gogo1951 add-on Style Guide, kept so no review raises it again.

## Exceptions

### Migrations kept in the final release

- **Departs from:** SAVED VARIABLES → Migration Windows, "the next pass that touches the add-on deletes everything so tagged".
- **Instead:** The migrations that move characters off the shared Default profile and re-key WoW Forever characters by first name and surname, and everything tagged with them, stay past their remove-after date. The migration that moves each When to Use dropdown onto its Solo, Party, Raid and Battleground checkboxes and level filter ships in the final release with no remove-after date.
- **Why:** The add-on's final release is the last build any player installs, so a player returning after any break still needs the bridge to reach their own profile and settings.

### Profiles panel without suggested profiles

- **Departs from:** OPTIONS PANEL → Profiles Panel, "returns the stock AceDBOptions-3.0 table unmodified".
- **Instead:** The Profiles panel is built with AceDBOptions' `noDefaultProfiles` flag, so its pickers list only profiles that exist, never the suggested Default, realm and class profiles.
- **Why:** While the migration that moves characters off the shared Default profile runs, a character put on Default is moved off it again at its next login.

### Game names in a few locale strings

- **Departs from:** GAME NAMES, "Locale files hold only our own words."
- **Instead:** `TIP_PET_NO_MEND` names Mend Pet in its own string, and where one language's clients name the same spell, item or label differently, the locale uses the Classic Era and WoW Forever name.
- **Why:** Looking Mend Pet up by ID would put its spell ID in every data folder, and one string per language must serve all three clients.

### Era reports prune Discovery

- **Departs from:** `04 - Data Review.md`, "a Vanilla report never touches `Data/Discovery/`".
- **Instead:** A row a Classic Era Validate Data report flags NOT ON CLIENT leaves `Data/Discovery/` too; Discovery's other values wait for a Season of Discovery export.
- **Why:** Season of Discovery runs on the Classic Era client, so an ID that client lacks is missing there as well.

### Staples pop-up answer kept account-wide

- **Departs from:** SAVED VARIABLES → The Two Models, "per-character state in `ns.db.profile`".
- **Instead:** Whether a character answered the staples pop-up is saved in `ns.db.global`, keyed by character.
- **Why:** Switching, copying or resetting a profile must never bring back, or suppress, a pop-up the character already answered.

### Other-client cleanup reaches account-wide records

- **Departs from:** SAVED VARIABLES → Other-Client Characters, use this code as written.
- **Instead:** The prune also drops other-client characters' Inventory Report records from `ns.db.global`, telling a realm-free record by its name's shape and, for one with no surname, by its realm.
- **Why:** Those records are keyed by character outside AceDB's `char` and `profileKeys`, so the stock prune leaves copied characters in item tooltips and the Recorded Characters list.

### Older Forever character keys kept

- **Departs from:** SAVED VARIABLES → Other-Client Characters, the prune carries no `MIGRATION` tag.
- **Instead:** A tagged branch in the prune keeps WoW Forever keys shaped "First Name - Rule Set" from an older AceDB, with no remove-after date.
- **Why:** The final release keeps the Default-profile migration, which reads those keys after the prune, and pruning them first would lose those characters' settings.
