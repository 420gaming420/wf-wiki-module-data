---
title: "Module:Mods/data/doc"
wiki_url: "https://wiki.warframe.com/w/Module/Mods/data/doc"
wiki_timestamp: "2026-12-26T02:35:59Z"
---

Database for all [Mods](/w/Mod "Mod") in [WARFRAME](/w/WARFRAME "WARFRAME") (with the exception of unveiled [Riven Mods](/w/Riven_Mods "Riven Mods")). Preferably put new mods in the correct alphabetical order, but it is not necessary.

:   *Last updated: Sat, 26 Dec 2026 02:35:59 +0000 (UTC) by [User:Cephalon Scientia](/w/User:Cephalon_Scientia "User:Cephalon Scientia") ([change log](https://wiki.warframe.com/w/Module:Mods/data/doc?diff=0))*

## Contents

* [1 Mod Entry Schema](#Mod_Entry_Schema)
* [2 Mod Collections](#Mod_Collections)
* [3 Mod Images](#Mod_Images)
  + [3.1 Programmatically Creating Mod Cards](#Programmatically_Creating_Mod_Cards)
    - [3.1.1 Assets](#Assets)
* [4 Where To Find Mod Metadata](#Where_To_Find_Mod_Metadata)
* [5 Data Validation](#Data_Validation)
  + [5.1 Checking for required keys](#Checking_for_required_keys)
  + [5.2 Validating data types of values](#Validating_data_types_of_values)
  + [5.3 Checking naming scheme of image names](#Checking_naming_scheme_of_image_names)
  + [5.4 Validating mod incompatibility graphs for circular references](#Validating_mod_incompatibility_graphs_for_circular_references)
* [6 References](#References)
* [7 Mod Data](#Mod_Data)

## Mod Entry Schema

[[edit](/w/Module:Mods/data/doc?action=edit&section=1 "Edit Section using Source Editor:
Mod Entry Schema")]

```lua
	["Mod Name"] = {
		BaseDrain = 0,
		Conclave = false,
		Description = "Description on mod card at max rank",
		DescriptionPlain = "Plain language description without specific stat numbers",
		Icon = "ModName.png",
		Image = "ModNameMod.png",
		InternalName = "",
		Incompatible = { "Primed Mod Name", "Flawed Mod Name" },
		Introduced = "29",
		IsExilus = false,
		IsFlawed = false,
		Link = "Page Name",
		MaxRank = 5,
		Name = "Mod Name",
		Polarity = "Madurai",
		Rarity = "Rare",
		Tradable = true,
		Transmutable = true,
		Type = "Primary",
	},
```

| Key/Column Name | [Arsenal](/w/Arsenal "Arsenal") EN L10n | [Public Export](/w/Public_Export "Public Export") Equivalent | Internal Equivalent | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `_IgnoreEntry` | N/A | N/A | N/A | Boolean | ❌ | For wiki internal use, denotes entries to ignore for purposes of usage on the wiki (e.g. total mod count) and data validation | `true` |
| `BaseDrain` | N/A | `baseDrain` | `BaseDrain` | Number (integer) | ✔️ | Base mod capacity drain at Rank 0 | `2` |
| `Class` | N/A | N/A | `IsImmortal`, `IsGalvanized` | String | ❌ | For mods with a special material on their mod card, the class name that describes these types of mods (different from rarity) | `"Galvanized"` or `"Requiem"` |
| `CodexSecret` | N/A | `codexSecret` | `CodexSecret` | Boolean | ✔️ | Whether or not the mod has an entry in the [Codex](/w/Codex "Codex") before the player acquires it; defaults to false | `false` |
| `CompatibilityTags` | N/A | N/A | `CompatibilityTags` or `compatibilityTags` | Table (array of strings) | ❌ | Tags that denote item compatibility. In other words, an item with one these tags can/cannot have this particular mod installed. | `{ "POWER_WEAPON" }` |
| `Conclave` | N/A | N/A | `AvailableOnPvp` | Boolean | ❌ | Whether or not the mod can be used in [Conclave](/w/Conclave "Conclave") | `false` |
| `Description` | N/A | `levelStats` or/and `description` (some mods like auras have their in-game descriptions split between `levelStats` and `description`) | `LocTag` or `description` | String | ✔️ | Description of mod at max rank | `"+165% Damage"` |
| `DescriptionPlain` | N/A | N/A | N/A | String | ✔️ | User-contributed [plain language](/w/WARFRAME_Wiki:Plain_Language "WARFRAME Wiki:Plain Language") description of the mod at max rank without scaling stat numbers. Can include hidden effects not included in original description. For use on [Mod/List of Mods](/w/Mod/List_of_Mods "Mod/List of Mods") wikitables. | `"Increases base damage"` |
| `Icon` | N/A | `textureLocation` | `Icon` | String | ✔️ | Image file name of the mod image as uploaded to the wiki. Preferably using the "ModName.png" naming convention. | `"BattleStations.png"` |
| `IconsFoil` | N/A | N/A | `VariantIcons` | Table (array of strings) | ❌ | Table containing the [Atragraph Mods](/w/Atragraph_Mods "Atragraph Mods") images for the foil version of the mod card. | `{ "AtragraphSerration.png", "AtragraphSerration_Opaque.png" }` |
| `Image` | N/A | N/A | N/A | String | ✔️ | Image file name of the full mod card (with text) as uploaded to the wiki. Preferably using the "ModNameMod.png" naming convention. | `"BattleStationsMod.png"` |
| `Incompatible` | N/A | N/A | N/A | Table (array of strings) | ❌ | Table containing the mods that cannot be equipped with at the same time | `{ "Primed Flow", "Flawed Flow" }` |
| `IncompatibilityTags` | N/A | N/A | `IncompatibilityTags` | Table (array of strings) | ❌ | Tags that denote item incompatibility. In other words, items with these tags cannot have this particular mod installed. | `{ "POWER_WEAPON" }` |
| `InternalName` | N/A | `uniqueName` | `TypeName` | String | ✔️ | The full unique name of a mod formatted as a file path | `"/Lotus/Upgrades/Mods/Rifle/WeaponDamageAmountMod"` |
| `Introduced` | N/A | N/A | N/A | String | ✔️ | The game version in which the mod was first introduced in the global build of [WARFRAME](/w/WARFRAME "WARFRAME") | `"30.5"` or `"Specters of the Rail"` |
| `IsAbilityAugment` | N/A | N/A | `IsAbilityAugment` | Boolean | ❌ | Whether or not the mod is classified as [Warframe Augment Mods](/w/Warframe_Augment_Mods "Warframe Augment Mods") or augment mods for abilities (including Archwing) | `true` |
| `IsDefaultUpgrade` | N/A | N/A | N/A | Boolean | ❌ | Whether or not the mod is a hidden innate upgrade to some weapons (e.g.  [Komorex](/w/Komorex "Komorex")'s innate ammo mutation) | `true` |
| `IsExilus` | N/A | `isUtility` | `IsUtility` | Boolean | ❌ | Whether or not the mod can be installed to the [Exilus](/w/Exilus "Exilus") slot | `true` |
| `IsFlawed` | N/A | N/A | `IsStarter` | Boolean | ❌ | Whether or not the mod is a [Flawed mod](/w/Flawed_Mods "Flawed Mods") | `true` |
| `IsWeaponAugment` | N/A | N/A | N/A | Boolean | ❌ | Whether or not the mod is classified as [Weapon Augments](/w/Weapon_Augments "Weapon Augments") or augment mods for weapons. Note that there are exceptions like  [Harkonar Scope](/w/Harkonar_Scope "Harkonar Scope") and  [Medi-Ray](/w/Medi-Ray "Medi-Ray") which are classified as augments b/c they drop from [Kela De Thaym](/w/Kela_De_Thaym "Kela De Thaym") | `true` |
| `Link` | N/A | N/A | N/A | String | ✔️ | Page/article link to the mod on the wiki | `"Scorch (Mod)"` |
| `MaxRank` | N/A | `fusionLimit` | `FusionLimit` | Number (integer) | ✔️ | Maximum rank that mod can be upgraded to using [Endo](/w/Endo "Endo") | `10` |
| `Name` | N/A | `name` | `LocalizeTag` | String | ✔️ | Name of mod | `"Scorch"` |
| `NotUpgradable` | N/A | N/A | N/A | Boolean | ❌ | Denotes whether or not a mod can be upgraded by the player using [Endo](/w/Endo "Endo") | `true` |
| `NumUpgradesInSet` | N/A | `numUpgradesInSet` | N/A | Number (integer) | ❌ | For set bonuses, the total number of mods that are part of this set | `4` |
| `Polarity` | N/A | `polarity` | `ArtifactPolarity` | String | ✔️ | Full name of the mod's [polarity](/w/Polarity "Polarity") | `"Naramon"` or `"Universal"` |
| `Rarity` | N/A | `rarity` | `Rarity` | String | ✔️ | Rarity of the mod; this also determines their [Endo](/w/Endo "Endo") cost to upgrade. Not required for [Endo](/w/Endo "Endo") entry. | `"Legendary"` |
| `Set` | N/A | `modSet` | `ModSet` | String | ❌ | For [Set Mods](/w/Set_Mods "Set Mods"), the name of the set that the mod belongs to | `"Vigilante"` |
| `Tradable` | N/A | N/A | `TradeCapability` or `tradable` | Boolean | ✔️ | Whether or not the mod can be [traded](/w/Trading "Trading") with other players | `true` |
| `Transmutable` | N/A | N/A | `IncludeInBoosterPack` or `canBeTransmutation` | Boolean | ✔️ | Whether or not the mod can be obtained from [Transmutation](/w/Transmutation "Transmutation") | `true` |
| `Type` | N/A | `compatName` or `type` | `ItemCompatibility` and `ItemCompatibilityLocTag` or `compatName` | String | ✔️ | The class of items that the mod can be equipped on as seen on the mod card; there may be additional information for exceptions | `"Rifle"`, `"Trinity"`, or `"Bow (non-AoE bows and crossbows)"` |
| `UpgradeTypes` | N/A | N/A | `UpgradeType` | String | ❌ | Upgrade tags associated with the mod for categorization and to reflect the specific internal bonus it adds (sometimes localized description does not explain full functionality). Mods whose functionality are derived from Lua scripts (i.e. complex/unorthodox behavior) will not have this key set. This key is solely for mods that provide simple stat bonuses. | `GAMEPLAY_FACTION_DAMAGE` |

## Mod Collections

[[edit](/w/Module:Mods/data/doc?action=edit&section=2 "Edit Section using Source Editor:
Mod Collections")]

There are three main collections that store mod data:

* `DefaultUpgrades` - these are "innate" mods invisible in the modding screen. They include weapon [passives](/w/Passives "Passives"), [Signature Weapon](/w/Signature_Weapon "Signature Weapon") bonuses, and [Progenitor Bonus](/w/Progenitor_Bonus "Progenitor Bonus").
* `Sets` - [Set Mod](/w/Set_Mod "Set Mod") bonuses
* `Mods` - contains all mod data including deprecated and removed mods

## Mod Images

[[edit](/w/Module:Mods/data/doc?action=edit&section=3 "Edit Section using Source Editor:
Mod Images")]

:   *For an in-depth image styling guide, see [WARFRAME Wiki:Media Policy/Mod Images](/w/WARFRAME_Wiki:Media_Policy/Mod_Images "WARFRAME Wiki:Media Policy/Mod Images").*

Mod images without border styling, image filter, and description text can be sourced from [Public Export](/w/Public_Export "Public Export"). However, full mod images are NOT provided by Digital Extremes since they are generated within the engine (presumably they are modularly built to support different localizations and styling).[[1]](#cite_note-1)[[2]](#cite_note-2) There are two ways to source full mod images:

* Cropping high quality screenshot of mod from a [Chat](/w/Chat "Chat") link or [Trading](/w/Trading "Trading") preview
* Ripping from the game

### Programmatically Creating Mod Cards

[[edit](/w/Module:Mods/data/doc?action=edit&section=4 "Edit Section using Source Editor:
Programmatically Creating Mod Cards")]

It is possible to programmatically build mod cards using individual image assets sourced from [Public Export](/w/Public_Export "Public Export") (mod image) and [Warframe Arsenal Twitch Extension](/w/Warframe_Arsenal_Twitch_Extension "Warframe Arsenal Twitch Extension") (mod image frames and background). For example, see the following resources as reference for mimicking the [![](/images/thumb/SerrationMod.png/22px-SerrationMod.png?0b8ff)](/w/Serration "Serration") [Serration](/w/Serration "Serration") mod card:

* <https://overframe.gg/items/arsenal/626/serration/>
* <https://warframe.fandom.com/uk/wiki/Зубець> (Ukrainian Fandom wiki)

One benefit of this method is to be flexible to different localizations that WARFRAME supports. The same mod card template can be adapted to multiple languages if the localized mod name and descriptions are stored in this data store.

#### Assets

[[edit](/w/Module:Mods/data/doc?action=edit&section=5 "Edit Section using Source Editor:
Assets")]

:   *Main article: [Mod/Assets](/w/Mod/Assets "Mod/Assets")*

## Where To Find Mod Metadata

[[edit](/w/Module:Mods/data/doc?action=edit&section=6 "Edit Section using Source Editor:
Where To Find Mod Metadata")]

The in-game UI does not thoroughly present all the data and interactions that is provided from a mod (or any [Upgrade](/w/Upgrade "Upgrade") for that matter). Here are some methods and sources to get more insight on the internal mechanics on mods:

* [Public Export](/w/Public_Export "Public Export")'s `ExportUpgrades` manifest
* <https://overframe.gg/> has access to more metadata than what Digital Extremes provide to the public. This JSON data is cached locally on the client in these tags: `<script id="__NEXT_DATA__" type="application/json"></script>`
  + For example, for more metadata on [![](/images/thumb/SerrationMod.png/22px-SerrationMod.png?0b8ff)](/w/Serration "Serration") [Serration](/w/Serration "Serration"), go to <https://overframe.gg/items/arsenal/626/serration/> and inspect the HTML element on the page using your browser's development tools. The relevant metadata should be under the `<script id="__NEXT_DATA__" type="application/json"></script>` tags. If not, hard refresh the browser's cache so the underlying data is updated to reflect on the actual item.

    ```lua
    "data": {
        "ArtifactPolarity": "AP_ATTACK",
        "BaseDrain": "QA_MEDIUM",
        "ExcludeFromCodex": 0,
        "FusionLimit": "QA_VERY_HIGH",
        "Icon": "/Lotus/Interface/Cards/Images/Rifle/RifleDamageAmountMod.png",
        "IncludeInBoosterPack": 1,
        "ItemCompatibility": "/Lotus/Weapons/Tenno/Rifle/LotusRifle",
        "ItemCompatibilityLocTag": "/Lotus/Language/Items/RifleCategoryName",
        "LocalizeDescTag": "",
        "LocalizeTag": "/Lotus/Language/Items/RifleModDamageAmount",
        "MarketMode": "MM_HIDDEN",
        "ProductCategory": "Upgrades",
        "Rarity": "UNCOMMON",
        "RectangleIcon": 1,
        "Slotted": 0,
        "Upgrades": [{
                "AutoType": 1,
                "DamageType": "DT_ANY",
                "DisplayAsMultiplier": 0,
                "DisplayAsPercent": 1,
                "LocKeyWordScript": {
                    "Script": ""
                },
                "LocTag": "/Lotus/Language/Upgrades/WeaponDamageModDesc",
                "OperationType": "STACKING_MULTIPLY",
                "OverrideLocalization": 1,
                "ReverseValueSymbol": 0,
                "RoundTo": 0.1,
                "RoundingMode": "RM_ROUND",
                "SmallerIsBetter": 0,
                "SymbolFilter": "",
                "UpgradeObject": "",
                "UpgradeType": "WEAPON_DAMAGE_AMOUNT",
                "ValidModifiers": [],
                "ValidPostures": [],
                "ValidProcTypes": [],
                "ValidType": "",
                "Value": 0.15000001
            }]
        },
        "id": 626,
        "parent": "/Lotus/Types/Game/LotusArtifactUpgrades/BaseArtifactUpgrade",
        "parents": ["/Lotus/Types/Game/LotusArtifactUpgrades/BaseArtifactUpgrade", "/Lotus/Types/Game/LotusArtifactUpgrade"],
        "path": "/Lotus/Upgrades/Mods/Rifle/WeaponDamageAmountMod",
        "storeData": {
            "Giftable": 0,
            "ProductCategory": "Upgrades",
            "SearchTags": ["/Lotus/Language/Items/RifleCategoryName"],
            "SellingPrice": 500,
            "ShowInMarket": 0,
            "TypeName": "/Lotus/Upgrades/Mods/Rifle/WeaponDamageAmountMod"
        },
        "storeItemType": "/Lotus/StoreItems/Upgrades/Mods/Rifle/WeaponDamageAmountMod",
        "tag": "Mod",
        "texture": "/Lotus/Interface/Cards/Images/Rifle/RifleDamageAmountMod.jpg",
        "texture_new": "/Lotus/Interface/Cards/Images/Rifle/RifleDamageAmountMod.jpg"
    },
    ```
  + Adding some comments for context:

    ```lua
    "data": {
        "ArtifactPolarity": "AP_ATTACK", -- Mod polarity as stored as an string enum
        "BaseDrain": "QA_MEDIUM", -- Base mod capacity drain as stored as a string enum
        "ExcludeFromCodex": 0, -- Boolean value as an integer (0 or 1) to determine whether to hide mod from Codex or not
        "FusionLimit": "QA_VERY_HIGH", -- Mod's max rank as stored a a string enum
        "Icon": "/Lotus/Interface/Cards/Images/Rifle/RifleDamageAmountMod.png", -- Game's internal file path to the mod image
        "IncludeInBoosterPack": 1, -- Boolean value as an integer to determine if mod is transmutable or not
        "ItemCompatibility": "/Lotus/Weapons/Tenno/Rifle/LotusRifle", - Mod item compatibility as location to object definition
        "ItemCompatibilityLocTag": "/Lotus/Language/Items/RifleCategoryName", -- Location of mod item compatibility localization string (e.g. "Rifle")
        "LocalizeDescTag": "",
        "LocalizeTag": "/Lotus/Language/Items/RifleModDamageAmount", -- Location of localization string of mod description
        "MarketMode": "MM_HIDDEN", -- Whether or not mod is available in in-game market as a string enum
        "ProductCategory": "Upgrades", - Item category
        "Rarity": "UNCOMMON", - Mod rarity as a string enum
        "RectangleIcon": 1, -- Boolean value as an integer to determine whether or not mod image has a dimensions of a rectangle
        "Slotted": 0, -- Boolean value as an integer to determine if mod is installed
        "Upgrades": [{ -- Array of stat modifiers that the mod provides
                "AutoType": 1,
                "DamageType": "DT_ANY", -- If mod's effect provides damage stat modifiers, this will determine damage type that it will apply to as a string enum
                "DisplayAsMultiplier": 0,
                "DisplayAsPercent": 1,
                "LocKeyWordScript": {
                    "Script": ""
                },
                "LocTag": "/Lotus/Language/Upgrades/WeaponDamageModDesc", -- Location of localization string of stat modifier
                "OperationType": "STACKING_MULTIPLY", -- How stat modifier is applied to base stat and how it interacts with other similar stat modifiers as a string enum
                "OverrideLocalization": 1,
                "ReverseValueSymbol": 0,
                "RoundTo": 0.1,
                "RoundingMode": "RM_ROUND", -- Value rounding mode as a string enum
                "SmallerIsBetter": 0, -- Boolean value as an integer to determine if smaller stat modifier is a buff or not
                "SymbolFilter": "", -- Search filter for any symbols present in mod description (e.g. damage icons)
                "UpgradeObject": "",
                "UpgradeType": "WEAPON_DAMAGE_AMOUNT", -- Stat modifier as a string enum
                "ValidModifiers": [],
                "ValidPostures": [], -- Array of valid avatar movement states to trigger mod's effect
                "ValidProcTypes": [], -- Array of valid status effects to trigger mod's effect
                "ValidType": "",
                "Value": 0.15000001 -- Value of said stat modifier as a floating-point value
            }]
        },
        "id": 626,
        "parent": "/Lotus/Types/Game/LotusArtifactUpgrades/BaseArtifactUpgrade", -- Parent game object of mod for inheritance
        "parents": ["/Lotus/Types/Game/LotusArtifactUpgrades/BaseArtifactUpgrade", "/Lotus/Types/Game/LotusArtifactUpgrade"],
        "path": "/Lotus/Upgrades/Mods/Rifle/WeaponDamageAmountMod", -- Unique path to mod data
        "storeData": { -- In-game market data for mod
            "Giftable": 0,
            "ProductCategory": "Upgrades",
            "SearchTags": ["/Lotus/Language/Items/RifleCategoryName"],
            "SellingPrice": 500, -- Mod's sell price in Credits
            "ShowInMarket": 0,
            "TypeName": "/Lotus/Upgrades/Mods/Rifle/WeaponDamageAmountMod"
        },
        "storeItemType": "/Lotus/StoreItems/Upgrades/Mods/Rifle/WeaponDamageAmountMod",
        "tag": "Mod",
        "texture": "/Lotus/Interface/Cards/Images/Rifle/RifleDamageAmountMod.jpg",
        "texture_new": "/Lotus/Interface/Cards/Images/Rifle/RifleDamageAmountMod.jpg"
    },
    ```

## Data Validation

[[edit](/w/Module:Mods/data/doc?action=edit&section=7 "Edit Section using Source Editor:
Data Validation")]

### Checking for required keys

[[edit](/w/Module:Mods/data/doc?action=edit&section=8 "Edit Section using Source Editor:
Checking for required keys")]

**p.checkRequiredKeysExist(frame): There are a total of 818 key-value errors**

1. "[Ancient Fusion Core (Common)](/w/Ancient_Fusion_Core_(Common)?action=edit&redlink=1 "Ancient Fusion Core (Common) (page does not exist)")" is missing `BaseDrain`
2. "[Ancient Fusion Core (Common)](/w/Ancient_Fusion_Core_(Common)?action=edit&redlink=1 "Ancient Fusion Core (Common) (page does not exist)")" is missing `InternalName`
3. "[Ancient Fusion Core (Rare)](/w/Ancient_Fusion_Core_(Rare)?action=edit&redlink=1 "Ancient Fusion Core (Rare) (page does not exist)")" is missing `BaseDrain`
4. "[Ancient Fusion Core (Rare)](/w/Ancient_Fusion_Core_(Rare)?action=edit&redlink=1 "Ancient Fusion Core (Rare) (page does not exist)")" is missing `InternalName`
5. "[Ancient Fusion Core (Uncommon)](/w/Ancient_Fusion_Core_(Uncommon)?action=edit&redlink=1 "Ancient Fusion Core (Uncommon) (page does not exist)")" is missing `BaseDrain`
6. "[Ancient Fusion Core (Uncommon)](/w/Ancient_Fusion_Core_(Uncommon)?action=edit&redlink=1 "Ancient Fusion Core (Uncommon) (page does not exist)")" is missing `InternalName`
7. "[Fusion Core](/w/Fusion_Core "Fusion Core")" is missing `BaseDrain`
8. "[Fusion Core](/w/Fusion_Core "Fusion Core")" is missing `InternalName`
9. "[Landslide](/w/Landslide "Landslide")" is missing `DescriptionPlain`
10. "[Larva Burst](/w/Larva_Burst "Larva Burst")" is missing `DescriptionPlain`
11. "[Laser Sight](/w/Laser_Sight "Laser Sight")" is missing `DescriptionPlain`
12. "[Lashing Coil](/w/Lashing_Coil "Lashing Coil")" is missing `DescriptionPlain`
13. "[Lashta-Vak](/w/Lashta-Vak "Lashta-Vak")" is missing `DescriptionPlain`
14. "[Last Herald](/w/Last_Herald "Last Herald")" is missing `DescriptionPlain`
15. "[Lasting Covenant](/w/Lasting_Covenant "Lasting Covenant")" is missing `DescriptionPlain`
16. "[Lasting Purity](/w/Lasting_Purity "Lasting Purity")" is missing `DescriptionPlain`
17. "[Lasting Sting](/w/Lasting_Sting "Lasting Sting")" is missing `DescriptionPlain`
18. "[Leaded Gas](/w/Leaded_Gas "Leaded Gas")" is missing `DescriptionPlain`
19. "[Legendary Core](/w/Legendary_Core "Legendary Core")" is missing `DescriptionPlain`
20. "[Lethal Momentum](/w/Lethal_Momentum "Lethal Momentum")" is missing `DescriptionPlain`
21. "[Lethal Torrent](/w/Lethal_Torrent "Lethal Torrent")" is missing `DescriptionPlain`
22. "[Lie In Wait](/w/Lie_In_Wait "Lie In Wait")" is missing `DescriptionPlain`
23. "[Life Strike](/w/Life_Strike "Life Strike")" is missing `DescriptionPlain`
24. "[Lightning Dash](/w/Lightning_Dash "Lightning Dash")" is missing `DescriptionPlain`
25. "[Lightning Rod](/w/Lightning_Rod "Lightning Rod")" is missing `DescriptionPlain`
26. "[Lingering Torment](/w/Lingering_Torment "Lingering Torment")" is missing `DescriptionPlain`
27. "[Lingering Transmutation](/w/Lingering_Transmutation "Lingering Transmutation")" is missing `DescriptionPlain`
28. "[Link Fiber](/w/Link_Fiber "Link Fiber")" is missing `DescriptionPlain`
29. "[Link Redirection](/w/Link_Redirection "Link Redirection")" is missing `DescriptionPlain`
30. "[Link Vitality](/w/Link_Vitality "Link Vitality")" is missing `DescriptionPlain`
31. "[Live Wire](/w/Live_Wire "Live Wire")" is missing `DescriptionPlain`
32. "[Loaded Capacity](/w/Loaded_Capacity "Loaded Capacity")" is missing `DescriptionPlain`
33. "[Lock and Load](/w/Lock_and_Load "Lock and Load")" is missing `DescriptionPlain`
34. "[Lohk](/w/Lohk "Lohk")" is missing `DescriptionPlain`
35. "[Lohk Canticle](/w/Lohk_Canticle "Lohk Canticle")" is missing `DescriptionPlain`
36. "[Loose Chamber](/w/Loose_Chamber "Loose Chamber")" is missing `DescriptionPlain`
37. "[Loose Hatch](/w/Loose_Hatch "Loose Hatch")" is missing `DescriptionPlain`
38. "[Loose Magazine](/w/Loose_Magazine "Loose Magazine")" is missing `DescriptionPlain`
39. "[Loot Detector](/w/Loot_Detector "Loot Detector")" is missing `DescriptionPlain`
40. "[Looter](/w/Looter "Looter")" is missing `DescriptionPlain`
41. "[Lorun-Tash](/w/Lorun-Tash "Lorun-Tash")" is missing `DescriptionPlain`
42. "[Loyal Companion](/w/Loyal_Companion "Loyal Companion")" is missing `DescriptionPlain`
43. "[Loyal Merulina](/w/Loyal_Merulina "Loyal Merulina")" is missing `DescriptionPlain`
44. "[Loyal Retriever](/w/Loyal_Retriever "Loyal Retriever")" is missing `DescriptionPlain`
45. "[Lucky Shot](/w/Lucky_Shot "Lucky Shot")" is missing `DescriptionPlain`
46. "[Mach Crash](/w/Mach_Crash "Mach Crash")" is missing `DescriptionPlain`
47. "[Mad Stack](/w/Mad_Stack "Mad Stack")" is missing `DescriptionPlain`
48. "[Madurai Transmute Core](/w/Madurai_Transmute_Core "Madurai Transmute Core")" is missing `DescriptionPlain`
49. "[Mafic Rain](/w/Mafic_Rain "Mafic Rain")" is missing `DescriptionPlain`
50. "[Mag Locks](/w/Mag_Locks "Mag Locks")" is missing `DescriptionPlain`
51. "[Magazine Extension](/w/Magazine_Extension "Magazine Extension")" is missing `DescriptionPlain`
52. "[Magazine Warp](/w/Magazine_Warp "Magazine Warp")" is missing `DescriptionPlain`
53. "[Maglev](/w/Maglev "Maglev")" is missing `DescriptionPlain`
54. "[Magma Chamber](/w/Magma_Chamber "Magma Chamber")" is missing `DescriptionPlain`
55. "[Magnetic Capacity](/w/Magnetic_Capacity "Magnetic Capacity")" is missing `DescriptionPlain`
56. "[Magnetic Claws](/w/Magnetic_Claws "Magnetic Claws")" is missing `DescriptionPlain`
57. "[Magnetic Might](/w/Magnetic_Might "Magnetic Might")" is missing `DescriptionPlain`
58. "[Magnetic Rush](/w/Magnetic_Rush "Magnetic Rush")" is missing `DescriptionPlain`
59. "[Magnetic Strafe](/w/Magnetic_Strafe "Magnetic Strafe")" is missing `DescriptionPlain`
60. "[Magnetic Strike](/w/Magnetic_Strike "Magnetic Strike")" is missing `DescriptionPlain`
61. "[Magnetic Welt](/w/Magnetic_Welt "Magnetic Welt")" is missing `DescriptionPlain`
62. "[Magnetized Core](/w/Magnetized_Core "Magnetized Core")" is missing `DescriptionPlain`
63. "[Magnetized Cycle](/w/Magnetized_Cycle "Magnetized Cycle")" is missing `DescriptionPlain`
64. "[Magnetized Discharge](/w/Magnetized_Discharge "Magnetized Discharge")" is missing `DescriptionPlain`
65. "[Magnum Force](/w/Magnum_Force "Magnum Force")" is missing `DescriptionPlain`
66. "[Maim](/w/Maim "Maim")" is missing `DescriptionPlain`
67. "[Maiming Strike](/w/Maiming_Strike "Maiming Strike")" is missing `DescriptionPlain`
68. "[Malicious Code](/w/Malicious_Code "Malicious Code")" is missing `DescriptionPlain`
69. "[Malicious Raptor](/w/Malicious_Raptor "Malicious Raptor")" is missing `DescriptionPlain`
70. "[Malignant Force](/w/Malignant_Force "Malignant Force")" is missing `DescriptionPlain`
71. "[Manifold Bond](/w/Manifold_Bond "Manifold Bond")" is missing `DescriptionPlain`
72. "[Mark of the Beast](/w/Mark_of_the_Beast "Mark of the Beast")" is missing `DescriptionPlain`
73. "[Marked Target](/w/Marked_Target "Marked Target")" is missing `DescriptionPlain`
74. "[Martial Fury](/w/Martial_Fury "Martial Fury")" is missing `DescriptionPlain`
75. "[Martyr Symbiosis](/w/Martyr_Symbiosis "Martyr Symbiosis")" is missing `DescriptionPlain`
76. "[Master Key](/w/Master_Key "Master Key")" is missing `DescriptionPlain`
77. "[Master Thief](/w/Master_Thief "Master Thief")" is missing `DescriptionPlain`
78. "[Master's Edge](/w/Master%27s_Edge "Master's Edge")" is missing `DescriptionPlain`
79. "[Maul](/w/Maul "Maul")" is missing `DescriptionPlain`
80. "[Maximum Capacity](/w/Maximum_Capacity "Maximum Capacity")" is missing `DescriptionPlain`
81. "[Measured Burst](/w/Measured_Burst "Measured Burst")" is missing `DescriptionPlain`
82. "[Mecha Empowered](/w/Mecha_Empowered "Mecha Empowered")" is missing `DescriptionPlain`
83. "[Mecha Overdrive](/w/Mecha_Overdrive "Mecha Overdrive")" is missing `DescriptionPlain`
84. "[Mecha Pulse](/w/Mecha_Pulse "Mecha Pulse")" is missing `DescriptionPlain`
85. "[Mecha Recharge](/w/Mecha_Recharge "Mecha Recharge")" is missing `DescriptionPlain`
86. "[Medi-Pet Kit](/w/Medi-Pet_Kit "Medi-Pet Kit")" is missing `DescriptionPlain`
87. "[Medi-Ray](/w/Medi-Ray "Medi-Ray")" is missing `DescriptionPlain`
88. "[Melee Elementalist](/w/Melee_Elementalist "Melee Elementalist")" is missing `DescriptionPlain`
89. "[Melee Guidance](/w/Melee_Guidance "Melee Guidance")" is missing `DescriptionPlain`
90. "[Melee Prowess](/w/Melee_Prowess "Melee Prowess")" is missing `DescriptionPlain`
91. "[Mending Shot](/w/Mending_Shot "Mending Shot")" is missing `DescriptionPlain`
92. "[Mending Splinters](/w/Mending_Splinters "Mending Splinters")" is missing `DescriptionPlain`
93. "[Mentor's Legacy](/w/Mentor%27s_Legacy "Mentor's Legacy")" is missing `DescriptionPlain`
94. "[Merciless Gunfight](/w/Merciless_Gunfight "Merciless Gunfight")" is missing `DescriptionPlain`
95. "[Merulina Guardian](/w/Merulina_Guardian "Merulina Guardian")" is missing `DescriptionPlain`
96. "[Mesa's Waltz](/w/Mesa%27s_Waltz "Mesa's Waltz")" is missing `DescriptionPlain`
97. "[Mesmer Shield](/w/Mesmer_Shield "Mesmer Shield")" is missing `DescriptionPlain`
98. "[Metal Auger](/w/Metal_Auger "Metal Auger")" is missing `DescriptionPlain`
99. "[Metal Fiber](/w/Metal_Fiber "Metal Fiber")" is missing `DescriptionPlain`
100. "[Metamorphic Magazine](/w/Metamorphic_Magazine "Metamorphic Magazine")" is missing `DescriptionPlain`
101. "[Metem-Erun](/w/Metem-Erun "Metem-Erun")" is missing `DescriptionPlain`
102. "[Metem-Hakh](/w/Metem-Hakh "Metem-Hakh")" is missing `DescriptionPlain`
103. "[Meteor Crash](/w/Meteor_Crash "Meteor Crash")" is missing `DescriptionPlain`
104. "[Meteor Munitions](/w/Meteor_Munitions "Meteor Munitions")" is missing `DescriptionPlain`
105. "[Meticulous Aim](/w/Meticulous_Aim "Meticulous Aim")" is missing `DescriptionPlain`
106. "[Mind Freak](/w/Mind_Freak "Mind Freak")" is missing `DescriptionPlain`
107. "[Mischief](/w/Mischief "Mischief")" is missing `DescriptionPlain`
108. "[Mobilize](/w/Mobilize "Mobilize")" is missing `DescriptionPlain`
109. "[Modified Munitions](/w/Modified_Munitions "Modified Munitions")" is missing `DescriptionPlain`
110. "[Molecular Conversion](/w/Molecular_Conversion "Molecular Conversion")" is missing `DescriptionPlain`
111. "[Molecular Fission](/w/Molecular_Fission "Molecular Fission")" is missing `DescriptionPlain`
112. "[Molten Impact](/w/Molten_Impact "Molten Impact")" is missing `DescriptionPlain`
113. "[Momentary Pause](/w/Momentary_Pause "Momentary Pause")" is missing `DescriptionPlain`
114. "[Momentous Bond](/w/Momentous_Bond "Momentous Bond")" is missing `DescriptionPlain`
115. "[Morphic Transformer](/w/Morphic_Transformer "Morphic Transformer")" is missing `DescriptionPlain`
116. "[Mortal Conduct](/w/Mortal_Conduct "Mortal Conduct")" is missing `DescriptionPlain`
117. "[Motus Impact](/w/Motus_Impact "Motus Impact")" is missing `DescriptionPlain`
118. "[Motus Setup](/w/Motus_Setup "Motus Setup")" is missing `DescriptionPlain`
119. "[Motus Signal](/w/Motus_Signal "Motus Signal")" is missing `DescriptionPlain`
120. "[Mountain's Edge](/w/Mountain%27s_Edge "Mountain's Edge")" is missing `DescriptionPlain`
121. "[Munitions Vortex](/w/Munitions_Vortex "Munitions Vortex")" is missing `DescriptionPlain`
122. "[Muzzle Flash](/w/Muzzle_Flash "Muzzle Flash")" is missing `DescriptionPlain`
123. "[Mystic Bond](/w/Mystic_Bond "Mystic Bond")" is missing `DescriptionPlain`
124. "[Nano-Applicator](/w/Nano-Applicator "Nano-Applicator")" is missing `DescriptionPlain`
125. "[Napalm Grenades](/w/Napalm_Grenades "Napalm Grenades")" is missing `DescriptionPlain`
126. "[Naramon Transmute Core](/w/Naramon_Transmute_Core "Naramon Transmute Core")" is missing `DescriptionPlain`
127. "[Narrow Barrel](/w/Narrow_Barrel "Narrow Barrel")" is missing `DescriptionPlain`
128. "[Narrow Minded](/w/Narrow_Minded "Narrow Minded")" is missing `DescriptionPlain`
129. "[Natural Talent](/w/Natural_Talent "Natural Talent")" is missing `DescriptionPlain`
130. "[Nebula Bore](/w/Nebula_Bore "Nebula Bore")" is missing `DescriptionPlain`
131. "[Necramech Augur](/w/Necramech_Augur "Necramech Augur")" is missing `DescriptionPlain`
132. "[Necramech Aviator](/w/Necramech_Aviator "Necramech Aviator")" is missing `DescriptionPlain`
133. "[Necramech Blitz](/w/Necramech_Blitz "Necramech Blitz")" is missing `DescriptionPlain`
134. "[Necramech Continuity](/w/Necramech_Continuity "Necramech Continuity")" is missing `DescriptionPlain`
135. "[Necramech Deflection](/w/Necramech_Deflection "Necramech Deflection")" is missing `DescriptionPlain`
136. "[Necramech Drift](/w/Necramech_Drift "Necramech Drift")" is missing `DescriptionPlain`
137. "[Necramech Efficiency](/w/Necramech_Efficiency "Necramech Efficiency")" is missing `DescriptionPlain`
138. "[Necramech Enemy Sense](/w/Necramech_Enemy_Sense "Necramech Enemy Sense")" is missing `DescriptionPlain`
139. "[Necramech Flow](/w/Necramech_Flow "Necramech Flow")" is missing `DescriptionPlain`
140. "[Necramech Friction](/w/Necramech_Friction "Necramech Friction")" is missing `DescriptionPlain`
141. "[Necramech Fury](/w/Necramech_Fury "Necramech Fury")" is missing `DescriptionPlain`
142. "[Necramech Hydraulics](/w/Necramech_Hydraulics "Necramech Hydraulics")" is missing `DescriptionPlain`
143. "[Necramech Intensify](/w/Necramech_Intensify "Necramech Intensify")" is missing `DescriptionPlain`
144. "[Necramech Pressure Point](/w/Necramech_Pressure_Point "Necramech Pressure Point")" is missing `DescriptionPlain`
145. "[Necramech Rage](/w/Necramech_Rage "Necramech Rage")" is missing `DescriptionPlain`
146. "[Necramech Reach](/w/Necramech_Reach "Necramech Reach")" is missing `DescriptionPlain`
147. "[Necramech Rebuke](/w/Necramech_Rebuke "Necramech Rebuke")" is missing `DescriptionPlain`
148. "[Necramech Redirection](/w/Necramech_Redirection "Necramech Redirection")" is missing `DescriptionPlain`
149. "[Necramech Refuel](/w/Necramech_Refuel "Necramech Refuel")" is missing `DescriptionPlain`
150. "[Necramech Repair](/w/Necramech_Repair "Necramech Repair")" is missing `DescriptionPlain`
151. "[Necramech Seismic Wave](/w/Necramech_Seismic_Wave "Necramech Seismic Wave")" is missing `DescriptionPlain`
152. "[Necramech Slipstream](/w/Necramech_Slipstream "Necramech Slipstream")" is missing `DescriptionPlain`
153. "[Necramech Steel Fiber](/w/Necramech_Steel_Fiber "Necramech Steel Fiber")" is missing `DescriptionPlain`
154. "[Necramech Streamline](/w/Necramech_Streamline "Necramech Streamline")" is missing `DescriptionPlain`
155. "[Necramech Stretch](/w/Necramech_Stretch "Necramech Stretch")" is missing `DescriptionPlain`
156. "[Necramech Thrusters](/w/Necramech_Thrusters "Necramech Thrusters")" is missing `DescriptionPlain`
157. "[Necramech Vitality](/w/Necramech_Vitality "Necramech Vitality")" is missing `DescriptionPlain`
158. "[Necrophagic Vigor](/w/Necrophagic_Vigor "Necrophagic Vigor")" is missing `DescriptionPlain`
159. "[Negate](/w/Negate "Negate")" is missing `DescriptionPlain`
160. "[Negation Armor](/w/Negation_Armor "Negation Armor")" is missing `DescriptionPlain`
161. "[Negation Swarm](/w/Negation_Swarm "Negation Swarm")" is missing `DescriptionPlain`
162. "[Netra](/w/Netra "Netra")" is missing `DescriptionPlain`
163. "[Netra Invocation](/w/Netra_Invocation "Netra Invocation")" is missing `DescriptionPlain`
164. "[Neutralize](/w/Neutralize "Neutralize")" is missing `DescriptionPlain`
165. "[Neutralizing Justice](/w/Neutralizing_Justice "Neutralizing Justice")" is missing `DescriptionPlain`
166. "[Neutron Star](/w/Neutron_Star "Neutron Star")" is missing `DescriptionPlain`
167. "[Night Stalker](/w/Night_Stalker "Night Stalker")" is missing `DescriptionPlain`
168. "[Nightwatch Napalm](/w/Nightwatch_Napalm "Nightwatch Napalm")" is missing `DescriptionPlain`
169. "[Nira's Anguish](/w/Nira%27s_Anguish "Nira's Anguish")" is missing `DescriptionPlain`
170. "[Nira's Contempt](/w/Nira%27s_Contempt "Nira's Contempt")" is missing `DescriptionPlain`
171. "[Nira's Hatred](/w/Nira%27s_Hatred "Nira's Hatred")" is missing `DescriptionPlain`
172. "[Nitro Boost](/w/Nitro_Boost "Nitro Boost")" is missing `DescriptionPlain`
173. "[No Current Leap](/w/No_Current_Leap "No Current Leap")" is missing `DescriptionPlain`
174. "[No Return](/w/No_Return "No Return")" is missing `DescriptionPlain`
175. "[Noble Cadence](/w/Noble_Cadence "Noble Cadence")" is missing `DescriptionPlain`
176. "[Noctua Swarm](/w/Noctua_Swarm "Noctua Swarm")" is missing `DescriptionPlain`
177. "[North Wind](/w/North_Wind "North Wind")" is missing `DescriptionPlain`
178. "[Null Audit](/w/Null_Audit "Null Audit")" is missing `DescriptionPlain`
179. "[Odomedic](/w/Odomedic "Odomedic")" is missing `DescriptionPlain`
180. "[Omikuji's Fortune](/w/Omikuji%27s_Fortune "Omikuji's Fortune")" is missing `DescriptionPlain`
181. "[Omn-Evi](/w/Omn-Evi "Omn-Evi")" is missing `DescriptionPlain`
182. "[Onslaught Matrix](/w/Onslaught_Matrix "Onslaught Matrix")" is missing `DescriptionPlain`
183. "[Opportunity's Reach](/w/Opportunity%27s_Reach "Opportunity's Reach")" is missing `DescriptionPlain`
184. "[Ordnance Cheap Shot](/w/Ordnance_Cheap_Shot "Ordnance Cheap Shot")" is missing `DescriptionPlain`
185. "[Ordnance Velocity](/w/Ordnance_Velocity "Ordnance Velocity")" is missing `DescriptionPlain`
186. "[Ore Gaze](/w/Ore_Gaze "Ore Gaze")" is missing `DescriptionPlain`
187. "[Organ Shatter](/w/Organ_Shatter "Organ Shatter")" is missing `DescriptionPlain`
188. "[Orgone Tuning Matrix](/w/Orgone_Tuning_Matrix "Orgone Tuning Matrix")" is missing `DescriptionPlain`
189. "[Oull](/w/Oull "Oull")" is missing `DescriptionPlain`
190. "[Out Of Sight](/w/Out_Of_Sight "Out Of Sight")" is missing `DescriptionPlain`
191. "[Overcharge Detectors](/w/Overcharge_Detectors "Overcharge Detectors")" is missing `DescriptionPlain`
192. "[Overcharged](/w/Overcharged "Overcharged")" is missing `DescriptionPlain`
193. "[Overextended](/w/Overextended "Overextended")" is missing `DescriptionPlain`
194. "[Overkill](/w/Overkill "Overkill")" is missing `DescriptionPlain`
195. "[Overloader](/w/Overloader "Overloader")" is missing `DescriptionPlain`
196. "[Overpressured Rounds](/w/Overpressured_Rounds "Overpressured Rounds")" is missing `DescriptionPlain`
197. "[Overview](/w/Overview "Overview")" is missing `DescriptionPlain`
198. "[Pacifying Bolts](/w/Pacifying_Bolts "Pacifying Bolts")" is missing `DescriptionPlain`
199. "[Pack Leader](/w/Pack_Leader "Pack Leader")" is missing `DescriptionPlain`
200. "[Pain Points](/w/Pain_Points "Pain Points")" is missing `DescriptionPlain`
201. "[Pain Threshold](/w/Pain_Threshold "Pain Threshold")" is missing `DescriptionPlain`
202. "[Parallax Scope](/w/Parallax_Scope "Parallax Scope")" is missing `DescriptionPlain`
203. "[Paralytic Spores](/w/Paralytic_Spores "Paralytic Spores")" is missing `DescriptionPlain`
204. "[Parasitic Vitality](/w/Parasitic_Vitality "Parasitic Vitality")" is missing `DescriptionPlain`
205. "[Parry](/w/Parry "Parry")" is missing `DescriptionPlain`
206. "[Particle Ram](/w/Particle_Ram "Particle Ram")" is missing `DescriptionPlain`
207. "[Partitioned Mallet](/w/Partitioned_Mallet "Partitioned Mallet")" is missing `DescriptionPlain`
208. "[Patagium](/w/Patagium "Patagium")" is missing `DescriptionPlain`
209. "[Path of Statues](/w/Path_of_Statues "Path of Statues")" is missing `DescriptionPlain`
210. "[Pathogen Rounds](/w/Pathogen_Rounds "Pathogen Rounds")" is missing `DescriptionPlain`
211. "[Peaceful Provocation](/w/Peaceful_Provocation "Peaceful Provocation")" is missing `DescriptionPlain`
212. "[Peculiar Audience](/w/Peculiar_Audience "Peculiar Audience")" is missing `DescriptionPlain`
213. "[Peculiar Bloom](/w/Peculiar_Bloom "Peculiar Bloom")" is missing `DescriptionPlain`
214. "[Peculiar End](/w/Peculiar_End "Peculiar End")" is missing `DescriptionPlain`
215. "[Peculiar Growth](/w/Peculiar_Growth "Peculiar Growth")" is missing `DescriptionPlain`
216. "[Perfect Balance](/w/Perfect_Balance "Perfect Balance")" is missing `DescriptionPlain`
217. "[Perpetual Agony](/w/Perpetual_Agony "Perpetual Agony")" is missing `DescriptionPlain`
218. "[Persistent Posture](/w/Persistent_Posture "Persistent Posture")" is missing `DescriptionPlain`
219. "[Phoenix Blaze](/w/Phoenix_Blaze "Phoenix Blaze")" is missing `DescriptionPlain`
220. "[Phoenix Renewal](/w/Phoenix_Renewal "Phoenix Renewal")" is missing `DescriptionPlain`
221. "[Photon Overcharge](/w/Photon_Overcharge "Photon Overcharge")" is missing `DescriptionPlain`
222. "[Photon Repeater](/w/Photon_Repeater "Photon Repeater")" is missing `DescriptionPlain`
223. "[Physique](/w/Physique "Physique")" is missing `DescriptionPlain`
224. "[Piercing Caliber](/w/Piercing_Caliber "Piercing Caliber")" is missing `DescriptionPlain`
225. "[Piercing Fury](/w/Piercing_Fury "Piercing Fury")" is missing `DescriptionPlain`
226. "[Piercing Hit](/w/Piercing_Hit "Piercing Hit")" is missing `DescriptionPlain`
227. "[Piercing Navigator](/w/Piercing_Navigator "Piercing Navigator")" is missing `DescriptionPlain`
228. "[Piercing Roar](/w/Piercing_Roar "Piercing Roar")" is missing `DescriptionPlain`
229. "[Piercing Step](/w/Piercing_Step "Piercing Step")" is missing `DescriptionPlain`
230. "[Pilfering Strangledome](/w/Pilfering_Strangledome "Pilfering Strangledome")" is missing `DescriptionPlain`
231. "[Pilfering Swarm](/w/Pilfering_Swarm "Pilfering Swarm")" is missing `DescriptionPlain`
232. "[Pinnacle Pack Equilibrium](/w/Pinnacle_Pack_Equilibrium?action=edit&redlink=1 "Pinnacle Pack Equilibrium (page does not exist)")" is missing `DescriptionPlain`
233. "[Pistol Acuity](/w/Pistol_Acuity "Pistol Acuity")" is missing `DescriptionPlain`
234. "[Pistol Ammo Mutation](/w/Pistol_Ammo_Mutation "Pistol Ammo Mutation")" is missing `DescriptionPlain`
235. "[Pistol Amp](/w/Pistol_Amp "Pistol Amp")" is missing `DescriptionPlain`
236. "[Pistol Elementalist](/w/Pistol_Elementalist "Pistol Elementalist")" is missing `DescriptionPlain`
237. "[Pistol Gambit](/w/Pistol_Gambit "Pistol Gambit")" is missing `DescriptionPlain`
238. "[Pistol Pestilence](/w/Pistol_Pestilence "Pistol Pestilence")" is missing `DescriptionPlain`
239. "[Pistol Scavenger](/w/Pistol_Scavenger "Pistol Scavenger")" is missing `DescriptionPlain`
240. "[Plan B](/w/Plan_B "Plan B")" is missing `DescriptionPlain`
241. "[Point Attraction](/w/Point_Attraction "Point Attraction")" is missing `DescriptionPlain`
242. "[Point Blank](/w/Point_Blank "Point Blank")" is missing `DescriptionPlain`
243. "[Point Strike](/w/Point_Strike "Point Strike")" is missing `DescriptionPlain`
244. "[Pointed Wind](/w/Pointed_Wind "Pointed Wind")" is missing `DescriptionPlain`
245. "[Poisonous Sting](/w/Poisonous_Sting "Poisonous Sting")" is missing `DescriptionPlain`
246. "[Polar Magazine](/w/Polar_Magazine "Polar Magazine")" is missing `DescriptionPlain`
247. "[Pool of Life](/w/Pool_of_Life "Pool of Life")" is missing `DescriptionPlain`
248. "[Pop Top](/w/Pop_Top "Pop Top")" is missing `DescriptionPlain`
249. "[Poppin' Vert](/w/Poppin%27_Vert "Poppin' Vert")" is missing `DescriptionPlain`
250. "[Pounce](/w/Pounce "Pounce")" is missing `DescriptionPlain`
251. "[Power Donation](/w/Power_Donation "Power Donation")" is missing `DescriptionPlain`
252. "[Power Drain](/w/Power_Drain "Power Drain")" is missing `DescriptionPlain`
253. "[Power Drift](/w/Power_Drift "Power Drift")" is missing `DescriptionPlain`
254. "[Power Throw](/w/Power_Throw "Power Throw")" is missing `DescriptionPlain`
255. "[Power of Three](/w/Power_of_Three "Power of Three")" is missing `DescriptionPlain`
256. "[Precision Conditioning](/w/Precision_Conditioning "Precision Conditioning")" is missing `DescriptionPlain`
257. "[Precision Intensify](/w/Precision_Intensify "Precision Intensify")" is missing `DescriptionPlain`
258. "[Precision Munition](/w/Precision_Munition "Precision Munition")" is missing `DescriptionPlain`
259. "[Precision Strike](/w/Precision_Strike "Precision Strike")" is missing `DescriptionPlain`
260. "[Predator](/w/Predator "Predator")" is missing `DescriptionPlain`
261. "[Preparation](/w/Preparation "Preparation")" is missing `DescriptionPlain`
262. "[Pressure Point](/w/Pressure_Point "Pressure Point")" is missing `DescriptionPlain`
263. "[Pressurized Magazine](/w/Pressurized_Magazine "Pressurized Magazine")" is missing `DescriptionPlain`
264. "[Prey of Dynar](/w/Prey_of_Dynar "Prey of Dynar")" is missing `DescriptionPlain`
265. "[Primal Fury](/w/Primal_Fury "Primal Fury")" is missing `DescriptionPlain`
266. "[Primal Rage](/w/Primal_Rage "Primal Rage")" is missing `DescriptionPlain`
267. "[Primary Acuity](/w/Primary_Acuity "Primary Acuity")" is missing `DescriptionPlain`
268. "[Primed Ammo Chain](/w/Primed_Ammo_Chain "Primed Ammo Chain")" is missing `DescriptionPlain`
269. "[Primed Ammo Stock](/w/Primed_Ammo_Stock "Primed Ammo Stock")" is missing `DescriptionPlain`
270. "[Primed Animal Instinct](/w/Primed_Animal_Instinct "Primed Animal Instinct")" is missing `DescriptionPlain`
271. "[Primed Bane of Corpus](/w/Primed_Bane_of_Corpus "Primed Bane of Corpus")" is missing `DescriptionPlain`
272. "[Primed Bane of Grineer](/w/Primed_Bane_of_Grineer "Primed Bane of Grineer")" is missing `DescriptionPlain`
273. "[Primed Bane of Infested](/w/Primed_Bane_of_Infested "Primed Bane of Infested")" is missing `DescriptionPlain`
274. "[Primed Bane of Orokin](/w/Primed_Bane_of_Orokin "Primed Bane of Orokin")" is missing `DescriptionPlain`
275. "[Primed Bane of The Murmur](/w/Primed_Bane_of_The_Murmur "Primed Bane of The Murmur")" is missing `DescriptionPlain`
276. "[Primed Chamber](/w/Primed_Chamber "Primed Chamber")" is missing `DescriptionPlain`
277. "[Primed Charged Shell](/w/Primed_Charged_Shell "Primed Charged Shell")" is missing `DescriptionPlain`
278. "[Primed Chilling Grasp](/w/Primed_Chilling_Grasp "Primed Chilling Grasp")" is missing `DescriptionPlain`
279. "[Primed Cleanse Corpus](/w/Primed_Cleanse_Corpus "Primed Cleanse Corpus")" is missing `DescriptionPlain`
280. "[Primed Cleanse Grineer](/w/Primed_Cleanse_Grineer "Primed Cleanse Grineer")" is missing `DescriptionPlain`
281. "[Primed Cleanse Infested](/w/Primed_Cleanse_Infested "Primed Cleanse Infested")" is missing `DescriptionPlain`
282. "[Primed Cleanse Orokin](/w/Primed_Cleanse_Orokin "Primed Cleanse Orokin")" is missing `DescriptionPlain`
283. "[Primed Cleanse The Murmur](/w/Primed_Cleanse_The_Murmur "Primed Cleanse The Murmur")" is missing `DescriptionPlain`
284. "[Primed Combustion Rounds](/w/Primed_Combustion_Rounds "Primed Combustion Rounds")" is missing `DescriptionPlain`
285. "[Primed Continuity](/w/Primed_Continuity "Primed Continuity")" is missing `DescriptionPlain`
286. "[Primed Convulsion](/w/Primed_Convulsion "Primed Convulsion")" is missing `DescriptionPlain`
287. "[Primed Counterbalance](/w/Primed_Counterbalance "Primed Counterbalance")" is missing `DescriptionPlain`
288. "[Primed Cryo Rounds](/w/Primed_Cryo_Rounds "Primed Cryo Rounds")" is missing `DescriptionPlain`
289. "[Primed Deadly Efficiency](/w/Primed_Deadly_Efficiency "Primed Deadly Efficiency")" is missing `DescriptionPlain`
290. "[Primed Dual Rounds](/w/Primed_Dual_Rounds "Primed Dual Rounds")" is missing `DescriptionPlain`
291. "[Primed Expel Corpus](/w/Primed_Expel_Corpus "Primed Expel Corpus")" is missing `DescriptionPlain`
292. "[Primed Expel Grineer](/w/Primed_Expel_Grineer "Primed Expel Grineer")" is missing `DescriptionPlain`
293. "[Primed Expel Infested](/w/Primed_Expel_Infested "Primed Expel Infested")" is missing `DescriptionPlain`
294. "[Primed Expel Orokin](/w/Primed_Expel_Orokin "Primed Expel Orokin")" is missing `DescriptionPlain`
295. "[Primed Expel The Murmur](/w/Primed_Expel_The_Murmur "Primed Expel The Murmur")" is missing `DescriptionPlain`
296. "[Primed Fast Hands](/w/Primed_Fast_Hands "Primed Fast Hands")" is missing `DescriptionPlain`
297. "[Primed Fever Strike](/w/Primed_Fever_Strike "Primed Fever Strike")" is missing `DescriptionPlain`
298. "[Primed Firestorm](/w/Primed_Firestorm "Primed Firestorm")" is missing `DescriptionPlain`
299. "[Primed Flow](/w/Primed_Flow "Primed Flow")" is missing `DescriptionPlain`
300. "[Primed Fulmination](/w/Primed_Fulmination "Primed Fulmination")" is missing `DescriptionPlain`
301. "[Primed Fury](/w/Primed_Fury "Primed Fury")" is missing `DescriptionPlain`
302. "[Primed Heated Charge](/w/Primed_Heated_Charge "Primed Heated Charge")" is missing `DescriptionPlain`
303. "[Primed Heavy Trauma](/w/Primed_Heavy_Trauma "Primed Heavy Trauma")" is missing `DescriptionPlain`
304. "[Primed Magazine Warp](/w/Primed_Magazine_Warp "Primed Magazine Warp")" is missing `DescriptionPlain`
305. "[Primed Morphic Transformer](/w/Primed_Morphic_Transformer "Primed Morphic Transformer")" is missing `DescriptionPlain`
306. "[Primed Pack Leader](/w/Primed_Pack_Leader "Primed Pack Leader")" is missing `DescriptionPlain`
307. "[Primed Pistol Ammo Mutation](/w/Primed_Pistol_Ammo_Mutation "Primed Pistol Ammo Mutation")" is missing `DescriptionPlain`
308. "[Primed Pistol Gambit](/w/Primed_Pistol_Gambit "Primed Pistol Gambit")" is missing `DescriptionPlain`
309. "[Primed Point Blank](/w/Primed_Point_Blank "Primed Point Blank")" is missing `DescriptionPlain`
310. "[Primed Polar Magazine](/w/Primed_Polar_Magazine "Primed Polar Magazine")" is missing `DescriptionPlain`
311. "[Primed Pressure Point](/w/Primed_Pressure_Point "Primed Pressure Point")" is missing `DescriptionPlain`
312. "[Primed Quickdraw](/w/Primed_Quickdraw "Primed Quickdraw")" is missing `DescriptionPlain`
313. "[Primed Ravage](/w/Primed_Ravage "Primed Ravage")" is missing `DescriptionPlain`
314. "[Primed Reach](/w/Primed_Reach "Primed Reach")" is missing `DescriptionPlain`
315. "[Primed Redirection](/w/Primed_Redirection "Primed Redirection")" is missing `DescriptionPlain`
316. "[Primed Regen](/w/Primed_Regen "Primed Regen")" is missing `DescriptionPlain`
317. "[Primed Rifle Ammo Mutation](/w/Primed_Rifle_Ammo_Mutation "Primed Rifle Ammo Mutation")" is missing `DescriptionPlain`
318. "[Primed Rubedo-Lined Barrel](/w/Primed_Rubedo-Lined_Barrel "Primed Rubedo-Lined Barrel")" is missing `DescriptionPlain`
319. "[Primed Shotgun Ammo Mutation](/w/Primed_Shotgun_Ammo_Mutation "Primed Shotgun Ammo Mutation")" is missing `DescriptionPlain`
320. "[Primed Shred](/w/Primed_Shred "Primed Shred")" is missing `DescriptionPlain`
321. "[Primed Slip Magazine](/w/Primed_Slip_Magazine "Primed Slip Magazine")" is missing `DescriptionPlain`
322. "[Primed Smite Corpus](/w/Primed_Smite_Corpus "Primed Smite Corpus")" is missing `DescriptionPlain`
323. "[Primed Smite Grineer](/w/Primed_Smite_Grineer "Primed Smite Grineer")" is missing `DescriptionPlain`
324. "[Primed Smite Infested](/w/Primed_Smite_Infested "Primed Smite Infested")" is missing `DescriptionPlain`
325. "[Primed Smite Orokin](/w/Primed_Smite_Orokin "Primed Smite Orokin")" is missing `DescriptionPlain`
326. "[Primed Smite The Murmur](/w/Primed_Smite_The_Murmur "Primed Smite The Murmur")" is missing `DescriptionPlain`
327. "[Primed Sniper Ammo Mutation](/w/Primed_Sniper_Ammo_Mutation "Primed Sniper Ammo Mutation")" is missing `DescriptionPlain`
328. "[Primed Stabilizer](/w/Primed_Stabilizer "Primed Stabilizer")" is missing `DescriptionPlain`
329. "[Primed Steady Hands](/w/Primed_Steady_Hands "Primed Steady Hands")" is missing `DescriptionPlain`
330. "[Primed Sure Footed](/w/Primed_Sure_Footed "Primed Sure Footed")" is missing `DescriptionPlain`
331. "[Primed Tactical Pump](/w/Primed_Tactical_Pump "Primed Tactical Pump")" is missing `DescriptionPlain`
332. "[Primed Target Cracker](/w/Primed_Target_Cracker "Primed Target Cracker")" is missing `DescriptionPlain`
333. "[Primed Venomous Clip](/w/Primed_Venomous_Clip "Primed Venomous Clip")" is missing `DescriptionPlain`
334. "[Primed Vigor](/w/Primed_Vigor "Primed Vigor")" is missing `DescriptionPlain`
335. "[Primo Flair](/w/Primo_Flair "Primo Flair")" is missing `DescriptionPlain`
336. "[Prism Guard](/w/Prism_Guard "Prism Guard")" is missing `DescriptionPlain`
337. "[Prismatic Companion](/w/Prismatic_Companion "Prismatic Companion")" is missing `DescriptionPlain`
338. "[Prize Kill](/w/Prize_Kill "Prize Kill")" is missing `DescriptionPlain`
339. "[Proboscis](/w/Proboscis "Proboscis")" is missing `DescriptionPlain`
340. "[Prolonged Paralysis](/w/Prolonged_Paralysis "Prolonged Paralysis")" is missing `DescriptionPlain`
341. "[Prosperous Retriever](/w/Prosperous_Retriever "Prosperous Retriever")" is missing `DescriptionPlain`
342. "[Protect](/w/Protect "Protect")" is missing `DescriptionPlain`
343. "[Protective Shots](/w/Protective_Shots "Protective Shots")" is missing `DescriptionPlain`
344. "[Protector Posture](/w/Protector_Posture "Protector Posture")" is missing `DescriptionPlain`
345. "[Proton Jet](/w/Proton_Jet "Proton Jet")" is missing `DescriptionPlain`
346. "[Proton Pulse](/w/Proton_Pulse "Proton Pulse")" is missing `DescriptionPlain`
347. "[Proton Snap](/w/Proton_Snap "Proton Snap")" is missing `DescriptionPlain`
348. "[Prototype Shock Coils](/w/Prototype_Shock_Coils "Prototype Shock Coils")" is missing `DescriptionPlain`
349. "[Provoked](/w/Provoked "Provoked")" is missing `DescriptionPlain`
350. "[Pummel](/w/Pummel "Pummel")" is missing `DescriptionPlain`
351. "[Purging Slash](/w/Purging_Slash "Purging Slash")" is missing `DescriptionPlain`
352. "[Purifying Flames](/w/Purifying_Flames "Purifying Flames")" is missing `DescriptionPlain`
353. "[Push & Pull](/w/Push_%26_Pull "Push & Pull")" is missing `DescriptionPlain`
354. "[Pyroclastic Flow](/w/Pyroclastic_Flow "Pyroclastic Flow")" is missing `DescriptionPlain`
355. "[Quaking Hand](/w/Quaking_Hand "Quaking Hand")" is missing `DescriptionPlain`
356. "[Quasar Drill](/w/Quasar_Drill "Quasar Drill")" is missing `DescriptionPlain`
357. "[Quick Charge](/w/Quick_Charge "Quick Charge")" is missing `DescriptionPlain`
358. "[Quick Correct](/w/Quick_Correct "Quick Correct")" is missing `DescriptionPlain`
359. "[Quick Escape](/w/Quick_Escape "Quick Escape")" is missing `DescriptionPlain`
360. "[Quick Reload](/w/Quick_Reload "Quick Reload")" is missing `DescriptionPlain`
361. "[Quick Return](/w/Quick_Return "Quick Return")" is missing `DescriptionPlain`
362. "[Quick Thinking](/w/Quick_Thinking "Quick Thinking")" is missing `DescriptionPlain`
363. "[Quickdraw](/w/Quickdraw "Quickdraw")" is missing `DescriptionPlain`
364. "[Quickening](/w/Quickening "Quickening")" is missing `DescriptionPlain`
365. "[Quicklock](/w/Quicklock "Quicklock")" is missing `DescriptionPlain`
366. "[Radiant Finish](/w/Radiant_Finish "Radiant Finish")" is missing `DescriptionPlain`
367. "[Radiated Reload](/w/Radiated_Reload "Radiated Reload")" is missing `DescriptionPlain`
368. "[Radon Claws](/w/Radon_Claws "Radon Claws")" is missing `DescriptionPlain`
369. "[Rage](/w/Rage "Rage")" is missing `DescriptionPlain`
370. "[Raider Matrix](/w/Raider_Matrix "Raider Matrix")" is missing `DescriptionPlain`
371. "[Rail Guards](/w/Rail_Guards "Rail Guards")" is missing `DescriptionPlain`
372. "[Rakhali's Charge](/w/Rakhali%27s_Charge "Rakhali's Charge")" is missing `DescriptionPlain`
373. "[Range Advantage](/w/Range_Advantage "Range Advantage")" is missing `DescriptionPlain`
374. "[Rapid Resilience](/w/Rapid_Resilience "Rapid Resilience")" is missing `DescriptionPlain`
375. "[Ravage](/w/Ravage "Ravage")" is missing `DescriptionPlain`
376. "[Ravenous Wraith](/w/Ravenous_Wraith "Ravenous Wraith")" is missing `DescriptionPlain`
377. "[Razor Mortar](/w/Razor_Mortar "Razor Mortar")" is missing `DescriptionPlain`
378. "[Razor Munitions](/w/Razor_Munitions "Razor Munitions")" is missing `DescriptionPlain`
379. "[Razor Shot](/w/Razor_Shot "Razor Shot")" is missing `DescriptionPlain`
380. "[Razorwing](/w/Razorwing "Razorwing")" is missing `DescriptionPlain`
381. "[Razorwing Blitz](/w/Razorwing_Blitz "Razorwing Blitz")" is missing `DescriptionPlain`
382. "[Reach](/w/Reach "Reach")" is missing `DescriptionPlain`
383. "[Reactive Storm](/w/Reactive_Storm "Reactive Storm")" is missing `DescriptionPlain`
384. "[Ready Steel](/w/Ready_Steel "Ready Steel")" is missing `DescriptionPlain`
385. "[Reaping Chakram](/w/Reaping_Chakram "Reaping Chakram")" is missing `DescriptionPlain`
386. "[Reaping Spiral](/w/Reaping_Spiral "Reaping Spiral")" is missing `DescriptionPlain`
387. "[Reawaken](/w/Reawaken "Reawaken")" is missing `DescriptionPlain`
388. "[Rebound](/w/Rebound "Rebound")" is missing `DescriptionPlain`
389. "[Recharge Barrier](/w/Recharge_Barrier "Recharge Barrier")" is missing `DescriptionPlain`
390. "[Recover](/w/Recover "Recover")" is missing `DescriptionPlain`
391. "[Recrystalize](/w/Recrystalize "Recrystalize")" is missing `DescriptionPlain`
392. "[Recuperate](/w/Recuperate "Recuperate")" is missing `DescriptionPlain`
393. "[Redirection](/w/Redirection "Redirection")" is missing `DescriptionPlain`
394. "[Redline Barrage](/w/Redline_Barrage "Redline Barrage")" is missing `DescriptionPlain`
395. "[Reflect](/w/Reflect "Reflect")" is missing `DescriptionPlain`
396. "[Reflection](/w/Reflection "Reflection")" is missing `DescriptionPlain`
397. "[Reflex Coil](/w/Reflex_Coil "Reflex Coil")" is missing `DescriptionPlain`
398. "[Reflex Denial](/w/Reflex_Denial "Reflex Denial")" is missing `DescriptionPlain`
399. "[Reflex Draw](/w/Reflex_Draw "Reflex Draw")" is missing `DescriptionPlain`
400. "[Reflex Guard](/w/Reflex_Guard "Reflex Guard")" is missing `DescriptionPlain`
401. "[Regen](/w/Regen "Regen")" is missing `DescriptionPlain`
402. "[Regenerating Vitality](/w/Regenerating_Vitality "Regenerating Vitality")" is missing `DescriptionPlain`
403. "[Regenerative Molt](/w/Regenerative_Molt "Regenerative Molt")" is missing `DescriptionPlain`
404. "[Reinforced Bond](/w/Reinforced_Bond "Reinforced Bond")" is missing `DescriptionPlain`
405. "[Reinforcing Stomp](/w/Reinforcing_Stomp "Reinforcing Stomp")" is missing `DescriptionPlain`
406. "[Rejuvenation](/w/Rejuvenation "Rejuvenation")" is missing `DescriptionPlain`
407. "[Relentless Assault](/w/Relentless_Assault "Relentless Assault")" is missing `DescriptionPlain`
408. "[Relentless Combination](/w/Relentless_Combination "Relentless Combination")" is missing `DescriptionPlain`
409. "[Rending Crane](/w/Rending_Crane "Rending Crane")" is missing `DescriptionPlain`
410. "[Rending Strike](/w/Rending_Strike "Rending Strike")" is missing `DescriptionPlain`
411. "[Rending Turn](/w/Rending_Turn "Rending Turn")" is missing `DescriptionPlain`
412. "[Rending Wind](/w/Rending_Wind "Rending Wind")" is missing `DescriptionPlain`
413. "[Repair Dispensary](/w/Repair_Dispensary "Repair Dispensary")" is missing `DescriptionPlain`
414. "[Repair Kit](/w/Repair_Kit "Repair Kit")" is missing `DescriptionPlain`
415. "[Repeater Clip](/w/Repeater_Clip "Repeater Clip")" is missing `DescriptionPlain`
416. "[Repo Audit](/w/Repo_Audit "Repo Audit")" is missing `DescriptionPlain`
417. "[Reroot Rampage](/w/Reroot_Rampage "Reroot Rampage")" is missing `DescriptionPlain`
418. "[Resolute Focus](/w/Resolute_Focus "Resolute Focus")" is missing `DescriptionPlain`
419. "[Resonance](/w/Resonance "Resonance")" is missing `DescriptionPlain`
420. "[Resonating Quake](/w/Resonating_Quake "Resonating Quake")" is missing `DescriptionPlain`
421. "[Resourceful Retriever](/w/Resourceful_Retriever "Resourceful Retriever")" is missing `DescriptionPlain`
422. "[Restorative Bond](/w/Restorative_Bond "Restorative Bond")" is missing `DescriptionPlain`
423. "[Retribution](/w/Retribution "Retribution")" is missing `DescriptionPlain`
424. "[Retrieve](/w/Retrieve "Retrieve")" is missing `DescriptionPlain`
425. "[Revealing Spores](/w/Revealing_Spores "Revealing Spores")" is missing `DescriptionPlain`
426. "[Revenge](/w/Revenge "Revenge")" is missing `DescriptionPlain`
427. "[Reverse Rotorswell](/w/Reverse_Rotorswell "Reverse Rotorswell")" is missing `DescriptionPlain`
428. "[Revo Reducer](/w/Revo_Reducer "Revo Reducer")" is missing `DescriptionPlain`
429. "[Rhythm Guard](/w/Rhythm_Guard "Rhythm Guard")" is missing `DescriptionPlain`
430. "[Rifle Ammo Mutation](/w/Rifle_Ammo_Mutation "Rifle Ammo Mutation")" is missing `DescriptionPlain`
431. "[Rifle Amp](/w/Rifle_Amp "Rifle Amp")" is missing `DescriptionPlain`
432. "[Rifle Aptitude](/w/Rifle_Aptitude "Rifle Aptitude")" is missing `DescriptionPlain`
433. "[Rifle Elementalist](/w/Rifle_Elementalist "Rifle Elementalist")" is missing `DescriptionPlain`
434. "[Rifle Scavenger](/w/Rifle_Scavenger "Rifle Scavenger")" is missing `DescriptionPlain`
435. "[Rift Haven](/w/Rift_Haven "Rift Haven")" is missing `DescriptionPlain`
436. "[Rift Strike](/w/Rift_Strike "Rift Strike")" is missing `DescriptionPlain`
437. "[Rift Torrent](/w/Rift_Torrent "Rift Torrent")" is missing `DescriptionPlain`
438. "[Rime Rounds](/w/Rime_Rounds "Rime Rounds")" is missing `DescriptionPlain`
439. "[Rime Vault](/w/Rime_Vault "Rime Vault")" is missing `DescriptionPlain`
440. "[Ripload](/w/Ripload "Ripload")" is missing `DescriptionPlain`
441. "[Ripper Rounds](/w/Ripper_Rounds "Ripper Rounds")" is missing `DescriptionPlain`
442. "[Ris](/w/Ris "Ris")" is missing `DescriptionPlain`
443. "[Ris Invocation](/w/Ris_Invocation "Ris Invocation")" is missing `DescriptionPlain`
444. "[Rising Skill](/w/Rising_Skill "Rising Skill")" is missing `DescriptionPlain`
445. "[Rising Steel](/w/Rising_Steel "Rising Steel")" is missing `DescriptionPlain`
446. "[Rising Storm](/w/Rising_Storm "Rising Storm")" is missing `DescriptionPlain`
447. "[Rolling Guard](/w/Rolling_Guard "Rolling Guard")" is missing `DescriptionPlain`
448. "[Rousing Plunder](/w/Rousing_Plunder "Rousing Plunder")" is missing `DescriptionPlain`
449. "[Rubble Heap](/w/Rubble_Heap "Rubble Heap")" is missing `DescriptionPlain`
450. "[Rubedo-Lined Barrel](/w/Rubedo-Lined_Barrel "Rubedo-Lined Barrel")" is missing `DescriptionPlain`
451. "[Ruinous Extension](/w/Ruinous_Extension "Ruinous Extension")" is missing `DescriptionPlain`
452. "[Rumbled](/w/Rumbled "Rumbled")" is missing `DescriptionPlain`
453. "[Runtime](/w/Runtime "Runtime")" is missing `DescriptionPlain`
454. "[Rupture](/w/Rupture "Rupture")" is missing `DescriptionPlain`
455. "[Rush](/w/Rush "Rush")" is missing `DescriptionPlain`
456. "[Sabot Rounds](/w/Sabot_Rounds "Sabot Rounds")" is missing `DescriptionPlain`
457. "[Sacrifice](/w/Sacrifice "Sacrifice")" is missing `DescriptionPlain`
458. "[Sacrificial Pressure](/w/Sacrificial_Pressure "Sacrificial Pressure")" is missing `DescriptionPlain`
459. "[Sacrificial Steel](/w/Sacrificial_Steel "Sacrificial Steel")" is missing `DescriptionPlain`
460. "[Safeguard](/w/Safeguard "Safeguard")" is missing `DescriptionPlain`
461. "[Safeguard Switch](/w/Safeguard_Switch "Safeguard Switch")" is missing `DescriptionPlain`
462. "[Sanctuary](/w/Sanctuary "Sanctuary")" is missing `DescriptionPlain`
463. "[Sapping Reach](/w/Sapping_Reach "Sapping Reach")" is missing `DescriptionPlain`
464. "[Savage Silence](/w/Savage_Silence "Savage Silence")" is missing `DescriptionPlain`
465. "[Savagery](/w/Savagery "Savagery")" is missing `DescriptionPlain`
466. "[Savior Decoy](/w/Savior_Decoy "Savior Decoy")" is missing `DescriptionPlain`
467. "[Sawtooth Clip](/w/Sawtooth_Clip "Sawtooth Clip")" is missing `DescriptionPlain`
468. "[Saxum Carapace](/w/Saxum_Carapace "Saxum Carapace")" is missing `DescriptionPlain`
469. "[Saxum Spittle](/w/Saxum_Spittle "Saxum Spittle")" is missing `DescriptionPlain`
470. "[Saxum Thorax](/w/Saxum_Thorax "Saxum Thorax")" is missing `DescriptionPlain`
471. "[Scan Aquatic Lifeforms](/w/Scan_Aquatic_Lifeforms "Scan Aquatic Lifeforms")" is missing `DescriptionPlain`
472. "[Scan Matter](/w/Scan_Matter "Scan Matter")" is missing `DescriptionPlain`
473. "[Scarlet Hurricane](/w/Scarlet_Hurricane "Scarlet Hurricane")" is missing `DescriptionPlain`
474. "[Scattered Justice](/w/Scattered_Justice "Scattered Justice")" is missing `DescriptionPlain`
475. "[Scattering Inferno](/w/Scattering_Inferno "Scattering Inferno")" is missing `DescriptionPlain`
476. "[Scavenge](/w/Scavenge "Scavenge")" is missing `DescriptionPlain`
477. "[Scorch](/w/Scorch "Scorch")" is missing `DescriptionPlain`
478. "[Scourging Warheads](/w/Scourging_Warheads "Scourging Warheads")" is missing `DescriptionPlain`
479. "[Searing Leap](/w/Searing_Leap "Searing Leap")" is missing `DescriptionPlain`
480. "[Searing Steel](/w/Searing_Steel "Searing Steel")" is missing `DescriptionPlain`
481. "[Secondary Wind](/w/Secondary_Wind "Secondary Wind")" is missing `DescriptionPlain`
482. "[Section Density](/w/Section_Density "Section Density")" is missing `DescriptionPlain`
483. "[Security Override](/w/Security_Override "Security Override")" is missing `DescriptionPlain`
484. "[Seeker](/w/Seeker "Seeker")" is missing `DescriptionPlain`
485. "[Seeker Volley](/w/Seeker_Volley "Seeker Volley")" is missing `DescriptionPlain`
486. "[Seeking Force](/w/Seeking_Force "Seeking Force")" is missing `DescriptionPlain`
487. "[Seeking Fury](/w/Seeking_Fury "Seeking Fury")" is missing `DescriptionPlain`
488. "[Seeking Shuriken](/w/Seeking_Shuriken "Seeking Shuriken")" is missing `DescriptionPlain`
489. "[Seismic Bond](/w/Seismic_Bond "Seismic Bond")" is missing `DescriptionPlain`
490. "[Seismic Palm](/w/Seismic_Palm "Seismic Palm")" is missing `DescriptionPlain`
491. "[Seismic Wave](/w/Seismic_Wave "Seismic Wave")" is missing `DescriptionPlain`
492. "[Self Destruct](/w/Self_Destruct "Self Destruct")" is missing `DescriptionPlain`
493. "[Semi-Pistol Cannonade](/w/Semi-Pistol_Cannonade "Semi-Pistol Cannonade")" is missing `DescriptionPlain`
494. "[Semi-Rifle Cannonade](/w/Semi-Rifle_Cannonade "Semi-Rifle Cannonade")" is missing `DescriptionPlain`
495. "[Semi-Shotgun Cannonade](/w/Semi-Shotgun_Cannonade "Semi-Shotgun Cannonade")" is missing `DescriptionPlain`
496. "[Sensate Barrel](/w/Sensate_Barrel "Sensate Barrel")" is missing `DescriptionPlain`
497. "[Sensate Claws](/w/Sensate_Claws "Sensate Claws")" is missing `DescriptionPlain`
498. "[Sensate Edge](/w/Sensate_Edge "Sensate Edge")" is missing `DescriptionPlain`
499. "[Sensate Rounds](/w/Sensate_Rounds "Sensate Rounds")" is missing `DescriptionPlain`
500. "[Sensate Shell](/w/Sensate_Shell "Sensate Shell")" is missing `DescriptionPlain`
501. "[Sensate Shot](/w/Sensate_Shot "Sensate Shot")" is missing `DescriptionPlain`
502. "[Sensate Strike](/w/Sensate_Strike "Sensate Strike")" is missing `DescriptionPlain`
503. "[Sentient Barrage](/w/Sentient_Barrage "Sentient Barrage")" is missing `DescriptionPlain`
504. "[Sentient Incision](/w/Sentient_Incision "Sentient Incision")" is missing `DescriptionPlain`
505. "[Sentient Scalpel](/w/Sentient_Scalpel "Sentient Scalpel")" is missing `DescriptionPlain`
506. "[Sentient Surge](/w/Sentient_Surge "Sentient Surge")" is missing `DescriptionPlain`
507. "[Sentient Training](/w/Sentient_Training "Sentient Training")" is missing `DescriptionPlain`
508. "[Sequence Burn](/w/Sequence_Burn "Sequence Burn")" is missing `DescriptionPlain`
509. "[Serene Storm](/w/Serene_Storm "Serene Storm")" is missing `DescriptionPlain`
510. "[Serrated Edges](/w/Serrated_Edges "Serrated Edges")" is missing `DescriptionPlain`
511. "[Serrated Rounds](/w/Serrated_Rounds "Serrated Rounds")" is missing `DescriptionPlain`
512. "[Serration](/w/Serration "Serration")" is missing `DescriptionPlain`
513. "[Sey-Taph](/w/Sey-Taph "Sey-Taph")" is missing `DescriptionPlain`
514. "[Shadow Harvest](/w/Shadow_Harvest "Shadow Harvest")" is missing `DescriptionPlain`
515. "[Shadow Haze](/w/Shadow_Haze "Shadow Haze")" is missing `DescriptionPlain`
516. "[Sharpened Blade](/w/Sharpened_Blade "Sharpened Blade")" is missing `DescriptionPlain`
517. "[Sharpened Bullets](/w/Sharpened_Bullets "Sharpened Bullets")" is missing `DescriptionPlain`
518. "[Sharpened Claws](/w/Sharpened_Claws "Sharpened Claws")" is missing `DescriptionPlain`
519. "[Sharpshooter](/w/Sharpshooter "Sharpshooter")" is missing `DescriptionPlain`
520. "[Shatter Burst](/w/Shatter_Burst "Shatter Burst")" is missing `DescriptionPlain`
521. "[Shattered Lash](/w/Shattered_Lash "Shattered Lash")" is missing `DescriptionPlain`
522. "[Shattered Storm](/w/Shattered_Storm "Shattered Storm")" is missing `DescriptionPlain`
523. "[Shattering Impact](/w/Shattering_Impact "Shattering Impact")" is missing `DescriptionPlain`
524. "[Shattering Justice](/w/Shattering_Justice "Shattering Justice")" is missing `DescriptionPlain`
525. "[Shattering Storm](/w/Shattering_Storm "Shattering Storm")" is missing `DescriptionPlain`
526. "[Shell Compression](/w/Shell_Compression "Shell Compression")" is missing `DescriptionPlain`
527. "[Shell Rush](/w/Shell_Rush "Shell Rush")" is missing `DescriptionPlain`
528. "[Shell Shock](/w/Shell_Shock "Shell Shock")" is missing `DescriptionPlain`
529. "[Shelter](/w/Shelter "Shelter")" is missing `DescriptionPlain`
530. "[Shepherd](/w/Shepherd "Shepherd")" is missing `DescriptionPlain`
531. "[Shield Charger](/w/Shield_Charger "Shield Charger")" is missing `DescriptionPlain`
532. "[Shield Disruption](/w/Shield_Disruption "Shield Disruption")" is missing `DescriptionPlain`
533. "[Shield Overload](/w/Shield_Overload "Shield Overload")" is missing `DescriptionPlain`
534. "[Shield of Shadows](/w/Shield_of_Shadows "Shield of Shadows")" is missing `DescriptionPlain`
535. "[Shimmering Blight](/w/Shimmering_Blight "Shimmering Blight")" is missing `DescriptionPlain`
536. "[Shivering Contagion](/w/Shivering_Contagion "Shivering Contagion")" is missing `DescriptionPlain`
537. "[Shock Absorbers](/w/Shock_Absorbers "Shock Absorbers")" is missing `DescriptionPlain`
538. "[Shock Collar](/w/Shock_Collar "Shock Collar")" is missing `DescriptionPlain`
539. "[Shock Trooper](/w/Shock_Trooper "Shock Trooper")" is missing `DescriptionPlain`
540. "[Shocking Speed](/w/Shocking_Speed "Shocking Speed")" is missing `DescriptionPlain`
541. "[Shocking Touch](/w/Shocking_Touch "Shocking Touch")" is missing `DescriptionPlain`
542. "[Shockwave Actuators](/w/Shockwave_Actuators "Shockwave Actuators")" is missing `DescriptionPlain`
543. "[Shotgun Ammo Mutation](/w/Shotgun_Ammo_Mutation "Shotgun Ammo Mutation")" is missing `DescriptionPlain`
544. "[Shotgun Amp](/w/Shotgun_Amp "Shotgun Amp")" is missing `DescriptionPlain`
545. "[Shotgun Barrage](/w/Shotgun_Barrage "Shotgun Barrage")" is missing `DescriptionPlain`
546. "[Shotgun Elementalist](/w/Shotgun_Elementalist "Shotgun Elementalist")" is missing `DescriptionPlain`
547. "[Shotgun Savvy](/w/Shotgun_Savvy "Shotgun Savvy")" is missing `DescriptionPlain`
548. "[Shotgun Scavenger](/w/Shotgun_Scavenger "Shotgun Scavenger")" is missing `DescriptionPlain`
549. "[Shrapnel Rounds](/w/Shrapnel_Rounds "Shrapnel Rounds")" is missing `DescriptionPlain`
550. "[Shrapnel Shot](/w/Shrapnel_Shot "Shrapnel Shot")" is missing `DescriptionPlain`
551. "[Shred](/w/Shred "Shred")" is missing `DescriptionPlain`
552. "[Shred Shot](/w/Shred_Shot "Shred Shot")" is missing `DescriptionPlain`
553. "[Shredder](/w/Shredder "Shredder")" is missing `DescriptionPlain`
554. "[Signal Flare](/w/Signal_Flare "Signal Flare")" is missing `DescriptionPlain`
555. "[Sil-Tabol](/w/Sil-Tabol "Sil-Tabol")" is missing `DescriptionPlain`
556. "[Silent Battery](/w/Silent_Battery "Silent Battery")" is missing `DescriptionPlain`
557. "[Singularity](/w/Singularity "Singularity")" is missing `DescriptionPlain`
558. "[Sinister Reach](/w/Sinister_Reach "Sinister Reach")" is missing `DescriptionPlain`
559. "[Sinking Talon](/w/Sinking_Talon "Sinking Talon")" is missing `DescriptionPlain`
560. "[Skull Shots](/w/Skull_Shots "Skull Shots")" is missing `DescriptionPlain`
561. "[Slay Board](/w/Slay_Board "Slay Board")" is missing `DescriptionPlain`
562. "[Slicing Feathers](/w/Slicing_Feathers "Slicing Feathers")" is missing `DescriptionPlain`
563. "[Slip Magazine](/w/Slip_Magazine "Slip Magazine")" is missing `DescriptionPlain`
564. "[Smite Corpus](/w/Smite_Corpus "Smite Corpus")" is missing `DescriptionPlain`
565. "[Smite Grineer](/w/Smite_Grineer "Smite Grineer")" is missing `DescriptionPlain`
566. "[Smite Infested](/w/Smite_Infested "Smite Infested")" is missing `DescriptionPlain`
567. "[Smite Infusion](/w/Smite_Infusion "Smite Infusion")" is missing `DescriptionPlain`
568. "[Smite Orokin](/w/Smite_Orokin "Smite Orokin")" is missing `DescriptionPlain`
569. "[Smite The Murmur](/w/Smite_The_Murmur "Smite The Murmur")" is missing `DescriptionPlain`
570. "[Smoke Shadow](/w/Smoke_Shadow "Smoke Shadow")" is missing `DescriptionPlain`
571. "[Snap Shot](/w/Snap_Shot "Snap Shot")" is missing `DescriptionPlain`
572. "[Sniper Ammo Mutation](/w/Sniper_Ammo_Mutation "Sniper Ammo Mutation")" is missing `DescriptionPlain`
573. "[Sniper Scavenger](/w/Sniper_Scavenger "Sniper Scavenger")" is missing `DescriptionPlain`
574. "[Soaring Strike](/w/Soaring_Strike "Soaring Strike")" is missing `DescriptionPlain`
575. "[Soft Hands](/w/Soft_Hands "Soft Hands")" is missing `DescriptionPlain`
576. "[Soft Safe](/w/Soft_Safe "Soft Safe")" is missing `DescriptionPlain`
577. "[Sonic Boost](/w/Sonic_Boost "Sonic Boost")" is missing `DescriptionPlain`
578. "[Sonic Siphon](/w/Sonic_Siphon "Sonic Siphon")" is missing `DescriptionPlain`
579. "[Soul Survivor](/w/Soul_Survivor "Soul Survivor")" is missing `DescriptionPlain`
580. "[Sovereign Outcast](/w/Sovereign_Outcast "Sovereign Outcast")" is missing `DescriptionPlain`
581. "[Spare Parts](/w/Spare_Parts "Spare Parts")" is missing `DescriptionPlain`
582. "[Spectral Serration](/w/Spectral_Serration "Spectral Serration")" is missing `DescriptionPlain`
583. "[Spectral Spirit](/w/Spectral_Spirit "Spectral Spirit")" is missing `DescriptionPlain`
584. "[Spectrosiphon](/w/Spectrosiphon "Spectrosiphon")" is missing `DescriptionPlain`
585. "[Speed Drift](/w/Speed_Drift "Speed Drift")" is missing `DescriptionPlain`
586. "[Speed Trigger](/w/Speed_Trigger "Speed Trigger")" is missing `DescriptionPlain`
587. "[Spellbound Harvest](/w/Spellbound_Harvest "Spellbound Harvest")" is missing `DescriptionPlain`
588. "[Spinning Needle](/w/Spinning_Needle "Spinning Needle")" is missing `DescriptionPlain`
589. "[Split Chamber](/w/Split_Chamber "Split Chamber")" is missing `DescriptionPlain`
590. "[Split Flights](/w/Split_Flights "Split Flights")" is missing `DescriptionPlain`
591. "[Spoiled Strike](/w/Spoiled_Strike "Spoiled Strike")" is missing `DescriptionPlain`
592. "[Spontaneous Singularity](/w/Spontaneous_Singularity "Spontaneous Singularity")" is missing `DescriptionPlain`
593. "[Spring-Loaded Blade](/w/Spring-Loaded_Blade "Spring-Loaded Blade")" is missing `DescriptionPlain`
594. "[Spring-Loaded Broadhead](/w/Spring-Loaded_Broadhead "Spring-Loaded Broadhead")" is missing `DescriptionPlain`
595. "[Spring-Loaded Chamber](/w/Spring-Loaded_Chamber "Spring-Loaded Chamber")" is missing `DescriptionPlain`
596. "[Sprint Boost](/w/Sprint_Boost "Sprint Boost")" is missing `DescriptionPlain`
597. "[Spry Sights](/w/Spry_Sights "Spry Sights")" is missing `DescriptionPlain`
598. "[Squad Renew](/w/Squad_Renew "Squad Renew")" is missing `BaseDrain`
599. "[Squad Renew](/w/Squad_Renew "Squad Renew")" is missing `DescriptionPlain`
600. "[Stabilizer](/w/Stabilizer "Stabilizer")" is missing `DescriptionPlain`
601. "[Staggering Shield](/w/Staggering_Shield "Staggering Shield")" is missing `DescriptionPlain`
602. "[Stalk](/w/Stalk "Stalk")" is missing `DescriptionPlain`
603. "[Stalking Fan](/w/Stalking_Fan "Stalking Fan")" is missing `DescriptionPlain`
604. "[Stand Ground](/w/Stand_Ground "Stand Ground")" is missing `DescriptionPlain`
605. "[Stand United](/w/Stand_United "Stand United")" is missing `DescriptionPlain`
606. "[Star Divide](/w/Star_Divide "Star Divide")" is missing `DescriptionPlain`
607. "[Stasis Field](/w/Stasis_Field "Stasis Field")" is missing `DescriptionPlain`
608. "[Static Alacrity](/w/Static_Alacrity "Static Alacrity")" is missing `DescriptionPlain`
609. "[Static Discharge](/w/Static_Discharge "Static Discharge")" is missing `DescriptionPlain`
610. "[Steady Hands](/w/Steady_Hands "Steady Hands")" is missing `DescriptionPlain`
611. "[Stealth Drift](/w/Stealth_Drift "Stealth Drift")" is missing `DescriptionPlain`
612. "[Steel Charge](/w/Steel_Charge "Steel Charge")" is missing `DescriptionPlain`
613. "[Steel Fiber](/w/Steel_Fiber "Steel Fiber")" is missing `DescriptionPlain`
614. "[Stinging Thorn](/w/Stinging_Thorn "Stinging Thorn")" is missing `DescriptionPlain`
615. "[Stinging Truth](/w/Stinging_Truth "Stinging Truth")" is missing `DescriptionPlain`
616. "[Stockpiled Blight](/w/Stockpiled_Blight "Stockpiled Blight")" is missing `DescriptionPlain`
617. "[Stormbringer](/w/Stormbringer "Stormbringer")" is missing `DescriptionPlain`
618. "[Strafing Slide](/w/Strafing_Slide "Strafing Slide")" is missing `DescriptionPlain`
619. "[Strain Consume](/w/Strain_Consume "Strain Consume")" is missing `DescriptionPlain`
620. "[Strain Eruption](/w/Strain_Eruption "Strain Eruption")" is missing `DescriptionPlain`
621. "[Strain Fever](/w/Strain_Fever "Strain Fever")" is missing `DescriptionPlain`
622. "[Strain Infection](/w/Strain_Infection "Strain Infection")" is missing `DescriptionPlain`
623. "[Streamline](/w/Streamline "Streamline")" is missing `DescriptionPlain`
624. "[Streamlined Form](/w/Streamlined_Form "Streamlined Form")" is missing `DescriptionPlain`
625. "[Stretch](/w/Stretch "Stretch")" is missing `DescriptionPlain`
626. "[Stunning Speed](/w/Stunning_Speed "Stunning Speed")" is missing `DescriptionPlain`
627. "[Sudden Impact](/w/Sudden_Impact "Sudden Impact")" is missing `DescriptionPlain`
628. "[Sudden Justice](/w/Sudden_Justice "Sudden Justice")" is missing `DescriptionPlain`
629. "[Summoner's Wrath](/w/Summoner%27s_Wrath "Summoner's Wrath")" is missing `DescriptionPlain`
630. "[Sundering Strike](/w/Sundering_Strike "Sundering Strike")" is missing `DescriptionPlain`
631. "[Sundering Weave](/w/Sundering_Weave "Sundering Weave")" is missing `DescriptionPlain`
632. "[Superior Defenses](/w/Superior_Defenses "Superior Defenses")" is missing `DescriptionPlain`
633. "[Suppress](/w/Suppress "Suppress")" is missing `DescriptionPlain`
634. "[Sure Footed](/w/Sure_Footed "Sure Footed")" is missing `DescriptionPlain`
635. "[Sure Shot](/w/Sure_Shot "Sure Shot")" is missing `DescriptionPlain`
636. "[Surging Blades](/w/Surging_Blades "Surging Blades")" is missing `DescriptionPlain`
637. "[Surging Dash](/w/Surging_Dash "Surging Dash")" is missing `DescriptionPlain`
638. "[Surplus Diverters](/w/Surplus_Diverters "Surplus Diverters")" is missing `DescriptionPlain`
639. "[Survival Instinct](/w/Survival_Instinct "Survival Instinct")" is missing `DescriptionPlain`
640. "[Sweeping Serration](/w/Sweeping_Serration "Sweeping Serration")" is missing `DescriptionPlain`
641. "[Swift Bite](/w/Swift_Bite "Swift Bite")" is missing `DescriptionPlain`
642. "[Swift Mercy](/w/Swift_Mercy "Swift Mercy")" is missing `DescriptionPlain`
643. "[Swift Momentum](/w/Swift_Momentum "Swift Momentum")" is missing `DescriptionPlain`
644. "[Swing Line](/w/Swing_Line "Swing Line")" is missing `DescriptionPlain`
645. "[Swipe](/w/Swipe "Swipe")" is missing `DescriptionPlain`
646. "[Swirling Tiger](/w/Swirling_Tiger "Swirling Tiger")" is missing `DescriptionPlain`
647. "[Swooping Falcon](/w/Swooping_Falcon "Swooping Falcon")" is missing `DescriptionPlain`
648. "[Sword Alone](/w/Sword_Alone "Sword Alone")" is missing `DescriptionPlain`
649. "[Synergized Prospectus](/w/Synergized_Prospectus "Synergized Prospectus")" is missing `DescriptionPlain`
650. "[Synth Charge](/w/Synth_Charge "Synth Charge")" is missing `DescriptionPlain`
651. "[Synth Deconstruct](/w/Synth_Deconstruct "Synth Deconstruct")" is missing `DescriptionPlain`
652. "[Synth Fiber](/w/Synth_Fiber "Synth Fiber")" is missing `DescriptionPlain`
653. "[Synth Reflex](/w/Synth_Reflex "Synth Reflex")" is missing `DescriptionPlain`
654. "[System Reroute](/w/System_Reroute "System Reroute")" is missing `DescriptionPlain`
655. "[Tactical Pump](/w/Tactical_Pump "Tactical Pump")" is missing `DescriptionPlain`
656. "[Tactical Reload](/w/Tactical_Reload "Tactical Reload")" is missing `DescriptionPlain`
657. "[Tactical Retreat](/w/Tactical_Retreat "Tactical Retreat")" is missing `DescriptionPlain`
658. "[Tainted Clip](/w/Tainted_Clip "Tainted Clip")" is missing `DescriptionPlain`
659. "[Tainted Hydra](/w/Tainted_Hydra "Tainted Hydra")" is missing `DescriptionPlain`
660. "[Tainted Mag](/w/Tainted_Mag "Tainted Mag")" is missing `DescriptionPlain`
661. "[Tainted Shell](/w/Tainted_Shell "Tainted Shell")" is missing `DescriptionPlain`
662. "[Talsek-An](/w/Talsek-An "Talsek-An")" is missing `DescriptionPlain`
663. "[Tandem Bond](/w/Tandem_Bond "Tandem Bond")" is missing `DescriptionPlain`
664. "[Target Acquired](/w/Target_Acquired "Target Acquired")" is missing `DescriptionPlain`
665. "[Target Cracker](/w/Target_Cracker "Target Cracker")" is missing `DescriptionPlain`
666. "[Target Fixation](/w/Target_Fixation "Target Fixation")" is missing `DescriptionPlain`
667. "[Targeting Receptor](/w/Targeting_Receptor "Targeting Receptor")" is missing `DescriptionPlain`
668. "[Targeting Subsystem](/w/Targeting_Subsystem "Targeting Subsystem")" is missing `DescriptionPlain`
669. "[Tear Gas](/w/Tear_Gas "Tear Gas")" is missing `DescriptionPlain`
670. "[Tectonic Fracture](/w/Tectonic_Fracture "Tectonic Fracture")" is missing `DescriptionPlain`
671. "[Teeming Virulence](/w/Teeming_Virulence "Teeming Virulence")" is missing `DescriptionPlain`
672. "[Tek Assault](/w/Tek_Assault "Tek Assault")" is missing `DescriptionPlain`
673. "[Tek Collateral](/w/Tek_Collateral "Tek Collateral")" is missing `DescriptionPlain`
674. "[Tek Enhance](/w/Tek_Enhance "Tek Enhance")" is missing `DescriptionPlain`
675. "[Tek Gravity](/w/Tek_Gravity "Tek Gravity")" is missing `DescriptionPlain`
676. "[Teleport Rush](/w/Teleport_Rush "Teleport Rush")" is missing `DescriptionPlain`
677. "[Tempered Blade](/w/Tempered_Blade "Tempered Blade")" is missing `DescriptionPlain`
678. "[Tempered Bound](/w/Tempered_Bound "Tempered Bound")" is missing `DescriptionPlain`
679. "[Tempo Royale](/w/Tempo_Royale "Tempo Royale")" is missing `DescriptionPlain`
680. "[Temporal Artillery](/w/Temporal_Artillery "Temporal Artillery")" is missing `DescriptionPlain`
681. "[Temporal Erosion](/w/Temporal_Erosion "Temporal Erosion")" is missing `DescriptionPlain`
682. "[Tenacious Bond](/w/Tenacious_Bond "Tenacious Bond")" is missing `DescriptionPlain`
683. "[Terminal Velocity](/w/Terminal_Velocity "Terminal Velocity")" is missing `DescriptionPlain`
684. "[Territorial Aggression](/w/Territorial_Aggression "Territorial Aggression")" is missing `DescriptionPlain`
685. "[Tesla Bank](/w/Tesla_Bank "Tesla Bank")" is missing `DescriptionPlain`
686. "[Tether](/w/Tether "Tether")" is missing `DescriptionPlain`
687. "[Tether Grenades](/w/Tether_Grenades "Tether Grenades")" is missing `DescriptionPlain`
688. "[Tharros Lethality](/w/Tharros_Lethality "Tharros Lethality")" is missing `DescriptionPlain`
689. "[The Relentless Lost](/w/The_Relentless_Lost "The Relentless Lost")" is missing `DescriptionPlain`
690. "[Thermagnetic Shells](/w/Thermagnetic_Shells "Thermagnetic Shells")" is missing `DescriptionPlain`
691. "[Thermal Transfer](/w/Thermal_Transfer "Thermal Transfer")" is missing `DescriptionPlain`
692. "[Thermite Rounds](/w/Thermite_Rounds "Thermite Rounds")" is missing `DescriptionPlain`
693. "[Thief's Wit](/w/Thief%27s_Wit "Thief's Wit")" is missing `DescriptionPlain`
694. "[Thrall Pact](/w/Thrall_Pact "Thrall Pact")" is missing `DescriptionPlain`
695. "[Thrash Landing](/w/Thrash_Landing "Thrash Landing")" is missing `DescriptionPlain`
696. "[Threat Blocker](/w/Threat_Blocker "Threat Blocker")" is missing `DescriptionPlain`
697. "[Thumper](/w/Thumper "Thumper")" is missing `DescriptionPlain`
698. "[Thunderbolt](/w/Thunderbolt "Thunderbolt")" is missing `DescriptionPlain`
699. "[Thundermiter](/w/Thundermiter "Thundermiter")" is missing `DescriptionPlain`
700. "[Tidal Impunity](/w/Tidal_Impunity "Tidal Impunity")" is missing `DescriptionPlain`
701. "[Titanic Rumbler](/w/Titanic_Rumbler "Titanic Rumbler")" is missing `DescriptionPlain`
702. "[Total Eclipse](/w/Total_Eclipse "Total Eclipse")" is missing `DescriptionPlain`
703. "[Toxic Barrage](/w/Toxic_Barrage "Toxic Barrage")" is missing `DescriptionPlain`
704. "[Toxic Blight](/w/Toxic_Blight "Toxic Blight")" is missing `DescriptionPlain`
705. "[Toxic Flight](/w/Toxic_Flight "Toxic Flight")" is missing `DescriptionPlain`
706. "[Toxic Sequence](/w/Toxic_Sequence "Toxic Sequence")" is missing `DescriptionPlain`
707. "[Toxin Resistance](/w/Toxin_Resistance "Toxin Resistance")" is missing `DescriptionPlain`
708. "[Tractor Beam](/w/Tractor_Beam "Tractor Beam")" is missing `DescriptionPlain`
709. "[Trail Blazer](/w/Trail_Blazer "Trail Blazer")" is missing `DescriptionPlain`
710. "[Trample](/w/Trample "Trample")" is missing `DescriptionPlain`
711. "[Tranquil Cleave](/w/Tranquil_Cleave "Tranquil Cleave")" is missing `DescriptionPlain`
712. "[Transfusion](/w/Transfusion "Transfusion")" is missing `DescriptionPlain`
713. "[Transient Fortitude](/w/Transient_Fortitude "Transient Fortitude")" is missing `DescriptionPlain`
714. "[Transistor Shield](/w/Transistor_Shield "Transistor Shield")" is missing `DescriptionPlain`
715. "[Tribunal](/w/Tribunal "Tribunal")" is missing `DescriptionPlain`
716. "[Trick Mag](/w/Trick_Mag "Trick Mag")" is missing `DescriptionPlain`
717. "[Triple Tap](/w/Triple_Tap "Triple Tap")" is missing `DescriptionPlain`
718. "[Trojan Tracker](/w/Trojan_Tracker "Trojan Tracker")" is missing `DescriptionPlain`
719. "[True Punishment](/w/True_Punishment "True Punishment")" is missing `DescriptionPlain`
720. "[True Steel](/w/True_Steel "True Steel")" is missing `DescriptionPlain`
721. "[Truth's Flame](/w/Truth%27s_Flame "Truth's Flame")" is missing `DescriptionPlain`
722. "[Turbo Protect](/w/Turbo_Protect "Turbo Protect")" is missing `DescriptionPlain`
723. "[Turret Velocity](/w/Turret_Velocity "Turret Velocity")" is missing `DescriptionPlain`
724. "[Twirling Spire](/w/Twirling_Spire "Twirling Spire")" is missing `DescriptionPlain`
725. "[Twitch](/w/Twitch "Twitch")" is missing `DescriptionPlain`
726. "[Ubri-Kaneph](/w/Ubri-Kaneph "Ubri-Kaneph")" is missing `DescriptionPlain`
727. "[Ulashta-Shol](/w/Ulashta-Shol "Ulashta-Shol")" is missing `DescriptionPlain`
728. "[Ulfrun's Endurance](/w/Ulfrun%27s_Endurance "Ulfrun's Endurance")" is missing `DescriptionPlain`
729. "[Umbral Fiber](/w/Umbral_Fiber "Umbral Fiber")" is missing `DescriptionPlain`
730. "[Umbral Intensify](/w/Umbral_Intensify "Umbral Intensify")" is missing `DescriptionPlain`
731. "[Umbral Vitality](/w/Umbral_Vitality "Umbral Vitality")" is missing `DescriptionPlain`
732. "[Undying Rampage](/w/Undying_Rampage "Undying Rampage")" is missing `DescriptionPlain`
733. "[Undying Will](/w/Undying_Will "Undying Will")" is missing `DescriptionPlain`
734. "[Unleashed](/w/Unleashed "Unleashed")" is missing `DescriptionPlain`
735. "[Unseen Dread](/w/Unseen_Dread "Unseen Dread")" is missing `DescriptionPlain`
736. "[Untime Rift](/w/Untime_Rift "Untime Rift")" is missing `DescriptionPlain`
737. "[Untraceable](/w/Untraceable "Untraceable")" is missing `DescriptionPlain`
738. "[Vacuum](/w/Vacuum "Vacuum")" is missing `DescriptionPlain`
739. "[Valence Formation](/w/Valence_Formation "Valence Formation")" is missing `DescriptionPlain`
740. "[Vampire Leech](/w/Vampire_Leech "Vampire Leech")" is missing `DescriptionPlain`
741. "[Vampiric Grasp](/w/Vampiric_Grasp "Vampiric Grasp")" is missing `DescriptionPlain`
742. "[Vanquished Prey](/w/Vanquished_Prey "Vanquished Prey")" is missing `DescriptionPlain`
743. "[Vapor Trail](/w/Vapor_Trail "Vapor Trail")" is missing `DescriptionPlain`
744. "[Vaporize](/w/Vaporize "Vaporize")" is missing `DescriptionPlain`
745. "[Vazarin Transmute Core](/w/Vazarin_Transmute_Core "Vazarin Transmute Core")" is missing `DescriptionPlain`
746. "[Velox Conclusion](/w/Velox_Conclusion "Velox Conclusion")" is missing `DescriptionPlain`
747. "[Venari Bodyguard](/w/Venari_Bodyguard "Venari Bodyguard")" is missing `DescriptionPlain`
748. "[Venerdo Hoverdrive](/w/Venerdo_Hoverdrive "Venerdo Hoverdrive")" is missing `DescriptionPlain`
749. "[Vengeful Revenant](/w/Vengeful_Revenant "Vengeful Revenant")" is missing `DescriptionPlain`
750. "[Venom Dose](/w/Venom_Dose "Venom Dose")" is missing `DescriptionPlain`
751. "[Venom Teeth](/w/Venom_Teeth "Venom Teeth")" is missing `DescriptionPlain`
752. "[Venomous Clip](/w/Venomous_Clip "Venomous Clip")" is missing `DescriptionPlain`
753. "[Venomous Rise](/w/Venomous_Rise "Venomous Rise")" is missing `DescriptionPlain`
754. "[Vermillion Storm](/w/Vermillion_Storm "Vermillion Storm")" is missing `DescriptionPlain`
755. "[Vexing Retaliation](/w/Vexing_Retaliation "Vexing Retaliation")" is missing `DescriptionPlain`
756. "[Vicious Approach](/w/Vicious_Approach "Vicious Approach")" is missing `DescriptionPlain`
757. "[Vicious Bond](/w/Vicious_Bond "Vicious Bond")" is missing `DescriptionPlain`
758. "[Vicious Frost](/w/Vicious_Frost "Vicious Frost")" is missing `DescriptionPlain`
759. "[Vicious Spread](/w/Vicious_Spread "Vicious Spread")" is missing `DescriptionPlain`
760. "[Vigilante Armaments](/w/Vigilante_Armaments "Vigilante Armaments")" is missing `DescriptionPlain`
761. "[Vigilante Fervor](/w/Vigilante_Fervor "Vigilante Fervor")" is missing `DescriptionPlain`
762. "[Vigilante Offense](/w/Vigilante_Offense "Vigilante Offense")" is missing `DescriptionPlain`
763. "[Vigilante Pursuit](/w/Vigilante_Pursuit "Vigilante Pursuit")" is missing `DescriptionPlain`
764. "[Vigilante Supplies](/w/Vigilante_Supplies "Vigilante Supplies")" is missing `DescriptionPlain`
765. "[Vigilante Vigor](/w/Vigilante_Vigor "Vigilante Vigor")" is missing `DescriptionPlain`
766. "[Vigor](/w/Vigor "Vigor")" is missing `DescriptionPlain`
767. "[Vigorous Swap](/w/Vigorous_Swap "Vigorous Swap")" is missing `DescriptionPlain`
768. "[Vik-Anam](/w/Vik-Anam "Vik-Anam")" is missing `DescriptionPlain`
769. "[Vikla-Safor](/w/Vikla-Safor "Vikla-Safor")" is missing `DescriptionPlain`
770. "[Vile Acceleration](/w/Vile_Acceleration "Vile Acceleration")" is missing `DescriptionPlain`
771. "[Vile Discharge](/w/Vile_Discharge "Vile Discharge")" is missing `DescriptionPlain`
772. "[Vile Precision](/w/Vile_Precision "Vile Precision")" is missing `DescriptionPlain`
773. "[Viral Quills](/w/Viral_Quills "Viral Quills")" is missing `DescriptionPlain`
774. "[Viral Tempest](/w/Viral_Tempest "Viral Tempest")" is missing `DescriptionPlain`
775. "[Virulent Scourge](/w/Virulent_Scourge "Virulent Scourge")" is missing `DescriptionPlain`
776. "[Vital Sense](/w/Vital_Sense "Vital Sense")" is missing `DescriptionPlain`
777. "[Vital Systems Bypass](/w/Vital_Systems_Bypass "Vital Systems Bypass")" is missing `DescriptionPlain`
778. "[Vitality](/w/Vitality "Vitality")" is missing `DescriptionPlain`
779. "[Void Cloak](/w/Void_Cloak "Void Cloak")" is missing `DescriptionPlain`
780. "[Void Hole](/w/Void_Hole "Void Hole")" is missing `DescriptionPlain`
781. "[Volatile Parasite](/w/Volatile_Parasite "Volatile Parasite")" is missing `DescriptionPlain`
782. "[Volatile Quick Return](/w/Volatile_Quick_Return "Volatile Quick Return")" is missing `DescriptionPlain`
783. "[Volatile Rebound](/w/Volatile_Rebound "Volatile Rebound")" is missing `DescriptionPlain`
784. "[Volatile Recompense](/w/Volatile_Recompense "Volatile Recompense")" is missing `DescriptionPlain`
785. "[Volatile Variant](/w/Volatile_Variant "Volatile Variant")" is missing `DescriptionPlain`
786. "[Volcanic Edge](/w/Volcanic_Edge "Volcanic Edge")" is missing `DescriptionPlain`
787. "[Voltage Sequence](/w/Voltage_Sequence "Voltage Sequence")" is missing `DescriptionPlain`
788. "[Voltaic Lance](/w/Voltaic_Lance "Voltaic Lance")" is missing `DescriptionPlain`
789. "[Voltaic Strike](/w/Voltaic_Strike "Voltaic Strike")" is missing `DescriptionPlain`
790. "[Vome](/w/Vome "Vome")" is missing `DescriptionPlain`
791. "[Vome Invocation](/w/Vome_Invocation "Vome Invocation")" is missing `DescriptionPlain`
792. "[Votive Onslaught](/w/Votive_Onslaught "Votive Onslaught")" is missing `DescriptionPlain`
793. "[Vulcan Blitz](/w/Vulcan_Blitz "Vulcan Blitz")" is missing `DescriptionPlain`
794. "[Vulpine Mask](/w/Vulpine_Mask "Vulpine Mask")" is missing `DescriptionPlain`
795. "[Ward Recovery](/w/Ward_Recovery "Ward Recovery")" is missing `DescriptionPlain`
796. "[Warding Thurible](/w/Warding_Thurible "Warding Thurible")" is missing `DescriptionPlain`
797. "[Warhead](/w/Warhead "Warhead")" is missing `DescriptionPlain`
798. "[Warm Coat](/w/Warm_Coat "Warm Coat")" is missing `DescriptionPlain`
799. "[Warrior's Rest](/w/Warrior%27s_Rest "Warrior's Rest")" is missing `DescriptionPlain`
800. "[Waveband Disruptor](/w/Waveband_Disruptor "Waveband Disruptor")" is missing `DescriptionPlain`
801. "[Weeping Wounds](/w/Weeping_Wounds "Weeping Wounds")" is missing `DescriptionPlain`
802. "[Whipclaw](/w/Whipclaw "Whipclaw")" is missing `DescriptionPlain`
803. "[Whiplash Mine](/w/Whiplash_Mine "Whiplash Mine")" is missing `DescriptionPlain`
804. "[Whirlwind](/w/Whirlwind "Whirlwind")" is missing `DescriptionPlain`
805. "[Wild Frenzy](/w/Wild_Frenzy "Wild Frenzy")" is missing `DescriptionPlain`
806. "[Wildfire](/w/Wildfire "Wildfire")" is missing `DescriptionPlain`
807. "[Winds of Purity](/w/Winds_of_Purity "Winds of Purity")" is missing `DescriptionPlain`
808. "[Wise Razor](/w/Wise_Razor "Wise Razor")" is missing `DescriptionPlain`
809. "[Worm Away](/w/Worm_Away "Worm Away")" is missing `DescriptionPlain`
810. "[Worm's Torment](/w/Worm%27s_Torment "Worm's Torment")" is missing `DescriptionPlain`
811. "[Worthy Comradery](/w/Worthy_Comradery "Worthy Comradery")" is missing `DescriptionPlain`
812. "[Wrath of Ukko](/w/Wrath_of_Ukko "Wrath of Ukko")" is missing `DescriptionPlain`
813. "[Wrecking Wall](/w/Wrecking_Wall "Wrecking Wall")" is missing `DescriptionPlain`
814. "[Xata](/w/Xata "Xata")" is missing `DescriptionPlain`
815. "[Xata Invocation](/w/Xata_Invocation "Xata Invocation")" is missing `DescriptionPlain`
816. "[Yar Dal](/w/Yar_Dal "Yar Dal")" is missing `DescriptionPlain`
817. "[Zazvat-Kar](/w/Zazvat-Kar "Zazvat-Kar")" is missing `DescriptionPlain`
818. "[Zodiac Shred](/w/Zodiac_Shred "Zodiac Shred")" is missing `DescriptionPlain`

### Validating data types of values

[[edit](/w/Module:Mods/data/doc?action=edit&section=9 "Edit Section using Source Editor:
Validating data types of values")]

**p.validateDataTypes(frame): There are a total of 0 key-value errors**

### Checking naming scheme of image names

[[edit](/w/Module:Mods/data/doc?action=edit&section=10 "Edit Section using Source Editor:
Checking naming scheme of image names")]

**p.checkImageName(frame): There are a total of 20 image names that do not follow mod image naming scheme ModNameMod.png**

1. "[Ancient Fusion Core (Common)](/w/Ancient_Fusion_Core_(Common)?action=edit&redlink=1 "Ancient Fusion Core (Common) (page does not exist)")": "[UncommonAncientFusionCore.png](/w/File:UncommonAncientFusionCore.png "File:UncommonAncientFusionCore.png")"
2. "[Ancient Fusion Core (Rare)](/w/Ancient_Fusion_Core_(Rare)?action=edit&redlink=1 "Ancient Fusion Core (Rare) (page does not exist)")": "[UncommonAncientFusionCore.png](/w/File:UncommonAncientFusionCore.png "File:UncommonAncientFusionCore.png")"
3. "[Ancient Fusion Core (Uncommon)](/w/Ancient_Fusion_Core_(Uncommon)?action=edit&redlink=1 "Ancient Fusion Core (Uncommon) (page does not exist)")": "[UncommonAncientFusionCore.png](/w/File:UncommonAncientFusionCore.png "File:UncommonAncientFusionCore.png")"
4. "[Archgun Riven Mod](/w/Archgun_Riven_Mod "Archgun Riven Mod")": "[ArchgunRivenMod.png](/w/File:ArchgunRivenMod.png "File:ArchgunRivenMod.png")"
5. "[Blade Storm](/w/Blade_Storm "Blade Storm")": "[BladeStormStanceMod.png](/w/File:BladeStormStanceMod.png?action=edit&redlink=1 "File:BladeStormStanceMod.png (page does not exist)")"
6. "[Companion Weapon Riven Mod](/w/Companion_Weapon_Riven_Mod "Companion Weapon Riven Mod")": "[CompanionWeaponRivenMod.png](/w/File:CompanionWeaponRivenMod.png "File:CompanionWeaponRivenMod.png")"
7. "[Exalted Blade](/w/Exalted_Blade "Exalted Blade")": "[ExaltedBladeStanceMod.png](/w/File:ExaltedBladeStanceMod.png "File:ExaltedBladeStanceMod.png")"
8. "[Hysteria](/w/Hysteria "Hysteria")": "[HysteriaStanceMod.png](/w/File:HysteriaStanceMod.png "File:HysteriaStanceMod.png")"
9. "[Kitgun Riven Mod](/w/Kitgun_Riven_Mod?action=edit&redlink=1 "Kitgun Riven Mod (page does not exist)")": "[KitgunRivenMod.png](/w/File:KitgunRivenMod.png "File:KitgunRivenMod.png")"
10. "[Landslide](/w/Landslide "Landslide")": "[LandslideStanceMod.png](/w/File:LandslideStanceMod.png?action=edit&redlink=1 "File:LandslideStanceMod.png (page does not exist)")"
11. "[Melee Riven Mod](/w/Melee_Riven_Mod "Melee Riven Mod")": "[MeleeRivenMod.png](/w/File:MeleeRivenMod.png "File:MeleeRivenMod.png")"
12. "[Oull](/w/Oull "Oull")": "[OullMod.gif](/w/File:OullMod.gif "File:OullMod.gif")"
13. "[Pistol Riven Mod](/w/Pistol_Riven_Mod "Pistol Riven Mod")": "[PistolRivenMod.png](/w/File:PistolRivenMod.png "File:PistolRivenMod.png")"
14. "[Primal Fury](/w/Primal_Fury "Primal Fury")": "[PrimalFuryStanceMod.png](/w/File:PrimalFuryStanceMod.png "File:PrimalFuryStanceMod.png")"
15. "[Rifle Riven Mod](/w/Rifle_Riven_Mod "Rifle Riven Mod")": "[RifleRivenMod.png](/w/File:RifleRivenMod.png "File:RifleRivenMod.png")"
16. "[Serene Storm](/w/Serene_Storm "Serene Storm")": "[SereneStormStanceMod.png](/w/File:SereneStormStanceMod.png "File:SereneStormStanceMod.png")"
17. "[Shattered Lash](/w/Shattered_Lash "Shattered Lash")": "[ShatteredLashStanceMod.png](/w/File:ShatteredLashStanceMod.png?action=edit&redlink=1 "File:ShatteredLashStanceMod.png (page does not exist)")"
18. "[Shotgun Riven Mod](/w/Shotgun_Riven_Mod "Shotgun Riven Mod")": "[ShotgunRivenMod.png](/w/File:ShotgunRivenMod.png "File:ShotgunRivenMod.png")"
19. "[Whipclaw](/w/Whipclaw "Whipclaw")": "[WhipclawStanceMod.png](/w/File:WhipclawStanceMod.png?action=edit&redlink=1 "File:WhipclawStanceMod.png (page does not exist)")"
20. "[Zaw Riven Mod](/w/Zaw_Riven_Mod "Zaw Riven Mod")": "[ZawRivenMod.png](/w/File:ZawRivenMod.png "File:ZawRivenMod.png")"

### Validating mod incompatibility graphs for circular references

[[edit](/w/Module:Mods/data/doc?action=edit&section=11 "Edit Section using Source Editor:
Validating mod incompatibility graphs for circular references")]

**p.validateIncompatibilityEdges(frame): There are a total of 0 `Incompatible` table errors**

## References

[[edit](/w/Module:Mods/data/doc?action=edit&section=12 "Edit Section using Source Editor:
References")]

1. [↑](#cite_ref-1) <https://warframe.fandom.com/f/p/2290994351439873490>
2. [↑](#cite_ref-2) Jeloxale (2014, September 12). *[I've talked to a DE member about this but it takes too long. Only option for them is to go trough them 1 by 1 and screencap everything. That's how they did it the last time, but this time it ain't gonna work.](https://forums.warframe.com/topic/308747-mods-image-for-wiki/?do=findComment&comment=3500491)*. Warframe Forums. Accessed 2022-10-06. [Archived](https://web.archive.org/web/20221006011831/https://forums.warframe.com/topic/308747-mods-image-for-wiki/) from the original on 2022-10-06. [User:Jeloxale](/w/User:Jeloxale "User:Jeloxale"), former wiki moderator, commenting on DE's old way of providing full mod image assets.

## Mod Data

[[edit](/w/Module:Mods/data/doc?action=edit&section=13 "Edit Section using Source Editor:
Mod Data")]

