---
title: "Module:Arcane/data/doc"
wiki_url: "https://wiki.warframe.com/w/Module/Arcane/data/doc"
wiki_timestamp: "2026-12-30T07:09:00Z"
---

Database of [Arcane Enhancements](/w/Arcane_Enhancement "Arcane Enhancement").

## Contents

* [1 Arcane Entry Schema](#Arcane_Entry_Schema)
* [2 Data Validation](#Data_Validation)
  + [2.1 Checking for required keys](#Checking_for_required_keys)
  + [2.2 Validating data types of values](#Validating_data_types_of_values)

:   *Last updated: Wed, 30 Dec 2026 07:09:00 +0000 (UTC) by [User:Cephalon Scientia](/w/User:Cephalon_Scientia "User:Cephalon Scientia") ([change log](https://wiki.warframe.com/w/Module:Arcane/data/doc?diff=0))*

## Arcane Entry Schema

[[edit](/w/Module:Arcane/data/doc?action=edit&section=1 "Edit Section using Source Editor:
Arcane Entry Schema")]

```lua
	["Arcane Name"] = {
		CodexSecret = true,
		Description = "Description at max rank",
		DescriptionPlain = "Plain language description without specific stat numbers",
		Dissolution = 20,
		Icon = "ArcaneIcon.png",
		Image = "ArcaneImage.png",
		Introduced = "29",
		IsRefreshable = true,
		Link = "Page Name",
		MaxRank = 5,
		Name = "Arcane Name",
		Rarity = "Rare",
		Type = "Primary",
	},
```

| Key/Column Name | [Arsenal](/w/Arsenal "Arsenal") EN L10n | [Public Export](/w/Public_Export "Public Export") Equivalent | Internal Equivalent | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `CodexSecret` | N/A | `codexSecret` | `CodexSecret` | Boolean | ✔️ | Whether or not the Arcane has an entry in the [Codex](/w/Codex "Codex") before the player acquires it; defaults to true | `true` |
| `CompatibilityTags` | N/A | N/A | `CompatibilityTags` | Table (array of strings) | ❌ | Tags that denote item compatibility. In other words, an item with one these tags can have this particular Arcane installed. | `{ "POWER_WEAPON" }` |
| `Description` | N/A | `levelStats` | `EnhancementTag` | String | ✔️ | Description of arcane at max rank | `"3% chance for +30% Shield Recharge for 12s"` |
| `DescriptionPlain` | N/A | N/A | N/A | String | ✔️ | User-contributed [plain language](/w/WARFRAME_Wiki:Plain_Language "WARFRAME Wiki:Plain Language") description of the Arcane at max rank without scaling stat numbers. Can include hidden effects not included in original description | `"Increases base damage"` |
| `Dissolution` | N/A | N/A | N/A | Number (integer) | ✔️ | Amount of [Vosfor](/w/Vosfor "Vosfor") for [Arcane Dissolution](/w/Arcane_Dissolution "Arcane Dissolution") | `20` |
| `Icon` | N/A | N/A | N/A | String | ✔️ | Image file name of the resized arcane image to x64 as uploaded to the wiki | `"ArcaneAegis64x.png"` |
| `Image` | N/A | `textureLocation` | `Icon` | String | ✔️ | Image file name of the arcane as uploaded to the wiki | `"ArcaneAegis.png"` |
| `IncompatibilityTags` | N/A | N/A | `IncompatibilityTags` | Table (array of strings) | ❌ | Tags that denote item incompatibility. In other words, items with these tags cannot have this particular Arcane installed. | `{ "OPERATOR_SUIT" }` |
| `InternalName` | N/A | `uniqueName` | `TypeName` | String | ❌ | The full unique name of an arcane formatted as a file path | `"/Lotus/Upgrades/CosmeticEnhancers/Offensive/LongGunSpeedOnCrit"` |
| `Introduced` | N/A | N/A | N/A | String | ✔️ | The game version in which the arcane was first introduced in the global build of [WARFRAME](/w/WARFRAME "WARFRAME") | `"30.5"` or `"Specters of the Rail"` |
| `IsRefreshable` | N/A | N/A | `CanReproc` | Boolean | ✔️ | Whether or not the arcane's effect(s) are refreshable in duration while active | `true` |
| `Link` | N/A | N/A | N/A | String | ✔️ | Page/article link to the arcane on the wiki | `"Arcane Energize"` |
| `MaxRank` | N/A | N/A | `FusionLimit` | Number (integer) | ✔️ | Maximum rank that arcane can be upgraded to | `5` |
| `Name` | N/A | `name` | `LocalizeTag` | String | ✔️ | Name of arcane | `"Arcane Energize"` |
| `Rarity` | N/A | `rarity` | `Rarity` | String | ✔️ | Rarity of the arcane | `"Legendary"` |
| `Type` | N/A | N/A | `ItemCompatibility` | String | ✔️ | The class of items that the arcane can be equipped on | `"Warframe"` |
| `UpgradeTypes` | N/A | N/A | `UpgradeType` | String | ❌ | Upgrade tags associated with the Arcane for categorization and to reflect the specific internal bonus it adds (sometimes localized description does not explain full functionality). Arcanes whose functionality are derived from Lua scripts (i.e. complex/unorthodox behavior) will not have this key set. This key is solely for Arcanes that provide simple stat bonuses. | `GAMEPLAY_FACTION_DAMAGE` |

## Data Validation

[[edit](/w/Module:Arcane/data/doc?action=edit&section=2 "Edit Section using Source Editor:
Data Validation")]

### Checking for required keys

[[edit](/w/Module:Arcane/data/doc?action=edit&section=3 "Edit Section using Source Editor:
Checking for required keys")]

**p.checkRequiredKeysExist(frame): There are a total of 72 key-value errors**

1. "[Melee Animosity](/w/Melee_Animosity "Melee Animosity")" is missing `DescriptionPlain`
2. "[Melee Assimilation](/w/Melee_Assimilation "Melee Assimilation")" is missing `DescriptionPlain`
3. "[Melee Careen](/w/Melee_Careen "Melee Careen")" is missing `DescriptionPlain`
4. "[Melee Crescendo](/w/Melee_Crescendo "Melee Crescendo")" is missing `DescriptionPlain`
5. "[Melee Doughty](/w/Melee_Doughty "Melee Doughty")" is missing `DescriptionPlain`
6. "[Melee Duplicate](/w/Melee_Duplicate "Melee Duplicate")" is missing `DescriptionPlain`
7. "[Melee Exposure](/w/Melee_Exposure "Melee Exposure")" is missing `DescriptionPlain`
8. "[Melee Fortification](/w/Melee_Fortification "Melee Fortification")" is missing `DescriptionPlain`
9. "[Melee Influence](/w/Melee_Influence "Melee Influence")" is missing `DescriptionPlain`
10. "[Melee Retaliation](/w/Melee_Retaliation "Melee Retaliation")" is missing `DescriptionPlain`
11. "[Melee Scourge](/w/Melee_Scourge "Melee Scourge")" is missing `DescriptionPlain`
12. "[Melee Vortex](/w/Melee_Vortex "Melee Vortex")" is missing `DescriptionPlain`
13. "[Molt Augmented](/w/Molt_Augmented "Molt Augmented")" is missing `DescriptionPlain`
14. "[Molt Efficiency](/w/Molt_Efficiency "Molt Efficiency")" is missing `DescriptionPlain`
15. "[Molt Reconstruct](/w/Molt_Reconstruct "Molt Reconstruct")" is missing `DescriptionPlain`
16. "[Molt Vigor](/w/Molt_Vigor "Molt Vigor")" is missing `DescriptionPlain`
17. "[Pax Bolt](/w/Pax_Bolt "Pax Bolt")" is missing `DescriptionPlain`
18. "[Pax Charge](/w/Pax_Charge "Pax Charge")" is missing `DescriptionPlain`
19. "[Pax Seeker](/w/Pax_Seeker "Pax Seeker")" is missing `DescriptionPlain`
20. "[Pax Soar](/w/Pax_Soar "Pax Soar")" is missing `DescriptionPlain`
21. "[Primary Blight](/w/Primary_Blight "Primary Blight")" is missing `DescriptionPlain`
22. "[Primary Bulwark](/w/Primary_Bulwark "Primary Bulwark")" is missing `DescriptionPlain`
23. "[Primary Compression](/w/Primary_Compression "Primary Compression")" is missing `DescriptionPlain`
24. "[Primary Crux](/w/Primary_Crux "Primary Crux")" is missing `DescriptionPlain`
25. "[Primary Darkshot](/w/Primary_Darkshot "Primary Darkshot")" is missing `DescriptionPlain`
26. "[Primary Deadhead](/w/Primary_Deadhead "Primary Deadhead")" is missing `DescriptionPlain`
27. "[Primary Debilitate](/w/Primary_Debilitate "Primary Debilitate")" is missing `DescriptionPlain`
28. "[Primary Dexterity](/w/Primary_Dexterity "Primary Dexterity")" is missing `DescriptionPlain`
29. "[Primary Exhilarate](/w/Primary_Exhilarate "Primary Exhilarate")" is missing `DescriptionPlain`
30. "[Primary Frostbite](/w/Primary_Frostbite "Primary Frostbite")" is missing `DescriptionPlain`
31. "[Primary Merciless](/w/Primary_Merciless "Primary Merciless")" is missing `DescriptionPlain`
32. "[Primary Obstruct](/w/Primary_Obstruct "Primary Obstruct")" is missing `DescriptionPlain`
33. "[Primary Overcharge](/w/Primary_Overcharge "Primary Overcharge")" is missing `DescriptionPlain`
34. "[Primary Plated Round](/w/Primary_Plated_Round "Primary Plated Round")" is missing `DescriptionPlain`
35. "[Residual Boils](/w/Residual_Boils "Residual Boils")" is missing `DescriptionPlain`
36. "[Residual Malodor](/w/Residual_Malodor "Residual Malodor")" is missing `DescriptionPlain`
37. "[Residual Shock](/w/Residual_Shock "Residual Shock")" is missing `DescriptionPlain`
38. "[Residual Viremia](/w/Residual_Viremia "Residual Viremia")" is missing `DescriptionPlain`
39. "[Secondary Cryogenic](/w/Secondary_Cryogenic "Secondary Cryogenic")" is missing `DescriptionPlain`
40. "[Secondary Dauntless](/w/Secondary_Dauntless "Secondary Dauntless")" is missing `DescriptionPlain`
41. "[Secondary Deadhead](/w/Secondary_Deadhead "Secondary Deadhead")" is missing `DescriptionPlain`
42. "[Secondary Dexterity](/w/Secondary_Dexterity "Secondary Dexterity")" is missing `DescriptionPlain`
43. "[Secondary Encumber](/w/Secondary_Encumber "Secondary Encumber")" is missing `DescriptionPlain`
44. "[Secondary Enervate](/w/Secondary_Enervate "Secondary Enervate")" is missing `DescriptionPlain`
45. "[Secondary Fortifier](/w/Secondary_Fortifier "Secondary Fortifier")" is missing `DescriptionPlain`
46. "[Secondary Irradiate](/w/Secondary_Irradiate "Secondary Irradiate")" is missing `DescriptionPlain`
47. "[Secondary Kinship](/w/Secondary_Kinship "Secondary Kinship")" is missing `DescriptionPlain`
48. "[Secondary Merciless](/w/Secondary_Merciless "Secondary Merciless")" is missing `DescriptionPlain`
49. "[Secondary Outburst](/w/Secondary_Outburst "Secondary Outburst")" is missing `DescriptionPlain`
50. "[Secondary Shiver](/w/Secondary_Shiver "Secondary Shiver")" is missing `DescriptionPlain`
51. "[Secondary Surge](/w/Secondary_Surge "Secondary Surge")" is missing `DescriptionPlain`
52. "[Secondary Targe](/w/Secondary_Targe "Secondary Targe")" is missing `DescriptionPlain`
53. "[Shotgun Chipflip](/w/Shotgun_Chipflip "Shotgun Chipflip")" is missing `DescriptionPlain`
54. "[Shotgun Vendetta](/w/Shotgun_Vendetta "Shotgun Vendetta")" is missing `DescriptionPlain`
55. "[Theorem Contagion](/w/Theorem_Contagion "Theorem Contagion")" is missing `DescriptionPlain`
56. "[Theorem Demulcent](/w/Theorem_Demulcent "Theorem Demulcent")" is missing `DescriptionPlain`
57. "[Theorem Infection](/w/Theorem_Infection "Theorem Infection")" is missing `DescriptionPlain`
58. "[Virtuos Forge](/w/Virtuos_Forge "Virtuos Forge")" is missing `DescriptionPlain`
59. "[Virtuos Fury](/w/Virtuos_Fury "Virtuos Fury")" is missing `DescriptionPlain`
60. "[Virtuos Ghost](/w/Virtuos_Ghost "Virtuos Ghost")" is missing `DescriptionPlain`
61. "[Virtuos Null](/w/Virtuos_Null "Virtuos Null")" is missing `DescriptionPlain`
62. "[Virtuos Shadow](/w/Virtuos_Shadow "Virtuos Shadow")" is missing `DescriptionPlain`
63. "[Virtuos Spike](/w/Virtuos_Spike "Virtuos Spike")" is missing `DescriptionPlain`
64. "[Virtuos Strike](/w/Virtuos_Strike "Virtuos Strike")" is missing `DescriptionPlain`
65. "[Virtuos Surge](/w/Virtuos_Surge "Virtuos Surge")" is missing `DescriptionPlain`
66. "[Virtuos Tempo](/w/Virtuos_Tempo "Virtuos Tempo")" is missing `DescriptionPlain`
67. "[Virtuos Trojan](/w/Virtuos_Trojan "Virtuos Trojan")" is missing `DescriptionPlain`
68. "[Zid-An Asheir](/w/Zid-An_Asheir "Zid-An Asheir")" is missing `DescriptionPlain`
69. "[Zid-An Haras](/w/Zid-An_Haras "Zid-An Haras")" is missing `DescriptionPlain`
70. "[Zid-An Osbok](/w/Zid-An_Osbok "Zid-An Osbok")" is missing `DescriptionPlain`
71. "[Zid-An Sek-Eel](/w/Zid-An_Sek-Eel "Zid-An Sek-Eel")" is missing `DescriptionPlain`
72. "[Zid-An Uskos](/w/Zid-An_Uskos "Zid-An Uskos")" is missing `DescriptionPlain`

### Validating data types of values

[[edit](/w/Module:Arcane/data/doc?action=edit&section=4 "Edit Section using Source Editor:
Validating data types of values")]

**p.validateDataTypes(frame): There are a total of 2 key-value errors**

1. "[Exodia Contagion](/w/Exodia_Contagion "Exodia Contagion")" contains a boolean type instead of a number type for `Dissolution`
2. "[Exodia Epidemic](/w/Exodia_Epidemic "Exodia Epidemic")" contains a boolean type instead of a number type for `Dissolution`

