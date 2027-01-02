---
title: "Module:Weapons/data/companion"
wiki_url: "https://wiki.warframe.com/w/Module/Weapons/data/companion"
wiki_timestamp: "2027-01-01T19:27:52Z"
---

Database of [WARFRAME](/w/WARFRAME "WARFRAME")'s [companion](/w/Companion "Companion") [weapons](/w/Weapons "Weapons").

[![](/images/thumb/Photo-4.png/60px-Photo-4.png?13cbd)](/w/Lotus "Lotus")

*"It's taking longer than I calculated."*

**This page is actively being worked on** and may not be completely correct. Please assist in making this page accurate by [adding more info](https://wiki.warframe.com/w/Module:Weapons/data/companion?action=edit). For guidance on performing research, see [WARFRAME Wiki:Research](/w/WARFRAME_Wiki:Research "WARFRAME Wiki:Research").

Update ExplosionDelay key to store a 2-tuple value (2-element table) for minimum delay and maximum delay.

Hey! You! Here to update something that's out of date? Follow these easy steps:

1. Open the relevant [Horizontal Partition](/w/Module:Weapons/data#Horizontal_Partitions_(and_where_to_update_data) "Module:Weapons/data") and click "Edit Source" on the top right of the page.
2. Use `CTRL+F` to find the data for the weapon.
3. Find the number/string that's wrong.
4. Change the number/string and save the page.

That's it! After you've done that, the data will proliferate out to all the relevant pages.

If you're adding new data instead of just changing existing data, try to use an example of how things are entered if you're not quite sure what to do.

(Oh, order doesn't matter, but spelling and capitalization do. For example, it doesn't matter if Disposition is first or last)

Thanks, you're awesome!

[User:Falterfire](/w/User:Falterfire "User:Falterfire")

## Contents

* [1 Horizontal Partitions (and where to update data)](#Horizontal_Partitions_(and_where_to_update_data))
* [2 Attack Data Schema](#Attack_Data_Schema)
  + [2.1 Bonuses](#Bonuses)
* [3 Gun Entry Schema](#Gun_Entry_Schema)
* [4 Melee Entry Schema](#Melee_Entry_Schema)
* [5 For Module Use](#For_Module_Use)
* [6 Preprocessed Data](#Preprocessed_Data)
* [7 Export Data](#Export_Data)
* [8 Weapon Edge Cases](#Weapon_Edge_Cases)
* [9 Where To Source Weapon Data](#Where_To_Source_Weapon_Data)
  + [9.1 Where To Find Weapon Metadata](#Where_To_Find_Weapon_Metadata)
* [10 Data Validation](#Data_Validation)
  + [10.1 Validate data types of key-value pairs](#Validate_data_types_of_key-value_pairs)
  + [10.2 Checking missing keys](#Checking_missing_keys)
  + [10.3 Validate Attack tables](#Validate_Attack_tables)
  + [10.4 Validate required weapon table keys](#Validate_required_weapon_table_keys)
* [11 Weapon Data](#Weapon_Data)
* [12 References](#References)

:   *Last updated: Fri, 01 Jan 2027 19:27:52 +0000 (UTC) by [User:Niconator666](/w/User:Niconator666?action=edit&redlink=1 "User:Niconator666 (page does not exist)") ([change log](https://wiki.warframe.com/w/Module:Weapons/data/companion?diff=0))*

## Horizontal Partitions (and where to update data)

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-1 "Edit Section using Source Editor:
Horizontal Partitions (and where to update data)")]

* [Module:Weapons/data/primary](/w/Module:Weapons/data/primary "Module:Weapons/data/primary") - [Primary Weapons](/w/Primary_Weapon "Primary Weapon")
* [Module:Weapons/data/secondary](/w/Module:Weapons/data/secondary "Module:Weapons/data/secondary") - [Secondary Weapons](/w/Secondary_Weapon "Secondary Weapon")
* [Module:Weapons/data/melee](/w/Module:Weapons/data/melee "Module:Weapons/data/melee") - [Melee](/w/Melee "Melee") weapons
* [Module:Weapons/data/archwing](/w/Module:Weapons/data/archwing "Module:Weapons/data/archwing") - [Archguns](/w/Archgun "Archgun") and [Archmelees](/w/Archmelee "Archmelee")
* Module:Weapons/data/companion - [Companion](/w/Companion "Companion") weapons
* [Module:Weapons/data/railjack](/w/Module:Weapons/data/railjack "Module:Weapons/data/railjack") - [Railjack](/w/Railjack "Railjack") turrets and ordnances
* [Module:Weapons/data/modular](/w/Module:Weapons/data/modular "Module:Weapons/data/modular") - [Amps](/w/Amp "Amp"), [Zaws](/w/Zaw "Zaw"), and [Kitguns](/w/Kitgun "Kitgun")
* [Module:Weapons/data/misc](/w/Module:Weapons/data/misc "Module:Weapons/data/misc") - everything else

For [Conclave](/w/Conclave "Conclave") data:

* [Module:Weapons/Conclave/data/primary](/w/Module:Weapons/Conclave/data/primary "Module:Weapons/Conclave/data/primary") - Primary Weapons
* [Module:Weapons/Conclave/data/secondary](/w/Module:Weapons/Conclave/data/secondary "Module:Weapons/Conclave/data/secondary") - Secondary Weapons
* [Module:Weapons/Conclave/data/melee](/w/Module:Weapons/Conclave/data/melee "Module:Weapons/Conclave/data/melee") - Melee Weapons

## Attack Data Schema

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-2 "Edit Section using Source Editor:
Attack Data Schema")]

```lua
	{
		AttackIndex = 1,
		AttackName = "Normal Attack",
		AmmoCost = 1,
		BurstCount = 1,
		Damage = { Impact = 1, Puncture = 1, Slash = 1 },
		CritChance = 0.1,
		CritMultiplier = 1,
		StatusChance = 0.1,
		FireRate = 1.0,
		Falloff = { StartRange = 400, EndRange = 600, Reduction = 0.2 },
		ShotType = "Hit-Scan",
		ShotSpeed = 1,
		Trigger = "Semi-Auto"
	},
```

| Key/Column Name | [Arsenal](/w/Arsenal "Arsenal") EN L10n | [Public Export](/w/Public_Export "Public Export") Equivalent | Internal Equivalent | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `AltFireCharges` | N/A | N/A | N/A | Table (map of integers) | ❌ | For alternate fires that have to be charged up by `Kills` or `Hits`, how many of these they need | `{ Kills = 5 }` |
| `AppliedTwice` | N/A | N/A | N/A | Table (array of strings) | ❌ | Bonuses that count twice for this attack, one on top of the other: (1 + bonus)² instead of 1 + bonus; see <#Bonuses> for their names. Not for what every weapon applies twice, such as [Faction Damage Bonuses](/w/Faction_Damage_Bonus "Faction Damage Bonus") on [damage over time](/w/Damage_over_Time "Damage over Time") | `{ "CritMultiplier", "FlatCritChance" }` |
| `ArmingDistance` | N/A | N/A | N/A | Number (float) | ❌ | For projectiles that explode, the distance in meters that they have to travel before they can | `7` |
| `AttackIndex` | N/A | N/A | N/A | Number (integer) | ✔️ | Entry number for the attack | 1 |
| `AttackName` | Varies | N/A | N/A | String | ❌ | Name of attack; defaults to "Normal Attack" | `"Normal Attack"` or `"AoE Explosion"` |
| `AttackParentIndex` | N/A | N/A | N/A | Number (integer) | ❌ | Entry number for the parent attack, usually applies to AoE component of attacks | 1 |
| `AmmoCost` | N/A | N/A | `ammoRequirement` | Number (float) | ✔️ | Ammo consumed on a single attack input; defaults to nil | `0.5` or `10` |
| `AmmoType` | N/A | N/A | `ammoType` | String | ❌ | Type of ammo pickups that replenishes ammo reserves; "None" for battery weapons and "Energy" for those that use Warframe energy | `"Primary"` |
| `BodyPunchThrough` | N/A | N/A | N/A | Boolean | ❌ | Whether or not the attack passes through any number of enemies ([infinite body punch through](/w/Punch_Through#Infinite_Body_Punch_Through "Punch Through")), regardless of its `PunchThrough`, which is a depth in meters and counts for surfaces, too | `true` |
| `BonusShare` | N/A | N/A | N/A | Table (map of floats) | ❌ | Bonuses that count for this attack by another share than usual, as a decimal: 0.5 if only half of it counts, 2 if it counts double, 1 if it counts in full although it usually doesn't; see <#Bonuses> for their names | `{ FireRate = 0.5 }` |
| `Bounces` | N/A | N/A | N/A | Number (integer) | ❌ | Number of times that the projectile bounces off surfaces before it ends, explodes for good, or returns; defaults to 0 | `3` |
| `BurstCount` | N/A | N/A | `NumShots` | Number (integer) | ❌ | For burst-fire weapons, the number of shots per burst; omit for attacks that shoot bursts that scale off magazine size (e.g  [Pandero](/w/Pandero "Pandero")) | `4` |
| `BurstDelay` | N/A | N/A | `BurstDelay` | Number (float) | ❌ | For burst-fire weapons, the time in seconds between shooting each individual shot in a burst. | `0.061` |
| `BurstReloadDelay` | N/A | N/A | N/A | Number (float) | ❌ | Only for burst-fire attacks that scale off magazine size (e.g  [Pandero](/w/Pandero "Pandero")), the time after a burst before an automatic reload commences. This value is derived from the inverse of internal fire rates of burst attacks (1 ÷ fireRate). | `0.2` |
| `ChainDamage` | N/A | N/A | N/A | Number (float) | ❌ | For attacks that chain or ricochet to other enemies, the damage of a chain as a share of the previous one's, or of the first enemy's if all chains start from there (see `ChainsFromFirst`) | `0.5` |
| `ChainRange` | N/A | N/A | N/A | Number (float) | ❌ | For attacks that chain or ricochet to other enemies, how far one of these jumps reaches in meters | `10` |
| `ChainsFromFirst` | N/A | N/A | N/A | Boolean | ❌ | For attacks that chain to other enemies, whether or not all chains start from the first enemy hit, instead of each from the previous one; defaults to false | `true` |
| `ChainTargets` | N/A | N/A | N/A | Number (integer) | ❌ | For attacks that chain or ricochet to other enemies, the number of enemies hit after the first one; defaults to 0 | `3` |
| `ChargeHoldLimit` | N/A | N/A | N/A | Number (float) | ❌ | For charged attacks, the time in seconds that a full charge can be held until it fires by itself, or, for  [Lenz](/w/Lenz "Lenz"), is lost; 0 if it fires as soon as it is charged. Left out if there is no limit | `2` |
| `ComboGain` | N/A | N/A | N/A | Number (integer) | ❌ | Number of [Melee Combo](/w/Melee_Combo "Melee Combo") points per enemy hit, no matter how many pellets hit it, if this attack has a number of its own; 0 if it does not build combo | `5` |
| `CountsAsHeavy` | N/A | N/A | N/A | Boolean | ❌ | For projectiles and explosions of melee weapons, whether or not they count as a [heavy attack](/w/Melee#Heavy_Attack "Melee"), i.e. benefit from heavy attack bonuses and the [Melee Combo](/w/Melee_Combo "Melee Combo") multiplier | `true` |
| `Damage` | Damage | `damagePerShot` and `totalDamage` | `AttackData` | Table (map of floats) | ✔️ | Table of [damage](/w/Damage "Damage") types that the weapon deals and their individual damage values. Possible keys: Impact, Puncture, Slash, Cold, Electricity, Heat, Toxin, Blast, Corrosive, Gas, Magnetic, Radiation, Viral, Void, and MinProgenitorBonus (random element for Kuva/Tenet weapons) | `{ Impact = 100, Puncture = 25, Slash = 30 }` |
| `ChargeTime` | Charge Rate | N/A | `ChargeTime` | Number (float) | ❌ | For charged attacks, the base charge time for a fully charged attack | `0.5` |
| `CritChance` | Critical Chance | `criticalChance` | `CriticalChance` or `criticalHitChance` | Number (float) | ✔️ | Attack's base [critical chance](/w/Critical_Hit "Critical Hit") as a decimal | `0.25` |
| `CritMultiplier` | Critical Multiplier | `criticalMultiplier` | `CriticalMultiplier` or `criticalHitDamageMultiplier` | Number (float) | ✔️ | Attack's base [critical hit multiplier](/w/Critical_Hit "Critical Hit") as a scalar | `2.2` |
| `Detonation` | N/A | N/A | N/A | Table (array of strings) | ❌ | For AoE attacks, what sets off the explosion if it isn't just the impact: "Impact", "Timer" (see `ExplosionDelay`), "Remote" (by the player), "Proximity", or "Reload" | `{ "Remote", "Timer" }` |
| `EffectDuration` | N/A | N/A | N/A | Number (float) | ❌ | For special attacks, the time in seconds that a special effect lasts for (e.g.  [Pox](/w/Pox "Pox")'s toxin clouds or  [Zenistar](/w/Zenistar "Zenistar")'s disc) | `5` |
| `ExplosionDelay` | Embed Delay | N/A | `EmbedTime` | Number (float) | ❌ | For AoE attacks, the time in seconds between initial shot and explosion; the same as "Embed Delay" stat in-game | `0.5` |
| `ExtraHeadshotDmg` | N/A | N/A | N/A | Number (float) | ❌ | Additional bonus damage on headshots for weapons such as  [Cernos Prime](/w/Cernos_Prime "Cernos Prime"); `-2` if headshots deal no more than body shots, as for  [Arca Plasmor](/w/Arca_Plasmor "Arca Plasmor") | `0.5` |
| `ExtraStatusDuration` | N/A | N/A | N/A | Number (float) | ❌ | Time in seconds that the [Status Effects](/w/Status_Effect "Status Effect") of this attack last longer than usual, added before bonuses to status duration | `9` |
| `Falloff` | Falloff | N/A | `damageFallOff` and `damageFallOffMinDamage` or `ExplosionFallOff` and `DamageRadius` | Table (map of floats) | ❌ | Attack's base [Damage Falloff](/w/Damage_Falloff "Damage Falloff") stats; includes starting distance in meters when falloff multiplier comes into play, ending distance in meters when falloff multipler is at max reduction, and the maximum damage reduction as a decimal | `{ StartRange = 0, EndRange = 5, Reduction = 0.5 }` |
| `FireRate` | Fire Rate | `fireRate` | `fireRate` (stored as a whole number representing number shots per minute, have to divide by 60s to get arsenal Fire Rate) | Number (float) | ✔️ | Attack's base [Fire Rate](/w/Fire_Rate "Fire Rate") or [Attack Speed](/w/Attack_Speed "Attack Speed") multiplier | `6.5` |
| `ForcedProcRange` | N/A | N/A | N/A | Number (float) | ❌ | Distance in meters up to which the attack applies its `ForcedProcs`, if they are limited to one | `14` |
| `ForcedProcs` | N/A | N/A | `ForcedProcs` | Table (array of strings) | ❌ | Attack's forced procs, if any | `{ "Impact", "Slash" }` |
| `ForcedProcStacks` | N/A | N/A | N/A | Number (integer) | ❌ | Number of stacks that the attack applies of its `ForcedProcs`; defaults to 1 | `7` |
| `Gravity` | N/A | N/A | N/A | Boolean | ❌ | Whether or not the projectile drops as it travels | `true` |
| `HomingAngle` | N/A | N/A | N/A | Number (float) | ❌ | For projectiles that home in on enemies, the angle in degrees within which they do | `30` |
| `HomingRange` | N/A | N/A | N/A | Number (float) | ❌ | For projectiles that home in on enemies, the distance in meters within which they do | `24` |
| `Ignores` | N/A | N/A | N/A | Table (array of strings) | ❌ | Bonuses that have no effect on this attack, though they usually have on attacks of its kind; see <#Bonuses> for their names | `{ "Multishot" }` |
| `IncarnonCharges` | N/A | N/A | N/A | Number (integer) | ❌ | For guns, the number of available shots while in [Incarnon Mode](/w/Incarnon_Mode "Incarnon Mode") | 160 |
| `IsSilent` | Noise | `noise` | `IsSilenced` or `SilentProjectile` | Boolean | ❌ | Whether or not an attack has a silent [Noise Level](/w/Noise_Level "Noise Level"); defaults to false | `true` |
| `Lifetime` | N/A | N/A | N/A | Number (float) | ❌ | Time in seconds after which the projectile disappears or explodes if it hits nothing; for what remains after a hit see `EffectDuration` | `2` |
| `LineOfSightBeyond` | N/A | N/A | N/A | Number (float) | ❌ | For AoE attacks that check for [Line of Sight](/w/Line_of_Sight "Line of Sight"), the distance in meters from their center beyond which they do; 0 if they always do. AoE attacks without this key hit enemies behind cover and through walls | `4` |
| `LockOnAngle` | N/A | N/A | N/A | Number (float) | ❌ | For attacks that lock on to enemies, the largest angle in degrees between the reticle and an enemy at which they do | `40` |
| `LockOnRange` | N/A | N/A | N/A | Number (float) | ❌ | For attacks that lock on to enemies, the distance in meters within which they do | `10` |
| `MaxActive` | N/A | N/A | N/A | Number (integer) | ❌ | Number of projectiles of this attack that can be out at the same time, e.g. grenades, mines, or a thrown glaive | `5` |
| `MaxSpread` | Max Deviation | N/A | `AIMED_ACCURACY.Spread.SHOOTING.range[1]` | Number (float) | ❌ | Attack's maximum spread range. Arsenal accuracy is calculated as the inverse of the average spread multiplied by 100. | `16` |
| `MaxTargets` | N/A | N/A | N/A | Number (integer) | ❌ | Number of enemies that a single shot can hit, if limited by something other than punch through or chains | `4` |
| `MinCharge` | N/A | N/A | N/A | Number (float) | ❌ | For charged attacks, the share of a full charge that is needed to fire; 1 if it only fires fully charged | `0.25` |
| `MinSpread` | Deviation With Aim | N/A | `AIMED_ACCURACY.Spread.SHOOTING.range[0]` | Number (float) | ❌ | Attack's minimum spread range. Arsenal accuracy is calculated as the inverse of the average spread multiplied by 100. | `6` |
| `Multiplicative` | N/A | N/A | N/A | Table (array of strings) | ❌ | Bonuses that multiply the damage of this attack with all others, although they usually add to those of their kind, or do not raise damage at all: `Multishot` if it does so instead of adding projectiles, `Magazine` if a larger magazine means more damage; see <#Bonuses> for their names | `{ "ConditionOverload" }` |
| `Multishot` | Multishot | `multishot` | `fireIterations` | Number (integer) | ❌ | Attack's base [Multishot](/w/Multishot "Multishot") value; defaults to 1. For an attack that another one causes (see `AttackParentIndex`), how many of it a single shot makes in total, e.g. 3 for  [Kulstar](/w/Kulstar "Kulstar")'s cluster bombs and also 3 for their explosions | `10` |
| `PerfectCharge` | N/A | N/A | N/A | Table (map of floats) | ❌ | For perfect shots, the part of the charge in which they have to be released, as decimals | `{ Start = 0.7, End = 0.9 }` |
| `PullRadius` | N/A | N/A | N/A | Number (float) | ❌ | For attacks that pull enemies in, the radius in meters within which they do | `10` |
| `PunchThrough` | Punch Through | N/A | `PunctureDepth` or `tracePunctureDepth` | Number (float) | ❌ | Attack's base [Punch Through](/w/Punch_Through "Punch Through") value in meters; defaults to 0 | `1.5` |
| `Radius` | N/A | N/A | N/A | Number (float) | ❌ | Radius of the projectile or beam itself in meters, i.e. half its width; for the radius of an explosion see `Range` | `2.2` |
| `RampStart` | N/A | N/A | N/A | Number (float) | ❌ | For [Continuous Weapons](/w/Continuous_Weapon "Continuous Weapon"), the share of its damage that the beam starts with; defaults to 0.2. The first hit already deals more, since the damage has ramped up until then | `0.6` |
| `RampTime` | N/A | N/A | N/A | Number (float) | ❌ | For [Continuous Weapons](/w/Continuous_Weapon "Continuous Weapon"), the time in seconds until the beam deals its full damage; defaults to 0.6 | `0.5` |
| `Range` | Range | N/A | `traceDistance` or `DamageRadius` | Number (float) | ❌ | For maximum range of a particular attack in meters. For AoE attacks, the base radius of area of effect in meters. | `40` |
| `SelfStagger` | N/A | N/A | N/A | Boolean | ❌ | For AoE attacks, whether or not the explosion can inflict [self-stagger](/w/Stagger "Stagger") | `true` |
| `ShotType` | N/A | N/A | `HitType` | String | ✔️ | Attack's shot type (e.g. "Hit-Scan", "Projectile", and "AoE" for area of effects) | `Projectile` |
| `ShotSpeed` | N/A | N/A | `KinematicMaxSpeed` or `ForwardVel` | Number (integer) | ❌ | For projectile attacks, the attack's maximum [projectile speed](/w/Projectile_Speed "Projectile Speed") in meters per second (not initial or minimum speed) | `50` |
| `StatusChance` | Status | `procChance` | `ProcChance` | Number (float) | ✔️ | Attack's base [status chance](/w/Status_Effect "Status Effect") as a decimal | `0.2` |
| `SyndicateEffect` | N/A | N/A | N/A | String | ❌ | For [Syndicate](/w/Syndicate "Syndicate") weapons, the [Syndicate Radial Effect](/w/Syndicate_Radial_Effects "Syndicate Radial Effects") that it has | `"Entropy"` |
| `TickCount` | N/A | N/A | N/A | Number (integer) | ❌ | For attacks that deal damage over time, the number of ticks | `3` |
| `TickInterval` | N/A | N/A | N/A | Number (float) | ❌ | For attacks that deal damage over time, the time in seconds between two ticks | `2` |
| `Trigger` | Trigger | `trigger` | `FireModes` | String | ❌ | For weapons with multiple [Trigger Types](/w/Trigger_Type "Trigger Type"), attack's trigger type | `"Semi-Auto"` |

### Bonuses

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-3 "Edit Section using Source Editor:
Bonuses")]

Names of the bonuses in `AppliedTwice`, `BonusShare`, `Ignores`, and `Multiplicative`:

* `BaseDamage`: base damage, e.g. [![](/images/thumb/SerrationMod.png/22px-SerrationMod.png?0b8ff)](/w/Serration "Serration") [Serration](/w/Serration "Serration")
* `ConditionOverload`: bonuses per status effect on the enemy, e.g. [![](/images/thumb/ConditionOverloadMod.png/22px-ConditionOverloadMod.png?44763)](/w/Condition_Overload "Condition Overload") [Condition Overload](/w/Condition_Overload "Condition Overload") or [![](/images/thumb/GalvanizedAptitudeMod.png/25px-GalvanizedAptitudeMod.png?27a65)](/w/Galvanized_Aptitude "Galvanized Aptitude") [Galvanized Aptitude](/w/Galvanized_Aptitude "Galvanized Aptitude"), see [Condition Overload (Mechanic)](/w/Condition_Overload_(Mechanic) "Condition Overload (Mechanic)"). They usually add to base damage bonuses, and have no effect on attacks with a `ShotType` of `AoE`, slams among them. Such an attack with a share in `BonusShare` gets them for the enemy that its shot hits directly
* `Physical`: [![](/images/thumb/DmgImpactSmall64.png/32px-DmgImpactSmall64.png?27a4e)](/w/Damage/Impact_Damage "Damage/Impact Damage") [Impact](/w/Damage/Impact_Damage "Damage/Impact Damage"), [![](/images/thumb/DmgPunctureSmall64.png/32px-DmgPunctureSmall64.png?59103)](/w/Damage/Puncture_Damage "Damage/Puncture Damage") [Puncture](/w/Damage/Puncture_Damage "Damage/Puncture Damage"), and [![](/images/thumb/DmgSlashSmall64.png/32px-DmgSlashSmall64.png?bab47)](/w/Damage/Slash_Damage "Damage/Slash Damage") [Slash](/w/Damage/Slash_Damage "Damage/Slash Damage"), e.g. [![](/images/thumb/PiercingCaliberMod.png/22px-PiercingCaliberMod.png?cea74)](/w/Piercing_Caliber "Piercing Caliber") [Piercing Caliber](/w/Piercing_Caliber "Piercing Caliber")
* `Elements`: elemental damage, e.g. [![](/images/thumb/HellfireMod.png/22px-HellfireMod.png?fdeac)](/w/Hellfire "Hellfire") [Hellfire](/w/Hellfire "Hellfire")
* `Faction`: [Faction Damage Bonus](/w/Faction_Damage_Bonus "Faction Damage Bonus"), e.g. [![](/images/thumb/BaneofGrineerMod.png/22px-BaneofGrineerMod.png?e027b)](/w/Bane_of_Grineer "Bane of Grineer") [Bane of Grineer](/w/Bane_of_Grineer "Bane of Grineer")
* `CritChance`: critical chance, e.g. [![](/images/thumb/PointStrikeMod.png/22px-PointStrikeMod.png?a7647)](/w/Point_Strike "Point Strike") [Point Strike](/w/Point_Strike "Point Strike")
* `FlatCritChance`: critical chance added after all others, e.g. [![](/images/thumb/ArcaneAvenger.png/44px-ArcaneAvenger.png?95298)](/w/Arcane_Avenger "Arcane Avenger") [Arcane Avenger](/w/Arcane_Avenger "Arcane Avenger")
* `CritMultiplier`: critical damage, e.g. [![](/images/thumb/VitalSenseMod.png/22px-VitalSenseMod.png?b8493)](/w/Vital_Sense "Vital Sense") [Vital Sense](/w/Vital_Sense "Vital Sense")
* `StatusChance`: status chance, e.g. [![](/images/thumb/RifleAptitudeMod.png/22px-RifleAptitudeMod.png?5be43)](/w/Rifle_Aptitude "Rifle Aptitude") [Rifle Aptitude](/w/Rifle_Aptitude "Rifle Aptitude")
* `StatusDuration`: status duration, e.g. [![](/images/thumb/ContinuousMiseryMod.png/22px-ContinuousMiseryMod.png?9e6e0)](/w/Continuous_Misery "Continuous Misery") [Continuous Misery](/w/Continuous_Misery "Continuous Misery")
* `Multishot`: multishot, e.g. [![](/images/thumb/SplitChamberMod.png/22px-SplitChamberMod.png?32e76)](/w/Split_Chamber "Split Chamber") [Split Chamber](/w/Split_Chamber "Split Chamber")
* `FireRate`: fire rate or attack speed, e.g. [![](/images/thumb/SpeedTriggerMod.png/22px-SpeedTriggerMod.png?a9c65)](/w/Speed_Trigger "Speed Trigger") [Speed Trigger](/w/Speed_Trigger "Speed Trigger")
* `ChargeTime`: fire rate where it shortens the charge
* `Reload`: reload speed, e.g. [![](/images/thumb/FastHandsMod.png/22px-FastHandsMod.png?3414c)](/w/Fast_Hands "Fast Hands") [Fast Hands](/w/Fast_Hands "Fast Hands")
* `Magazine`: magazine capacity, e.g. [![](/images/thumb/MagazineWarpMod.png/22px-MagazineWarpMod.png?1733e)](/w/Magazine_Warp "Magazine Warp") [Magazine Warp](/w/Magazine_Warp "Magazine Warp")
* `PunchThrough`: punch through, e.g. [![](/images/thumb/MetalAugerMod.png/22px-MetalAugerMod.png?a8f4c)](/w/Metal_Auger "Metal Auger") [Metal Auger](/w/Metal_Auger "Metal Auger")
* `Range`: range, e.g. [![](/images/thumb/SinisterReachMod.png/22px-SinisterReachMod.png?13dff)](/w/Sinister_Reach "Sinister Reach") [Sinister Reach](/w/Sinister_Reach "Sinister Reach"), [![](/images/thumb/FirestormMod.png/22px-FirestormMod.png?2ea5a)](/w/Firestorm "Firestorm") [Firestorm](/w/Firestorm "Firestorm"), or [![](/images/thumb/ReachMod.png/22px-ReachMod.png?3bb77)](/w/Reach "Reach") [Reach](/w/Reach "Reach")
* `ShotSpeed`: projectile speed, e.g. [![](/images/thumb/TerminalVelocityMod.png/22px-TerminalVelocityMod.png?e98c0)](/w/Terminal_Velocity "Terminal Velocity") [Terminal Velocity](/w/Terminal_Velocity "Terminal Velocity")
* `Headshot`: weak point damage
* `Combo`: the [Melee Combo](/w/Melee_Combo "Melee Combo") multiplier
* `Aiming`: anything that needs to aim

## Gun Entry Schema

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-4 "Edit Section using Source Editor:
Gun Entry Schema")]

```lua
["Long Gun Weapon Name"] = {
	_IgnoreEntry = true,
	_TooltipAttackDisplay = 1,
	Accuracy = 100,
	AmmoMax = 540,
	AmmoPickup = 80,
	AmmoType = "Primary",
	AmmoPickup = 1,
	Attacks = {
		{
			AttackIndex = 1,
			AttackName = "Normal Attack",
			AmmoCost = 0.5,
			BurstCount = 1,
			Damage = { Impact = 1, Puncture = 1, Slash = 1 },
			CritChance = 0.1,
			CritMultiplier = 1,
			StatusChance = 0.1,
			FireRate = 1.0,
			Falloff = { StartRange = 400, EndRange = 600, Reduction = 0.2 },
			MaxSpread = 0,
			MinSpread = 0,
			ShotType = "Hit-Scan",
			ShotSpeed = 100,
			Trigger = "Semi-Auto"
		}
	},
	Class = "Sniper Rifle",
	Conclave = false,
	Disposition = 1.2,
	ExilusPolarity = "Madurai",
	Family = "",
	Image = "Weapon.png",
	Introduced = "",
    Link = "Page Name",
	Magazine = 1,
	Mastery = 1,
	MaxRank = 30,
	Name = "Weapon Name",
	Polarities = { "Madurai" },
	Reload = 1,
	ReloadStyle = "Regenerate",
	SellPrice = 7500,
    Slot = "Primary",
	SniperComboMin = 1,
	SniperComboReset = 1,
	Spool = 5,
	Trigger = "Semi-Auto",
	Traits = { "Grineer" },
	Users = { },
	Zoom = { "2.0x", "4.0x" }
},
```

| Key/Column Name | [Arsenal](/w/Arsenal "Arsenal") EN L10n | [Public Export](/w/Public_Export "Public Export") Equivalent | Internal Equivalent | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `Accuracy` | Accuracy | `accuracy` | N/A | Number (float) | ✔️ | Gun's base [Accuracy](/w/Accuracy "Accuracy") value | `100` |
| `AmmoMax` | Ammo Maximum | N/A | `AmmoCapacity` | Number (integer) | ✔️ | Gun's base maximum reserve ammo (this excludes magazine size) | `210` or `0` (represents infinite ammo, for weapons that don't use ammo) |
| `AmmoPickup` | Ammo Pickup | N/A | `AmmoPickUpCount` | Number (integer) | ❌ | Amount of ammo recovered after walking over an ammo pickup | `1` |
| `Attacks` | N/A | N/A | `AttackData`, `ExplosiveAttack`, `RadialDamage`, `EmbedAttack` | Table | ✔️ | Contains attack data for the weapon | See [#Attack Data Schema](#Attack_Data_Schema) |
| `CalcAlwaysReloads` | N/A | N/A | N/A | Boolean | ❌ | If true calculated DPS uses the reload time as the interval between shots, rather than the reciprocal of Fire Rate. Defaults to true for non-incarnon Bow attacks. | `true` |
| `CalcIgnoresFireRate` | N/A | N/A | N/A | Boolean | ❌ | If true calculated DPS uses no delay between shots. True for the Lanka. | `true` |
| `CalcIgnoresReload` | N/A | N/A | N/A | Boolean | ❌ | If true calculated DPS uses a reload time of 0 rather than the arsenal value. True for the Epitaph | `true` |
| `Class` | N/A | `productCategory` | `IsAbilityWeapon` for Exalted Weapons, otherwise no direct equivalent | String | ✔️ | Weapon class for modding or a subclass of the weapon in its equip slot; in the case of [Exalted Weapons](/w/Exalted_Weapon "Exalted Weapon"), it is just "Exalted Weapon" | `"Sniper Rifle"` |
| `CodexSecret` | N/A | `codexSecret` | `CodexSecret` | Boolean | ❌ | Whether or not the weapon has an entry in the [Codex](/w/Codex "Codex") before the player acquires it; defaults to false | `false` |
| `CompatibilityTags` | N/A | N/A | `CompatibilityTags` | Table (array of strings) | ❌ | Tags that denote item compatibility. In other words, items with these tags can/cannot have a particular mod installed with the same tag. | `{ "POWER_WEAPON" }` |
| `Conclave` | N/A | N/A | `AvailableOnPvp` | Boolean | ❌ | Whether or not the weapon can be used in [Conclave](/w/Conclave "Conclave") | `false` |
| `DefaultUpgrades` | N/A | N/A | `DefaultUpgrades`[[1]](#cite_note-1) | Table (array of strings) | ❌ | Additional upgrades that are innate to the weapon | `{ "/Lotus/Weapons/Grineer/KuvaLich/Upgrades/InnateDamageRandomMod" }` |
| `Disposition` | Riven Disposition | `omegaAttenuation` | `OmegaAttenuation` | Number (float) | ✔️ | [Riven Disposition](/w/Riven_Disposition "Riven Disposition") value | `1.2` |
| `ExilusPolarity` | N/A | N/A | `ArtifactSlots` | String | ❌ | Polarity on Exilus slot | `"Madurai"` |
| `Family` | N/A | N/A | N/A | String | ❌ | Weapon family that it belongs to, corresponding to the [Riven Mod](/w/Riven_Mods "Riven Mods") compatibility | `"Latron"` |
| `HolsterReloadRate` | N/A | N/A | N/A | Number (float) | ❌ | Share of the magazine that is reloaded per second while the weapon is holstered | `0.33` |
| `IncarnonChargeGain` | N/A | N/A | N/A | Number (integer) | ❌ | For guns, the number of Incarnon shots gained by hitting a [Weak Point](/w/Weak_Point "Weak Point") | 10 |
| `IncarnonImage` | N/A | N/A | N/A | String | ❌ | Image file name of the weapon in its [Incarnon](/w/Incarnon "Incarnon") Form as uploaded to the wiki | `"Ack&BruntIncarnon.png"` |
| `Image` | N/A | `textureLocation` | `Icon` | String | ✔️ | Image file name of the weapon as uploaded to the wiki | `"CrpBFG.png"` |
| `InternalName` | N/A | `uniqueName` | `TypeName` | String | ✔️ | The full unique name of a weapon formatted as a file path | `"/Lotus/Weapons/MK1Series/MK1Paris"` |
| `Introduced` | N/A | N/A | N/A | String | ✔️ | The game version in which the weapon was first introduced in the global build of [WARFRAME](/w/WARFRAME "WARFRAME") | `"30.5"` or `"Specters of the Rail"` |
| `IsLichWeapon` | N/A | N/A | `IsKuva` | Boolean | ❌ | Denotes whether or not a weapon is a [Kuva](/w/Category:Kuva_Lich_Weapons "Category:Kuva Lich Weapons") or [Tenet](/w/Category:Tenet_Weapons "Category:Tenet Weapons") weapon | `true` |
| `Link` | N/A | N/A | N/A | String | ✔️ | Page/article link to the weapon on the wiki | `"Artemis Bow (Weapon)"` |
| `Magazine` | Magazine | `magazineSize` | `AmmoClipSize` | Number (integer) | ✔️ | Gun's base magazine size | `45` or `0` (no magazine) |
| `Mastery` | N/A | `masteryReq` | `RequiredLevel` | Number (integer) | ✔️ | [Mastery Rank](/w/Mastery_Rank "Mastery Rank") requirement | `5` |
| `MaxRank` | N/A | N/A | `LevelCap` | Number (integer) | ❌ | Weapon's maximum rank | `30` |
| `ModeSwitchTime` | N/A | N/A | N/A | Number (float) | ❌ | Time in seconds that switching between the weapon's firing modes takes | `1` |
| `Name` | N/A | `name` | `LocalizeTag` | String | ✔️ | Weapon's name | `"Primary Vermisplicer Chamber"` |
| `PerfectReload` | N/A | N/A | N/A | Table (map of floats) | ❌ | For weapons with a perfect reload, the part of the reload in which the button has to be pressed again, as decimals | `{ Start = 0.44, End = 0.56 }` |
| `Polarities` | N/A | N/A | `ArtifactSlots` | Table (array of strings) | ✔️ | Full names of the weapon's non-Universal [polarities](/w/Polarity "Polarity") | `{ "Naramon", "Madurai" }` |
| `Reload` | Reload | `reloadTime` | `reloadTime` or `reloadEndTime`, `reloadLoopTime`, `reloadStartTime` for by shell reloads | Number (float) | ✔️ | Gun's base [reload](/w/Reload "Reload") time in seconds | `3.5` |
| `ReloadDelay` | N/A | N/A | `HeavyBatteryRegenDelay` | Number (float) | ❌ | For rechargeable/battery weapons, the time in seconds after firing before magazine 'recharges' or is replenished. For non-battery weapons, use 0 to indicate a weapon with no delay before reloading on its final shot (such as the  [Vectis](/w/Vectis "Vectis") and  [Exergis](/w/Exergis "Exergis")). | `0.5` |
| `ReloadDelayEmpty` | N/A | N/A | `HeavyBatteryRegenDelayFromEmpty` | Number (float) | ❌ | For rechargeable/battery weapons, the time in seconds after fully depleting magazine before magazine 'recharges' or is replenished | `1` |
| `ReloadEmpty` | N/A | N/A | N/A | Number (float) | ❌ | Reload time in seconds from an empty magazine, if it is not `Reload`; for rechargeable/battery weapons see `ReloadDelayEmpty` | `2.125` |
| `ReloadEnd` | N/A | N/A | N/A | Number (float) | ❌ | For by shell reloads, the time in seconds that the reload takes after the last shell | `0.5` |
| `ReloadRate` | N/A | N/A | `HeavyBatteryRegenRate` | Number (float) | ❌ | For rechargeable/battery weapons, the rate at which magazine 'recharges' or is replenished per second | `40` |
| `ReloadStart` | N/A | N/A | N/A | Number (float) | ❌ | For by shell reloads, the time in seconds that the reload takes before the first shell | `0.8` |
| `ReloadStyle` | N/A | N/A | N/A | String | ❌ | Gun's unique reload type for weapons like  [Cycron](/w/Cycron "Cycron") or  [Corinth](/w/Corinth "Corinth") | `"Regenerate"` or `"ByRound"` |
| `SellPrice` | N/A | N/A | `SellingPrice` | Number (integer) | ❌ | For sellable weapons, the sell price in [Credits](/w/Credits "Credits") when removed from the player's inventory | `25000` |
| `Slot` | N/A | `slot` | `InventorySlot` | String | ✔️ | The weapon slot that the weapon can be equipped on; in the case of [Exalted Weapons](/w/Exalted_Weapon "Exalted Weapon"), it is just their modding class | `"Primary"` |
| `SniperComboMin` | N/A | N/A | `HitReqNextTierOperator` | Number (integer) | ❌ | For sniper rifles, the minimum number of hits to gain combo bonus | `1` |
| `SniperComboReset` | N/A | N/A | `TimeBetweenHits` | Number (integer) | ❌ | For sniper rifles, the number of seconds after last hit before combo number goes down | `3` |
| `Spool` | N/A | N/A | `ContinuousMaxShots` | Number (integer) | ❌ | For auto-spool weapons, number of shots until weapon reaches max [fire rate](/w/Fire_Rate "Fire Rate") | `5` |
| `SpoolStartFireRate` | N/A | N/A | N/A | Number (float) | ❌ | For auto-spool weapons, the share of `FireRate` that they start with | `0.2` |
| `Tradable` | N/A | N/A | `TradeCapability` | Number (integer, enum) | ❌ | Whether or not a weapon is [tradable](/w/Trading "Trading") to other players.  * 0 or nil = not tradable * 1 = weapon itself is tradable only if it is unranked with no Forma and Orokin Catalyst installed * 2 = tradable parts and/or blueprint(s) but weapon itself is not tradable * 3 = indirectly tradable through trading Kuva Liches/Sisters of Parvos ([Adversary System](/w/Adversary_System "Adversary System") in general) * 4 = only fully built components are tradable, not blueprints * 5 = for Robotic weapons that are indirectly tradable if parent companion is tradable | `2` |
| `Trigger` | Trigger | `trigger` | `FireModes` | String | ✔️ | Gun's [Trigger Type](/w/Trigger_Type "Trigger Type") | `"Auto"` or `"Auto / Burst"` |
| `Traits` | N/A | N/A | N/A | Table (array of strings) | ❌ | Gun's categorical traits | `{ "Grineer", "Wraith" }` |
| `UniqueTrait` | N/A | N/A | N/A | Table (map of strings) | ❌ | The weapon's Unique Trait as shown on its Upgrade screen in the [Arsenal](/w/Arsenal "Arsenal"), word for word: its `Description`, its `Name` if it has one, and optionally an `Image`; shown in the infobox | `{ Name = "Suda Specter", Description = "Fatal strikes with this weapon perform a Codex Scan." }` |
| `Users` | N/A | N/A | N/A | Table (array of strings) | ❌ | Name of NPCs that use this weapon | `{ "Stalker", "Shadow Stalker" }` |
| `Zoom` | N/A | N/A | `ZoomLevels` | Table (array of strings) | ❌ | The levels of zoom that the gun offers | `{ "2.0x", "4.5x" }` |

## Melee Entry Schema

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-5 "Edit Section using Source Editor:
Melee Entry Schema")]

```lua
["Melee Weapon Name"] = {
	_IgnoreEntry = true,
	_TooltipAttackDisplay = 1,
	Attacks = {
		{
			AttackIndex = 1,
            AttackName = "Normal Attack",
			Damage = { Impact = 1, Puncture = 1, Slash = 1 },
			CritChance = 0.1,
			CritMultiplier = 2,
			StatusChance = 0.1,
			FireRate = 1
 		},
        {
			AttackIndex = 2
			AttackName = "Slam Attack",
			AttackParentIndex = 1,
			CritChance = 0.1,
			CritMultiplier = 2,
			Damage = { Impact = 1 },
			Falloff = { EndRange = 1, Reduction = 0.5, StartRange = 0 },
			FireRate = 1,
			ForcedProcs = { "Impact" },
			IsSilent = true,
			Range = 1,
			ShotType = "AoE",
			StatusChance = 0.1 
		},
		{
			AttackIndex = 3
			AttackName = "Heavy Slam Attack",
			AttackParentIndex = 1,
			CritChance = 0.1,
			CritMultiplier = 2,
			Damage = { Blast = 1 },
			Falloff = { EndRange = 2, Reduction = 0.3, StartRange = 0 },
			FireRate = 1,
			ForcedProcs = { "Lifted" },
			IsSilent = true,
			Range = 2,
			ShotType = "AoE",
			StatusChance = 0.1 
		}
	},
	BlockAngle = 55,
	Class = "Two-Handed Nikana",
	ComboDur = 5,
	Conclave = false,
	Disposition = 1.2,
	Family = "Tatsu",
	FollowThrough = 0.7,
	HeavyAttack = 1284,
	Image = "Tatsu.png",
	Introduced = "",
    Link = "Page Name",
	Mastery = 1,
	MaxRank = 30,
	MeleeRange = 3,
	Name = "MeleeName",
	Polarities = { "Madurai" },
	SellPrice = 7500,
	SlideAttack = 1,
 	Slot = "Melee",
	StancePolarity = "Madurai",
	SweepRadius = 0.25,
	Traits = { "Tenno" },
	WindUp = 0.7
},
```

| Key/Column Name | [Arsenal](/w/Arsenal "Arsenal") EN L10n | [Public Export](/w/Public_Export "Public Export") Equivalent | Internal Equivalent | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `Attacks` | N/A | N/A | `AttackData`, `ExplosiveAttack`, `RadialDamage`, `EmbedAttack` | Table | ✔️ | Contains attack data for the weapon | See [#Attack Data Schema](#Attack_Data_Schema) |
| `BlockAngle` | Blocking Angle | `blockingAngle` | `ParryAngle` | Number (integer) | ✔️ | Melee's base blocking angle in degrees | `90` |
| `Class` | N/A | `productCategory` | `parent`, `parents`, or `MeleeStyle` | String | ✔️ | Weapon class for modding or a subclass of the weapon in its equip slot; in the case of [Exalted Weapons](/w/Exalted_Weapon "Exalted Weapon"), it is just "Exalted Weapon" | `"Nikana"` |
| `CodexSecret` | N/A | `codexSecret` | `CodexSecret` | Boolean | ❌ | Whether or not the weapon has an entry in the [Codex](/w/Codex "Codex") before the player acquires it; defaults to false | `false` |
| `ComboCap` | N/A | N/A | N/A | Number (integer) | ❌ | Highest [Melee Combo](/w/Melee_Combo "Melee Combo") multiplier; defaults to 12 | `13` |
| `ComboDur` | Combo Duration | `comboDuration` | `TimeBetweenHits` | Number (integer) | ❌ | Melee's base [combo](/w/Combo "Combo") duration in seconds | `5` |
| `ComboStep` | N/A | N/A | N/A | Number (integer) | ❌ | Number of [Melee Combo](/w/Melee_Combo "Melee Combo") points per multiplier; defaults to 20 | `11` |
| `CompatibilityTags` | N/A | N/A | `CompatibilityTags` | Table (array of strings) | ❌ | Tags that denote item compatibility. In other words, items with these tags can/cannot have a particular mod installed with the same tag. | `{ "POWER_WEAPON" }` |
| `Conclave` | N/A | N/A | `AvailableOnPvp` | Boolean | ❌ | Whether or not the weapon can be used in [Conclave](/w/Conclave "Conclave") | `false` |
| `DefaultUpgrades` | N/A | N/A | `DefaultUpgrades` | Table (array of strings) | ❌ | Additional upgrades that are innate to the weapon | `{ "/Lotus/Weapons/Grineer/KuvaLich/Upgrades/InnateDamageRandomMod" }` |
| `Disposition` | Riven Disposition | `omegaAttenuation` | `OmegaAttenuation` | Number (float) | ✔️ | [Riven Disposition](/w/Riven_Disposition "Riven Disposition") value | `0.5` |
| `Family` | N/A | N/A | N/A | String | ❌ | Weapon family that it belongs to, corresponding to the [Riven Mod](/w/Riven_Mods "Riven Mods") compatibility | `"Machete"` |
| `FollowThrough` | Follow Through | `followThrough` | N/A | Number (float) | ✔️ | Melee's base follow through multiplier as a decimal | `0.6` |
| `HeavyAttack` | Heavy Attack | `heavyAttackDamage` | N/A | Number (float) | ✔️ | Melee's base heavy attack damage. For Kuva/Tenet weapons include minimum +25% Progenitor bonus in damage value. | `1284` |
| `IncarnonDuration` | N/A | N/A | N/A | Number (integer) | ❌ | For melees, the duration of Incarnon Mode in seconds | 180 |
| `IncarnonImage` | N/A | N/A | N/A | String | ❌ | Image file name of the weapon in its [Incarnon](/w/Incarnon "Incarnon") Form as uploaded to the wiki | `"Ack&BruntIncarnon.png"` |
| `Image` | N/A | `textureLocation` | `Icon` | String | ✔️ | Image file name of the weapon as uploaded to the wiki | `"Ankyros.png"` |
| `InitialCombo` | N/A | N/A | N/A | Number (integer) | ❌ | Number of [Melee Combo](/w/Melee_Combo "Melee Combo") points that the weapon starts with, without mods | `30` |
| `InternalName` | N/A | `uniqueName` | `TypeName` | String | ✔️ | The full unique name of a weapon formatted as a file path | `"/Lotus/Weapons/MK1Series/MK1Furis"` |
| `Introduced` | N/A | N/A | N/A | String | ✔️ | The game version in which the weapon was first introduced in the global build of [WARFRAME](/w/WARFRAME "WARFRAME") | `"30.5"` or `"Specters of the Rail"` |
| `IsLichWeapon` | N/A | N/A | `IsKuva` | Boolean | ❌ | Denotes whether or not a weapon is a [Kuva](/w/Category:Kuva_Lich_Weapons "Category:Kuva Lich Weapons") or [Tenet](/w/Category:Tenet_Weapons "Category:Tenet Weapons") weapon | `true` |
| `Link` | N/A | N/A | N/A | String | ✔️ | Page/article link to the weapon on the wiki | `"Exalted Blade (Weapon)"` |
| `Mastery` | N/A | `masteryReq` | `RequiredLevel` | Number (integer) | ✔️ | [Mastery Rank](/w/Mastery_Rank "Mastery Rank") requirement | `5` |
| `MaxRank` | N/A | N/A | `LevelCap` | Number (integer) | ❌ | Weapon's maximum rank | `30` |
| `MeleeRange` | Range | `range` | N/A | Number (float) | ✔️ | Melee's base attack range in meters | `2` |
| `MovementSpeed` | N/A | N/A | N/A | Number (float) | ❌ | Bonus to [Movement Speed](/w/Movement_Speed "Movement Speed") while the weapon is held, as a decimal | `0.1` |
| `Name` | N/A | `name` | `LocalizeTag` | String | ✔️ | Weapon's name | `"Galatine Prime"` |
| `Polarities` | N/A | N/A | `ArtifactSlots` | Table (array of strings) | ✔️ | Full names of the weapon's non-Universal [polarities](/w/Polarity "Polarity") | `{ "Naramon", "Madurai" }` |
| `SellPrice` | N/A | N/A | `SellingPrice` | Number (integer) | ❌ | For sellable weapons, the sell price in [Credits](/w/Credits "Credits") when removed from the player's inventory | `25000` |
| `SlideAttack` | Slide Attack | `slideAttack` | N/A | Number (float) | ✔️ | Melee's base slide attack damage. For Kuva/Tenet weapons include minimum +25% Progenitor bonus in damage value. | `100` |
| `SlideElement` | N/A | N/A | N/A | String | ❌ | Melee's base slide attack damage type | `"Toxin"` |
| `Slot` | N/A | `slot` | `InventorySlot` | String | ✔️ | The weapon slot that the weapon can be equipped on; in the case of [Exalted Weapons](/w/Exalted_Weapon "Exalted Weapon"), it is just their modding class | `"Melee"` |
| `StancePolarity` | N/A | N/A | `ArtifactSlots` | String | ✔️ | Polarity on [Stance](/w/Stance "Stance") slot | `"Madurai"` |
| `SweepRadius` | N/A | N/A | `SweepRadius` | Number (float) | ✔️ | Melee's sweep attack's (i.e. normal and heavy attacks) base hitbox radius in meters | `0.25` |
| `Tradable` | N/A | N/A | `TradeCapability` | Number (integer, enum) | ❌ | Whether or not a weapon is [tradable](/w/Trading "Trading") to other players.  * 0 or nil = not tradable * 1 = weapon itself is tradable only if it is unranked with no Forma and Orokin Catalyst installed * 2 = tradable parts and blueprint(s) but weapon itself is not tradable * 3 = indirectly tradable through trading Kuva Liches/Sisters of Parvos ([Adversary System](/w/Adversary_System "Adversary System") in general) * 4 = only fully built components are tradable, not blueprints | `2` |
| `Traits` | N/A | N/A | N/A | Table (array of strings) | ❌ | Gun's categorical traits | `{ "Grineer", "Wraith" }` |
| `UniqueTrait` | N/A | N/A | N/A | Table (map of strings) | ❌ | The weapon's Unique Trait as shown on its Upgrade screen in the [Arsenal](/w/Arsenal "Arsenal"), word for word: its `Description`, its `Name` if it has one, and optionally an `Image`; shown in the infobox | `{ Name = "Suda Specter", Description = "Fatal strikes with this weapon perform a Codex Scan." }` |
| `Users` | N/A | N/A | N/A | Table (array of strings) | ❌ | Name of NPCs that use this weapon | `{ "Stalker", "Shadow Stalker" }` |
| `WindUp` | Wind Up | `windUp` | N/A | Number (float) | ✔️ | Heavy attack wind-up time in seconds | `0.5` |

## For Module Use

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-6 "Edit Section using Source Editor:
For Module Use")]

| Key/Column Name | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- |
| `_IgnoreEntry` | Boolean | ❌ | For module use, indicates that this weapon table entry is special and should ignored when parsing table entries | `true` |
| `_IgnoreInCSV` | Boolean | ❌ | For module use, indicates that this weapon table entry should be ignored when outputting CSV (via [Module:Weapons/csv](/w/Module:Weapons/csv "Module:Weapons/csv")) | `true` |
| `_IgnoreInMasteryCount` | Boolean | ❌ | For module use, indicates that this weapon table entry should be ignored when tallying up mastery totals | `true` |
| `_TooltipAttackDisplay` | Number | ❌ | For module use, tells what table entry in `Attack` table to use when processing weapon tooltips and comparing weapon variants in Comparison sections; `1` will be used if no value is assigned | `4` |

## Preprocessed Data

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-7 "Edit Section using Source Editor:
Preprocessed Data")]

If you want data on the relative stat rankings (percentile-based) of each weapon for each weapon stat, see [Module:Weapons/ppdata](/w/Module:Weapons/ppdata "Module:Weapons/ppdata").

## Export Data

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-8 "Edit Section using Source Editor:
Export Data")]

[![](/images/thumb/CephalonSimaris.jpg/60px-CephalonSimaris.jpg?4a8c5)](/w/Cephalon_Simaris "Cephalon Simaris")

*"Hunter, I have temporarily disabled that ability."*

This article contains JavaScript scripts that users can run locally in their browser's console or machine. As a warning, which goes for any scripts you copy/run from the Internet, *MAKE SURE YOU UNDERSTAND THE CODE BEFORE RUNNING IT LOCALLY FOR YOUR OWN SECURITY!* Contact an [admin](/w/WARFRAME_Wiki:Administrators "WARFRAME Wiki:Administrators") if you have any concerns or questions about a script.

Since this database is horizontally partitioned, if you want all the weapon table entries at once, go to [Special:ExpandTemplates](/w/Special:ExpandTemplates "Special:ExpandTemplates") and run `{{#invoke:LuaSerializer|serialize|Weapons/data}}`. This will run the script on this page and return plaintext that contains a executable prettified Lua table with all the weapon table entries.

Alternatively, you can use [MediaWiki's Action API](https://www.mediawiki.org/wiki/API:Main_page "mw:API:Main page") to get the executed contents of this module:

* [Special:ApiSandbox](/w/Special:ApiSandbox "Special:ApiSandbox"):
  + `https://wiki.warframe.com/w/Special:ApiSandbox#action=scribunto-console&format=json&title=Module%3AWeapons&content=return%20require('Module%3ALuaSerializer')._serialize('Weapons%2Fdata')&question=%3Dp&clear=1`
  + `https://wiki.warframe.com/w/Special:ApiSandbox#action=scribunto-console&format=json&title=Module%3AWeapons&content=return%20require('Module%3AWeapons%2Fdata')&question=%3Dp&clear=1`
* Raw endpoints:
  + `https://wiki.warframe.com/api.php?action=scribunto-console&format=json&title=Module%3AWeapons&content=return%20require(%27Module%3ALuaSerializer%27)._serialize(%27Weapons%2Fdata%27)&question=%3Dp&clear=1`
  + `https://wiki.warframe.com/api.php?action=scribunto-console&format=json&title=Module%3AWeapons&content=return%20require(%27Module%3AWeapons%2Fdata%27)&question=%3Dp&clear=1`
* JavaScript:
  + ```lua
    var url = new URL('https://wiki.warframe.com/api.php?');
    var searchParams = new URLSearchParams({
    	action: 'scribunto-console',
    	format: 'json',
    	title: 'Module:Weapons',
    	// Alternatively, run "return require('Module:LuaSerializer')._serialize('Weapons/data')"
    	// If you want to convert Lua tables to native JSON, run "return require('Module:JSON').stringify(require('Module:Weapons/data'))"
    	content: "return require('Module:Weapons/data')",
    	question: '=p',
    	clear: 1
    });
    fetch(url + searchParams)
    	.then(data => data.json())
    	.then(json => console.log(json.return));
    ```
* See <https://wiki.warframe.com/api.php> for auto-generated documentation on this wiki's version of the API

## Weapon Edge Cases

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-9 "Edit Section using Source Editor:
Weapon Edge Cases")]

Some weapons have complicated mechanics or behaviors that are not currently compatible with the wiki's weapon entry schema:

* [![](/images/thumb/TenetDiplos.png/32px-TenetDiplos.png?b553c)](/w/Tenet_Diplos "Tenet Diplos") [Tenet Diplos](/w/Tenet_Diplos "Tenet Diplos")'s lock-on mechanic while aiming has a ~0.5 second delay after the burst ends before being able to lock-on again. This delay is affected by Fire Rate bonuses. This delay is not the same as `BurstDelay` or `BurstReloadDelay`. Can be thought as the "delay between bursts that is not the reciprocal of Fire Rate".

## Where To Source Weapon Data

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-10 "Edit Section using Source Editor:
Where To Source Weapon Data")]

Some notes on where editors can source weapon data:

* In-game:
  + [Chat](/w/Chat "Chat") link
  + [Market](/w/Market "Market") preview
  + Viewing or equipping in [Arsenal](/w/Arsenal "Arsenal")
  + For Railjack weapons, go to [Clan Dojo](/w/Clan_Dojo "Clan Dojo")'s or [Relay](/w/Relay "Relay")'s [Dry Dock](/w/Dry_Dock "Dry Dock")
* Outside of the game (without the need to launch the game):
  + [Public Export](/w/Public_Export "Public Export")'s `ExportWeapons` manifest
  + <https://overframe.gg/>, go create a "New Build" and F12 to HTML source to find some internal JSON data on weapon. See the below section for more details.

### Where To Find Weapon Metadata

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-11 "Edit Section using Source Editor:
Where To Find Weapon Metadata")]

The in-game UI does not thoroughly present all the data and interactions that is provided from a weapon. Here are some methods and sources to get more insight on the internal mechanics on weapons:

* <https://overframe.gg/> has access to more metadata than what Digital Extremes provide to the public. This JSON data is cached locally on the client in these tags: `<script id="__NEXT_DATA__" type="application/json"></script>`
  + For example, for more metadata on [![](/images/thumb/KuvaBramma.png/32px-KuvaBramma.png?e3603)](/w/Kuva_Bramma "Kuva Bramma") [Kuva Bramma](/w/Kuva_Bramma "Kuva Bramma"), go create a new build <https://overframe.gg/build/new/4245/kuva-bramma/> and inspect the HTML element on the page using your browser's development tools. The relevant metadata should be under the `<script id="__NEXT_DATA__" type="application/json"></script>` tags. If not, hard refresh the browser's cache so the underlying data is updated to reflect on the actual item.

    ```lua
    	"data": {
    		"AmmoCapacity": 5,
    		"AmmoClipSize": 1,
    		"ArtifactSlots": ["AP_UNIVERSAL", "AP_UNIVERSAL", "AP_UNIVERSAL", "AP_ATTACK", "AP_UNIVERSAL", "AP_UNIVERSAL", "AP_UNIVERSAL", "AP_UNIVERSAL", "AP_TACTIC", "AP_UNIVERSAL"],
    		"Behaviors": [{
    				"fire:LotusWeaponProjectileFireBehavior": {
    					"AIMED_ACCURACY": {
    						"Spread": {
    							"SHOOTING": {
    								"range": [0, 12],
    								"type": "ST_EXPONENTIAL"
    							}
    						}
    					},
    					"IgnoreFireIterations": 0,
    					"IsMeleeBehavior": 0,
    					"IsSilenced": 0,
    					"RoundUpAmmoConsumption": 0,
    					"ScaleAmmoRequirement": 0,
    					"UseAmmo": 1,
    					"ammoRequirement": 1,
    					"ammoType": "/Lotus/Weapons/Ammo/RifleAmmoEx",
    					"chargedProjectileType": {
    						"AttackData": {
    							"Amount": 187,
    							"HitType": "DHT_PROJECTILE",
    							"ProcChance": 0.21,
    							"Type": "DT_IMPACT"
    						},
    						"BounceOnAvatars": 0,
    						"CanStick": 1,
    						"ClusterProjectiles": {
    							"AttackData": {
    								"Amount": 49,
    								"HitType": "DHT_PROJECTILE",
    								"ProcChance": 0.21,
    								"Type": "DT_IMPACT"
    							},
    							"BounceOnAvatars": 0,
    							"CanStick": 1,
    							"CriticalChance": 0.35,
    							"CriticalMultiplier": 2.1,
    							"DamageRadius": 3.5,
    							"DealDamageThroughImpactBehavior": 1,
    							"EmbedAttack": {
    								"Amount": 0,
    								"Type": "DT_POISON"
    							},
    							"EmbedDeathAttack": {
    								"Amount": 35,
    								"Type": "DT_EXPLOSION"
    							},
    							"EmbedTime": [0.5, 0.5],
    							"ExplosionFallOff": 0.5,
    							"ExplosionIgnoreSource": 1,
    							"ExplosiveAttack": {
    								"Amount": 57,
    								"HitType": "DHT_RADIAL",
    								"ProcChance": 0.21
    							},
    							"MaxLife": 2
    						},
    						"CriticalChance": 0.35,
    						"CriticalMultiplier": 2.1,
    						"DamageRadius": 8.3,
    						"DealDamageThroughImpactBehavior": 1,
    						"EmbedAttack": {
    							"Amount": 0,
    							"Type": "DT_POISON"
    						},
    						"EmbedDeathAttack": {
    							"Amount": 175,
    							"HitType": "DHT_RADIAL"
    						},
    						"ExplosionFallOff": 0.9,
    						"ExplosiveAttack": {
    							"Amount": 839,
    							"HitType": "DHT_RADIAL",
    							"ProcChance": 0.21
    						},
    						"MaxLife": 5,
    						"NumClusterProjectiles": 3
    					},
    					"fireIterations": 1,
    					"projectileType": {
    						"AttackData": {
    							"Amount": 187,
    							"HitType": "DHT_PROJECTILE",
    							"ProcChance": 0.21,
    							"Type": "DT_IMPACT"
    						},
    						"BounceOnAvatars": 0,
    						"CanStick": 1,
    						"ClusterProjectiles": {
    							"AttackData": {
    								"Amount": 49,
    								"HitType": "DHT_PROJECTILE",
    								"ProcChance": 0.21,
    								"Type": "DT_IMPACT"
    							},
    							"BounceOnAvatars": 0,
    							"CanStick": 1,
    							"CriticalChance": 0.35,
    							"CriticalMultiplier": 2.1,
    							"DamageRadius": 3.5,
    							"DealDamageThroughImpactBehavior": 1,
    							"EmbedAttack": {
    								"Amount": 0,
    								"Type": "DT_POISON"
    							},
    							"EmbedDeathAttack": {
    								"Amount": 35,
    								"Type": "DT_EXPLOSION"
    							},
    							"EmbedTime": [0.5, 0.5],
    							"ExplosionFallOff": 0.5,
    							"ExplosionIgnoreSource": 1,
    							"ExplosiveAttack": {
    								"Amount": 57,
    								"HitType": "DHT_RADIAL",
    								"ProcChance": 0.21
    							},
    							"MaxLife": 2
    						},
    						"CriticalChance": 0.35,
    						"CriticalMultiplier": 2.1,
    						"DamageRadius": 8.3,
    						"DealDamageThroughImpactBehavior": 1,
    						"EmbedAttack": {
    							"Amount": 0,
    							"Type": "DT_POISON"
    						},
    						"EmbedDeathAttack": {
    							"Amount": 175,
    							"HitType": "DHT_RADIAL"
    						},
    						"ExplosionFallOff": 0.9,
    						"ExplosiveAttack": {
    							"Amount": 839,
    							"HitType": "DHT_RADIAL",
    							"ProcChance": 0.21
    						},
    						"MaxLife": 5,
    						"NumClusterProjectiles": 3
    					}
    				},
    				"fire:Type": "/Lotus/Types/Game/LotusWeaponProjectileFireBehavior",
    				"impact:LotusWeaponImpactBehavior": {
    					"AttackData": {
    						"Amount": 10,
    						"DT_IMPACT": 0.33333,
    						"DT_PUNCTURE": 0.33333,
    						"DT_SLASH": 0.33333,
    						"HitType": "DHT_NONE",
    						"ProcChance": 0.1,
    						"Type": "DT_PHYSICAL",
    						"UseNewFormat": 0
    					},
    					"PlayerDamageMultiplier": 1,
    					"PvpDamageMultiplier": 1,
    					"criticalHitChance": 0.2,
    					"criticalHitDamageMultiplier": 1.5,
    					"radius": 0
    				},
    				"impact:Type": "/Lotus/Types/Weapon/LotusWeaponImpactBehavior",
    				"state:ChargedRemoteMineStateBehavior": {
    					"AutoFireWhenChargeCompleted": 0,
    					"ChargeModifier": "WEAPON_FIRE_RATE",
    					"ChargeTime": 0.4,
    					"ClipSizeAffectsChargeTime": 0,
    					"DamageMultiplier": 1,
    					"IsAlternateFire": 0,
    					"LocTag": "/Lotus/Language/Menu/Loadout_TriggerCharge",
    					"MinChargeRatio": 1,
    					"MinDamageMultiplier": 1,
    					"fireRate": 40,
    					"reloadTime": 0.6
    				},
    				"state:Type": "/Lotus/Types/Weapon/ChargedRemoteMineStateBehavior"
    			}
    		],
    		"CompatibilityTags": ["PROJECTILE", "AOE", "SNIPER_AMMO", "SINGLESHOT", "GRNBOW"],
    		"EquipTime": 1.8,
    		"GripType": "BOW",
    		"HasClip": 0,
    		"Icon": "/Lotus/Interface/Icons/StoreIcons/Weapons/PrimaryWeapons/Weapons/KuvaGrnBow.png",
    		"InventorySlot": "SLOT_2",
    		"IsKuva": 1,
    		"LevelCap": 40,
    		"LocalizeDescTag": "/Lotus/Language/Weapons/KuvaGrnBowDesc",
    		"LocalizeTag": "/Lotus/Language/Weapons/KuvaGrnBowName",
    		"MarketMode": "MM_HIDDEN",
    		"OmegaAttenuation": 0.6,
    		"PVPAmmoClipSize": 1,
    		"PremiumPrice": 225,
    		"ProductCategory": "LongGuns",
    		"RequiredLevel": 15,
    		"SellingPrice": 7500,
    		"ZoomLevels": [{}
    		]
    	},
    	"id": 4245,
    	"parent": "/Lotus/Weapons/Tenno/Bows/LotusLongBow",
    	"parents": ["/Lotus/Weapons/Tenno/Bows/LotusLongBow", "/Lotus/Weapons/Tenno/Bows/LotusBow", "/Lotus/Weapons/Tenno/Rifle/LotusRifle", "/Lotus/Weapons/Tenno/LotusLongGun", "/Lotus/Weapons/Tenno/LotusBulletWeapon"],
    	"path": "/Lotus/Weapons/Grineer/Bows/GrnBow/GrnBowWeapon",
    	"storeData": {
    		"DisplayRecipe": "",
    		"PremiumPrice": 225,
    		"ProductCategory": "LongGuns",
    		"SearchTags": ["/Lotus/Language/Game/DT_EXPLOSION_NoIcon", "/Lotus/Language/Game/DT_IMPACT_NoIcon", "/Lotus/Language/Items/BowCategoryName", "/Lotus/Language/Items/RifleCategoryName", "/Lotus/Language/Items/SniperCategoryName"],
    		"SellingPrice": 7500,
    		"ShowInMarket": 0
    	},
    	"storeItemType": "/Lotus/StoreItems/Weapons/Grineer/Bows/GrnBow/GrnBowWeapon",
    	"tag": "Weapon",
    	"texture": "/Lotus/Interface/Icons/Store/KuvaGrnBow.png",
    	"texture_new": "/Lotus/Interface/Icons/StoreIcons/Weapons/PrimaryWeapons/Weapons/KuvaGrnBow.png"
    }
    ```

## Data Validation

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-12 "Edit Section using Source Editor:
Data Validation")]

### Validate data types of key-value pairs

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-13 "Edit Section using Source Editor:
Validate data types of key-value pairs")]

**p.validateDataTypes(frame): There are a total of 0 key-value errors**

### Checking missing keys

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-14 "Edit Section using Source Editor:
Checking missing keys")]

**p.checkForMissingData(frame): There are a total of 1 key-value errors**

1. "[Arcata](/w/Arcata "Arcata")" `Attacks[1].StatusChance` is nil

### Validate `Attack` tables

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-15 "Edit Section using Source Editor:
Validate Attack tables")]

**p.validateAttacks(frame): There are a total of 1 key-value errors**

1. "[Arcata](/w/Arcata "Arcata")" `Attack1`: Missing status chance or status chance must be between 0 and 1 inclusive

### Validate required weapon table keys

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-16 "Edit Section using Source Editor:
Validate required weapon table keys")]

**p.validateRequiredKeys(frame): There are a total of 4 key-value errors**

1. "[Dabormu](/w/Dabormu "Dabormu")" Missing Stance Polarity
2. "[Sagek Prime](/w/Sagek_Prime "Sagek Prime")" Missing GripType
3. "[Vinquibus (Melee)](/w/Vinquibus_(Melee) "Vinquibus (Melee)")" Block angle must be a value between 0 exclusive and 100 inclusive
4. "[Vondar](/w/Vondar "Vondar")" Missing GripType

## Weapon Data

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-17 "Edit Section using Source Editor:
Weapon Data")]

## References

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-18 "Edit Section using Source Editor:
References")]

1. [↑](#cite_ref-1) As of [Hotfix 32.0.12](/w/Update_32#Hotfix_32.0.12 "Update 32") (2022-10-12), this may not be accurate (last checked 2022-11-01 and first noticed a weapon data schema change ~2 months ago). This key is absent on most weapons and if it is present, then equivalent data is under `UpgradeType` key like for [![](/images/thumb/TatsuPrime.png/32px-TatsuPrime.png?7a830)](/w/Tatsu_Prime "Tatsu Prime") [Tatsu Prime](/w/Tatsu_Prime "Tatsu Prime") (see script tag with id "\_\_NEXT\_DATA\_\_" under HTML source on <https://overframe.gg/build/new/5979/tatsu-prime/>). Treat this information as speculation however.

*This section is [transcluded](https://en.wikipedia.org/wiki/Help:Transclusion "wikipedia:Help:Transclusion") from [Module:Weapons/data/doc](/w/Module:Weapons/data/doc "Module:Weapons/data/doc"). To change it, please [edit the transcluded page](https://wiki.warframe.com/w/Module:Weapons/data/doc?action=edit).*

---

```lua
return {
	------------------------------------Robotic-------------------------------------
	Artax = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.02,
				CritMultiplier = 1.5,
				Damage = {
					Cold = 5,
				},
				FireRate = 16.67,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				Range = 24,
				ShotType = "Hit-Scan",
				StatusChance = 0.35,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "ASSAULT_AMMO", "BEAM", "SENTINEL_WEAPON" },
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Upgrades/Mods/Sentinel/GremlinColdMod" },
		Disposition = 1.2,
		UniqueTrait = { Description = "Innate +20% Cold Damage, independent from any other Elemental Damage types.", Name = "Chill Reactor" },
		_RetiredDisposition = 1,
		Family = "Artax",
		Image = "Artax.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/Gremlin",
		Introduced = "19.10",
		Link = "Artax",
		Magazine = 100,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Artax",
		Reload = 1.5,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Tenno",
		},
		Trigger = "Held",
		_TooltipAttackDisplay = 1,
	},
	['Burst Laser'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				BurstCount = 3,
				BurstDelay = 0.4,
				CritChance = 0.15,
				CritMultiplier = 2,
				Damage = {
					Impact = 2,
					Puncture = 17,
					Slash = 1,
				},
				FireRate = 1.5,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.1,
			},
		},
		Class = "Pistol",
		CompatibilityTags = { "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		Family = "Burst Laser",
		Image = "BurstLaser.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/BurstLaserPistol",
		Introduced = "7.0",
		Link = "Burst Laser",
		Magazine = 15,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Burst Laser",
		Reload = 0.01,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Tenno",
		},
		Trigger = "Burst",
		_TooltipAttackDisplay = 1,
	},
	['Burst Laser Prime'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				BurstCount = 5,
				BurstDelay = 0.2,
				CritChance = 0.2,
				CritMultiplier = 2.3,
				Damage = {
					Impact = 2.5,
					Puncture = 21.25,
					Slash = 1.25,
				},
				FireRate = 1.5,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.15,
			},
		},
		Class = "Pistol",
		CompatibilityTags = { "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		Family = "Burst Laser",
		Image = "BurstLaserPrime.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/PrimeBurstLaserPistol",
		Introduced = "32.3.6",
		Link = "Burst Laser Prime",
		Magazine = 15,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Burst Laser Prime",
		Reload = 0.01,
		SellPrice = 1250,
		Slot = "Robotic",
		Tradable = 5,
		Traits = {
			"Tenno",
		},
		Trigger = "Burst",
		_TooltipAttackDisplay = 1,
	},
	Cryotra = {
		Accuracy = 2.5,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Direct Hit",
				CritChance = 0.1,
				CritMultiplier = 1.75,
				Damage = {
					Impact = 10,
				},
				FireRate = 0.667,
				ForcedProcs = { "Cold" },
				IsSilent = false,
				MaxSpread = 40,
				MinSpread = 40,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 20,
				ShotType = "Projectile",
				StatusChance = 0.1,
			},
			{
				AttackIndex = 2,
				AttackName = "Cold Field",
				AttackParentIndex = 1,
				CritChance = 0.1,
				CritMultiplier = 1.75,
				Damage = {
					Cold = 20,
				},
				EffectDuration = 5,
				Falloff = { EndRange = 1.5, Reduction = 0.7, StartRange = 0 },
				FireRate = 1,
				IsSilent = false,
				Range = 1.5,
				ShotType = "DoT",
				StatusChance = 0.3,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "PROJECTILE", "AOE", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Cryotra",
		Image = "Cryotra.png",
		InternalName = "/Lotus/Types/Friendly/Pets/MoaPets/MoaPetComponents/CryoxionWeapon",
		Introduced = "24.0",
		Link = "Cryotra",
		Magazine = 3,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Cryotra",
		Polarities = { "Madurai" },
		Reload = 5,
		SellPrice = 7500,
		Slot = "Robotic",
		Traits = {
			"Corpus",
		},
		Trigger = "Semi-Auto",
		_TooltipAttackDisplay = 1,
	},
	Deconstructor = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "First Attack",
				CritChance = 0,
				CritMultiplier = 1,
				Damage = {
					Impact = 130,
				},
				FireRate = 1.33,
				IsSilent = true,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Second Attack",
				CritChance = 0,
				CritMultiplier = 1,
				Damage = {
					Puncture = 130,
				},
				FireRate = 1.33,
				IsSilent = true,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
			{
				AmmoCost = 1,
				AttackIndex = 3,
				AttackName = "Third Attack",
				CritChance = 0,
				CritMultiplier = 1,
				Damage = {
					Slash = 130,
				},
				FireRate = 1.33,
				IsSilent = true,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
		},
		Class = "Glaive",
		CompatibilityTags = { "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.25,
		Family = "Deconstructor",
		Image = "Deconstructor.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/SentGlaiveWeapon",
		Introduced = "12.5",
		Link = "Deconstructor",
		Magazine = 6,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Deconstructor",
		Reload = 3,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Tenno",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	['Deconstructor Prime'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "First Attack",
				CritChance = 0,
				CritMultiplier = 1,
				Damage = {
					Impact = 160,
				},
				FireRate = 1.33,
				IsSilent = true,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Second Attack",
				CritChance = 0,
				CritMultiplier = 1,
				Damage = {
					Puncture = 160,
				},
				FireRate = 1.33,
				IsSilent = true,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
			{
				AmmoCost = 1,
				AttackIndex = 3,
				AttackName = "Third Attack",
				CritChance = 0,
				CritMultiplier = 1,
				Damage = {
					Slash = 160,
				},
				FireRate = 1.33,
				IsSilent = true,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
		},
		Class = "Glaive",
		CompatibilityTags = { "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.25,
		Family = "Deconstructor",
		Image = "DeconstructorPrime.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/DeconstructorPrime/PrimeHeliosGlaiveWeapon",
		Introduced = "19.11.5",
		Link = "Deconstructor Prime",
		Magazine = 6,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Deconstructor Prime",
		Reload = 3,
		SellPrice = 1250,
		Slot = "Robotic",
		Tradable = 5,
		Traits = {
			"Prime",
			"Vaulted",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	['Deth Machine Rifle'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.05,
				CritMultiplier = 2,
				Damage = {
					Impact = 1.5,
					Puncture = 0.75,
					Slash = 12.75,
				},
				FireRate = 8.33,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.01,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "ASSAULT_AMMO", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.455,
		Family = "Deth Machine Rifle",
		Image = "DethMachineRifle.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/DethMachineRifle",
		Introduced = "8.0",
		Link = "Deth Machine Rifle",
		Magazine = 100,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Deth Machine Rifle",
		Reload = 2,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Tenno",
		},
		Trigger = "Auto-Spool",
		_TooltipAttackDisplay = 1,
	},
	['Deth Machine Rifle Prime'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 2,
				Damage = {
					Impact = 2,
					Puncture = 1,
					Slash = 17,
				},
				FireRate = 10,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.04,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "ASSAULT_AMMO", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.455,
		Family = "Deth Machine Rifle",
		Image = "DethMachineRiflePrime.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/PrimeDethMachineRifle",
		Introduced = "25.8",
		Link = "Deth Machine Rifle Prime",
		Magazine = 100,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Deth Machine Rifle Prime",
		Reload = 2,
		SellPrice = 1250,
		Slot = "Robotic",
		Tradable = 5,
		Traits = {
			"Prime",
		},
		Trigger = "Auto-Spool",
		_TooltipAttackDisplay = 1,
	},
	Helstrum = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				BurstCount = 4,
				BurstDelay = 0.1,
				CritChance = 0.05,
				CritMultiplier = 1.5,
				Damage = {
					Impact = 4.95,
					Puncture = 4.05,
				},
				FireRate = 0.25,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 10,
				ShotType = "Projectile",
				StatusChance = 0.3,
				Trigger = "Burst",
			},
			{
				AttackIndex = 2,
				AttackName = "Explosion",
				AttackParentIndex = 1,
				CritChance = 0.05,
				CritMultiplier = 1.5,
				Damage = {
					Heat = 24,
					Impact = 6,
				},
				FireRate = 0.25,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 3,
				ShotType = "AoE",
				StatusChance = 0.3,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "PROJECTILE", "SNIPER_AMMO", "AOE", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Helstrum",
		Image = "Helstrum.png",
		InternalName = "/Lotus/Types/Friendly/Pets/MoaPets/MoaPetComponents/SwarmerWeapon",
		Introduced = "28",
		Link = "Helstrum",
		Magazine = 80,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Helstrum",
		Polarities = { "Madurai" },
		Reload = 2,
		SellPrice = 7500,
		Slot = "Robotic",
		Traits = {
			"Corpus",
		},
		Trigger = "Burst",
		_TooltipAttackDisplay = 1,
	},
	['Laser Rifle'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.17,
				CritMultiplier = 1.75,
				Damage = {
					Impact = 4.5,
					Puncture = 36,
					Slash = 4.5,
				},
				FireRate = 5,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.075,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "ASSAULT_AMMO", "PROJECTILE", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.21,
		Family = "Laser Rifle",
		Image = "LaserRifle.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/LaserRifle",
		Introduced = "7.0",
		Link = "Laser Rifle",
		Magazine = 20,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Laser Rifle",
		Reload = 1,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Tenno",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	Multron = {
		Accuracy = 18.18,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Projectile Impact",
				BurstCount = 3,
				BurstDelay = 0.4,
				CritChance = 0.15,
				CritMultiplier = 2,
				Damage = {
					Puncture = 10,
				},
				FireRate = 2.5,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.22,
			},
			{
				AttackIndex = 2,
				AttackName = "Radial Attack",
				AttackParentIndex = 1,
				CritChance = 0.15,
				CritMultiplier = 2,
				Damage = { Blast = 100 },
				ExplosionDelay = 1.5,
				Falloff = { EndRange = 3.5, Reduction = 0.5, StartRange = 0 },
				FireRate = 2.5,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 3.5,
				ShotType = "AoE",
				StatusChance = 0.22, 
			} 
		},
		Class = "Rifle",
		CompatibilityTags = { "PROJECTILE", "ASSAULT_AMMO", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Multron",
		Image = "Multron.png",
		InternalName = "/Lotus/Types/Friendly/Pets/MoaPets/MoaPetComponents/HextraWeapon",
		Introduced = "24.0",
		Link = "Multron",
		Magazine = 3,
		Mastery = 3,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Multron",
		Polarities = {
			"Madurai",
		},
		Reload = 3,
		SellPrice = 7500,
		Slot = "Robotic",
		Traits = {
			"Corpus",
		},
		Trigger = "Burst",
		_TooltipAttackDisplay = 2,
	},
	['Prime Laser Rifle'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.2,
				CritMultiplier = 2,
				Damage = {
					Impact = 5.5,
					Puncture = 38.5,
					Slash = 11,
				},
				FireRate = 5,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.1,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "ASSAULT_AMMO", "PROJECTILE", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.21,
		Family = "Laser Rifle",
		Image = "PrimeLaserRifle.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/PrimeLaserRifle",
		Introduced = "13.7",
		Link = "Prime Laser Rifle",
		Magazine = 20,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Prime Laser Rifle",
		Reload = 1,
		SellPrice = 1250,
		Slot = "Robotic",
		Tradable = 5,
		Traits = {
			"Prime",
			"Vaulted",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	['Prisma Burst Laser'] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				BurstCount = 4,
				BurstDelay = 0.3,
				CritChance = 0.18,
				CritMultiplier = 2.15,
				Damage = {
					Impact = 2.2,
					Puncture = 18.7,
					Slash = 1.1,
				},
				FireRate = 1.5,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 40,
				ShotType = "Projectile",
				StatusChance = 0.1,
			},
		},
		Class = "Pistol",
		CodexSecret = true,
		CompatibilityTags = { "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.45,
		Family = "Burst Laser",
		Image = "PrismaBurstLaser.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/PrismaBurstLaserPistol",
		Introduced = "17.2.2",
		Link = "Prisma Burst Laser",
		Magazine = 15,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Prisma Burst Laser",
		Reload = 0.01,
		SellPrice = 1250,
		Slot = "Robotic",
		Tradable = 5,
		Traits = {
			"Tenno",
			"Prisma",
		},
		Trigger = "Burst",
		_TooltipAttackDisplay = 1,
	},
	Stinger = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.025,
				CritMultiplier = 1.5,
				Damage = {
					Toxin = 15,
				},
				FireRate = 3.33,
				ForcedProcs = { "Toxin" },
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 65,
				ShotType = "Projectile",
				StatusChance = 0.2,
			},
			{
				AttackIndex = 2,
				AttackName = "Toxin Embed",
				AttackParentIndex = 1,
				CritChance = 0.025,
				CritMultiplier = 1.5,
				Damage = {
					Toxin = 15,
				},
				EffectDuration = 3,
				FireRate = 1,
				IsSilent = false,
				ShotType = "DoT",
				StatusChance = 0.2,
				TickCount = 3
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "ASSAULT_AMMO", "PROJECTILE", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.315,
		Family = "Stinger",
		Image = "Stinger.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/SentBioWeapon",
		Introduced = "10.0",
		Link = "Stinger",
		Magazine = 4,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Stinger",
		Reload = 1.2,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Infested",
		},
		Trigger = "Semi-Auto",
		_TooltipAttackDisplay = 1,
	},
	Sweeper = {
		Accuracy = 3.33,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 1.75,
				Damage = {
					Impact = 29.75,
					Puncture = 1.75,
					Slash = 3.5,
				},
				Falloff = { StartRange = 200, EndRange = 300, Reduction = 0 },
				FireRate = 1,
				IsSilent = false,
				MaxSpread = 40,
				MinSpread = 20,
				Multishot = 6,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.045,
			},
		},
		Class = "Shotgun",
		CompatibilityTags = { "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Sweeper",
		Image = "Sweeper.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/SentShotgun",
		Introduced = "10.0",
		Link = "Sweeper",
		Magazine = 10,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Sweeper",
		Polarities = {
			"Madurai",
			"Madurai",
		},
		Reload = 2.3,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Tenno",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	['Sweeper Prime'] = {
		Accuracy = 3.33,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 2.25,
				Damage = {
					Impact = 38.25,
					Puncture = 2.25,
					Slash = 4.5,
				},
				Falloff = { StartRange = 20, EndRange = 30, Reduction = 0 },
				FireRate = 1,
				IsSilent = false,
				MaxSpread = 40,
				MinSpread = 20,
				Multishot = 6,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.05,
			},
		},
		Class = "Shotgun",
		CompatibilityTags = { "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Sweeper",
		Image = "SweeperPrime.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/PrimeSentShotgun",
		Introduced = "16.11",
		Link = "Sweeper Prime",
		Magazine = 20,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Sweeper Prime",
		Polarities = {
			"Madurai", "Madurai"
		},
		Reload = 2,
		SellPrice = 1250,
		Slot = "Robotic",
		Tradable = 5,
		Traits = {
			"Prime",
			"Vaulted",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	Tazicor = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				ChainDamage = 0.5,
				ChainRange = 5,
				ChainTargets = 3,
				CritChance = 0.05,
				CritMultiplier = 1.5,
				Damage = {
					Electricity = 5,
				},
				FireRate = 12,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				Range = 20,
				ShotType = "Hit-Scan",
				StatusChance = 0.25,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "BEAM", "ASSAULT_AMMO", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Tazicor",
		Image = "Tazicor.png",
		InternalName = "/Lotus/Types/Friendly/Pets/MoaPets/MoaPetComponents/TazronWeapon",
		Introduced = "24.0",
		Link = "Tazicor",
		Magazine = 40,
		Mastery = 3,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Tazicor",
		Reload = 2,
		SellPrice = 7500,
		Slot = "Robotic",
		Traits = {
			"Corpus",
		},
		Trigger = "Held",
		_TooltipAttackDisplay = 1,
	},
	Verglas = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.08,
				CritMultiplier = 2,
				Damage = {
					Cold = 26,
				},
				FireRate = 12,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 24,
				ShotType = "Hit-Scan",
				StatusChance = 0.34,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "BEAM", "ASSAULT_AMMO", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.3,
		Family = "Verglas",
		Image = "Verglas.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/SentinelFreezeRayRifle",
		Introduced = "29.10",
		Link = "Verglas",
		Magazine = 80,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Verglas",
		Reload = 2.2,
		SellPrice = 7500,
		Slot = "Robotic",
		Traits = {
			"Tenno",
		},
		Trigger = "Held",
		_TooltipAttackDisplay = 1,
	},
	["Verglas Prime"] = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.14,
				CritMultiplier = 2.2,
				Damage = {
					Cold = 32,
				},
				FireRate = 12,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 24,
				ShotType = "Hit-Scan",
				StatusChance = 0.36,
			},
		},
		Class = "Rifle",
		CompatibilityTags = { "BEAM", "ASSAULT_AMMO", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.3,
		Family = "Verglas",
		Image = "VerglasPrime.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/SentinelFreezeRayPrimeRifle",
		Introduced = "36.1",
		Link = "Verglas Prime",
		Magazine = 80,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Verglas Prime",
		Polarities = { "Naramon" },
		Reload = 1.6,
		SellPrice = 7500,
		Slot = "Robotic",
		Tradable = 5,
		Traits = {
			"Tenno",
			"Prime"
		},
		Trigger = "Held",
		_TooltipAttackDisplay = 1,
	},
	Vulcax = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Impact",
				CritChance = 0.2,
				CritMultiplier = 2.5,
				Damage = {
					Heat = 500,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 2,
				ShotType = "Hit-Scan",
				StatusChance = 0.1,
			},
			{
				AttackIndex = 2,
				AttackName = "Radial Attack",
				AttackParentIndex = 1,
				CritChance = 0.2,
				CritMultiplier = 2.5,
				Damage = {
					Blast = 100,
				},
				Falloff = { StartRange = 0, EndRange = 5, Reduction = 0.5 },
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				Range = 5,
				ShotType = "AoE",
				StatusChance = 0.2
			} 
		},
		Class = "Rifle",
		CompatibilityTags = { "ASSAULT_AMMO", "AOE", "SINGLESHOT", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Vulcax",
		Image = "Vulcax.png",
		InternalName = "/Lotus/Types/Friendly/Pets/MoaPets/MoaPetComponents/ThermocorMoaWeapon",
		Introduced = "24.0",
		Link = "Vulcax",
		Magazine = 1,
		Mastery = 14,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Vulcax",
		Reload = 3,
		SellPrice = 7500,
		Slot = "Robotic",
		Traits = {
			"Corpus",
		},
		Trigger = "Charge",
		_TooltipAttackDisplay = 1,
	},
	Vulklok = {
		Accuracy = 100,
		AmmoType = "None",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				BodyPunchThrough = true,
				CritChance = 0.35,
				CritMultiplier = 2.5,
				Damage = {
					Electricity = 175,
				},
				FireRate = 0.15,
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 1.5,
				ShotSpeed = 100,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
		},
		Class = "Sniper Rifle",
		CompatibilityTags = { "PROJECTILE", "SENTINEL_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.245,
		Family = "Vulklok",
		Image = "Vulklok.png",
		InternalName = "/Lotus/Types/Sentinels/SentinelWeapons/SentElecRailgun",
		Introduced = "17.3",
		Link = "Vulklok",
		Magazine = 10,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = math.huge,
		Name = "Vulklok",
		Reload = 2,
		SellPrice = 1250,
		Slot = "Robotic",
		Traits = {
			"Grineer",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	------------------------------------Hound---------------------------------------
	Akaten = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 3,
				Damage = {
					Puncture = 150,
					Slash = 150,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.15,
			},
		},
		BlockAngle = 90,
		Class = "Melee",
		CompatibilityTags = { "HOUND_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Akaten",
		Image = "Akaten.png",
		InternalName = "/Lotus/Types/Friendly/Pets/ZanukaPets/ZanukaPetMeleeWeaponPS",
		Introduced = "30.5",
		Link = "Akaten",
		Magazine = 6,
		Mastery = 0,
		MaxRank = 30,
		Name = "Akaten",
		SellPrice = 5000,
		Slot = "Hound",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
	},
	Batoten = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 3,
				Damage = {
					Impact = 150,
					Puncture = 150,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.15,
			},
		},
		BlockAngle = 90,
		Class = "Melee",
		CompatibilityTags = { "HOUND_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Batoten",
		Image = "Batoten.png",
		InternalName = "/Lotus/Types/Friendly/Pets/ZanukaPets/ZanukaPetMeleeWeaponIP",
		Introduced = "30.5",
		Link = "Batoten",
		Magazine = 6,
		Mastery = 0,
		MaxRank = 30,
		Name = "Batoten",
		SellPrice = 5000,
		Slot = "Hound",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
	},
	Lacerten = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 3,
				Damage = {
					Impact = 150,
					Slash = 150,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.15,
			},
		},
		BlockAngle = 90,
		Class = "Melee",
		CompatibilityTags = { "HOUND_WEAPON" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1,
		Family = "Lacerten",
		Image = "Lacerten.png",
		InternalName = "/Lotus/Types/Friendly/Pets/ZanukaPets/ZanukaPetMeleeWeaponIS",
		Introduced = "30.5",
		Link = "Lacerten",
		Magazine = 6,
		Mastery = 0,
		MaxRank = 30,
		Name = "Lacerten",
		SellPrice = 5000,
		Slot = "Hound",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
	},
	['Stena-Zix'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.3,
				CritMultiplier = 3,
				Damage = {
					Impact = 75,
					Puncture = 75,
					Slash = 225,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.25,
			},
		},
		BlockAngle = 90,
		Class = "Melee",
		CompatibilityTags = { "HOUND_WEAPON", "NO_HEAVY_ATTACK" },
		Conclave = false,
		Family = "Stena-Zix",
		Image = "Stena-Zix.png",
		InternalName = "/Lotus/Powersuits/Brysko/Hound/BryskoHoundWeapon",
		Introduced = "45",
		Link = "Laika",
		Mastery = 0,
		MaxRank = 30,
		Name = "Stena-Zix",
		Polarities = { "Naramon", "Omni" },
		SellPrice = 0,
		Slot = "Hound",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Laika" } 
	},
	------------------------------------Beasts---------------------------------------
	['Adarza Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.3,
				CritMultiplier = 2.5,
				Damage = {
					Puncture = 45,
					Slash = 45,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.05,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Adarza Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/AdarzaPetWeapon",
		Introduced = "37",
		Link = "Adarza Kavat",
		Mastery = 0,
		MaxRank = 30,
		Name = "Adarza Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Adarza Kavat" } 
	},
	['Chesa Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.15,
				CritMultiplier = 1.5,
				Damage = {
					Impact = 275,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.15,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Chesa Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/ChesaPetWeapon",
		Introduced = "37",
		Link = "Chesa Kubrow",
		Mastery = 0,
		MaxRank = 30,
		Name = "Chesa Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Chesa Kubrow" } 
	},
	['Crescent Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.225,
				CritMultiplier = 2,
				Damage = {
					Puncture = 50,
					Electricity = 50,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.175,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Crescent Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/CrescentVulpaphylaPetWeapon",
		Introduced = "37",
		Link = "Crescent Vulpaphyla",
		Mastery = 0,
		MaxRank = 30,
		Name = "Crescent Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Cresent Vulpaphyla" } 
	},
	['Helminth Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.075,
				CritMultiplier = 2.5,
				Damage = {
					Slash = 200,
					Toxin = 50,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.25,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON", "HELMINTH_WEAPON" },
		Conclave = false,
		Family = "Helminth Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/HelminthPetWeapon",
		Introduced = "37",
		Link = "Helminth Charger",
		Mastery = 0,
		MaxRank = 30,
		Name = "Helminth Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		UniqueTrait = { Description = "Innate +25% Toxic Damage, independent from any other elemental damage types.", Name = "Toxic Injection" },
		Users = { "Helminth Charger" } 
	},
	['Huras Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.2,
				CritMultiplier = 3.5,
				Damage = {
					Slash = 350,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.05,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Huras Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/HurasPetWeapon",
		Introduced = "37",
		Link = "Huras Kubrow",
		Mastery = 0,
		MaxRank = 30,
		Name = "Huras Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Huras Kubrow" } 
	},
	['Medjay Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 3,
				Damage = {
					Slash = 175,
					Viral = 175,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.2,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Medjay Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/MedjayPredasitePetWeapon",
		Introduced = "37",
		Link = "Medjay Predasite",
		Mastery = 0,
		MaxRank = 30,
		Name = "Medjay Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Medjay Predasite" } 
	},
	['Panzer Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.25,
				CritMultiplier = 2,
				Damage = {
					Slash = 45,
					Toxin = 45,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.125,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Panzer Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/PanzerVulpaphylaPetWeapon",
		Introduced = "37",
		Link = "Panzer Vulpaphyla",
		Mastery = 0,
		MaxRank = 30,
		Name = "Panzer Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Panzer Vulpaphyla" } 
	},
	['Pharaoh Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.075,
				CritMultiplier = 2.5,
				Damage = {
					Puncture = 162,
					Gas = 162,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.25,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Pharaoh Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/PharaohPredasitePetWeapon",
		Introduced = "37",
		Link = "Pharaoh Predasite",
		Mastery = 0,
		MaxRank = 30,
		Name = "Pharaoh Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Pharaoh Predasite" } 
	},
	['Raksa Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.075,
				CritMultiplier = 2.5,
				Damage = {
					Puncture = 250,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.2,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Raksa Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/RaksaPetWeapon",
		Introduced = "37",
		Link = "Raksa Kubrow",
		Mastery = 0,
		MaxRank = 30,
		Name = "Raksa Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Raksa Kubrow" } 
	},
	['Sahasa Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.1,
				CritMultiplier = 3,
				Damage = {
					Impact = 300,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.05,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Sahasa Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/SahasaPetWeapon",
		Introduced = "37",
		Link = "Sahasa Kubrow",
		Mastery = 0,
		MaxRank = 30,
		Name = "Sahasa Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Sahasa Kubrow" } 
	},
	['Sly Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.2,
				CritMultiplier = 2,
				Damage = {
					Impact = 40,
					Magnetic = 40,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.2,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Sly Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/SlyVulpaphylaPetWeapon",
		Introduced = "37",
		Link = "Sly Vulpaphyla",
		Mastery = 0,
		MaxRank = 30,
		Name = "Sly Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Sly Vulpaphyla" } 
	},
	['Smeeta Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.2,
				CritMultiplier = 2,
				Damage = {
					Slash = 80,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.075,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Smeeta Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/SmeetaPetWeapon",
		Introduced = "37",
		Link = "Smeeta Kavat",
		Mastery = 0,
		MaxRank = 30,
		Name = "Smeeta Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Smeeta Kavat" } 
	},
	['Sunika Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.075,
				CritMultiplier = 3.5,
				Damage = {
					Slash = 550,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.075,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Sunika Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/SunikaPetWeapon",
		Introduced = "37",
		Link = "Sunika Kubrow",
		Mastery = 0,
		MaxRank = 30,
		Name = "Sunika Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Sunika Kubrow" } 
	},
	['Vasca Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.15,
				CritMultiplier = 2,
				Damage = {
					Slash = 110,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.25,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Vasca Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/VascaPetWeapon",
		Introduced = "37",
		Link = "Vasca Kavat",
		Mastery = 0,
		MaxRank = 30,
		Name = "Vasca Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Vasca Kavat" } 
	},
	['Venari Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.2,
				CritMultiplier = 2,
				Damage = {
					Slash = 40,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.2,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Venari Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/VenariPetWeapon",
		Introduced = "37",
		Link = "Venari",
		Mastery = 0,
		MaxRank = 30,
		Name = "Venari Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Venari" } 
	},
	['Venari Prime Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.2,
				CritMultiplier = 2,
				Damage = {
					Slash = 55,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.2,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KAVAT_WEAPON" },
		Conclave = false,
		Family = "Venari Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/VenariPrimePetWeapon",
		Introduced = "37",
		Link = "Venari Prime",
		Mastery = 0,
		MaxRank = 30,
		Name = "Venari Prime Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Venari Prime" } 
	},
	['Vizier Claws'] = {
		_IgnoreInMasteryCount = true,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.05,
				CritMultiplier = 3,
				Damage = {
					Impact = 150,
					Corrosive = 150,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				StatusChance = 0.3,
			},
		},
		BlockAngle = 90,
		Class = "Claws (Beast)",
		CompatibilityTags = { "BEAST_WEAPON", "KUBROW_WEAPON" },
		Conclave = false,
		Family = "Vizier Claws",
		Image = "BeastClaws.png",
		InternalName = "/Lotus/Types/Friendly/Pets/BeastWeapons/VizierPredasitePetWeapon",
		Introduced = "37",
		Link = "Vizier Predasite",
		Mastery = 0,
		MaxRank = 30,
		Name = "Vizier Claws",
		SellPrice = 0,
		Slot = "Beast",
		Tradable = 5,
		_TooltipAttackDisplay = 1,
		Users = { "Vizier Predasite" } 
	},
}
```

