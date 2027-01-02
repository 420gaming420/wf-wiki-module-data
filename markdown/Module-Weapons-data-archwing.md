---
title: "Module:Weapons/data/archwing"
wiki_url: "https://wiki.warframe.com/w/Module/Weapons/data/archwing"
wiki_timestamp: "2027-01-01T19:27:31Z"
---

Database of [WARFRAME](/w/WARFRAME "WARFRAME")'s [Archwing](/w/Archwing "Archwing") [weapons](/w/Weapons "Weapons").

[![](/images/thumb/Photo-4.png/60px-Photo-4.png?13cbd)](/w/Lotus "Lotus")

*"It's taking longer than I calculated."*

**This page is actively being worked on** and may not be completely correct. Please assist in making this page accurate by [adding more info](https://wiki.warframe.com/w/Module:Weapons/data/archwing?action=edit). For guidance on performing research, see [WARFRAME Wiki:Research](/w/WARFRAME_Wiki:Research "WARFRAME Wiki:Research").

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

:   *Last updated: Fri, 01 Jan 2027 19:27:31 +0000 (UTC) by [User:Niconator666](/w/User:Niconator666?action=edit&redlink=1 "User:Niconator666 (page does not exist)") ([change log](https://wiki.warframe.com/w/Module:Weapons/data/archwing?diff=0))*

## Horizontal Partitions (and where to update data)

[[edit](/w/Module:Weapons/data/doc?action=edit&section=T-1 "Edit Section using Source Editor:
Horizontal Partitions (and where to update data)")]

* [Module:Weapons/data/primary](/w/Module:Weapons/data/primary "Module:Weapons/data/primary") - [Primary Weapons](/w/Primary_Weapon "Primary Weapon")
* [Module:Weapons/data/secondary](/w/Module:Weapons/data/secondary "Module:Weapons/data/secondary") - [Secondary Weapons](/w/Secondary_Weapon "Secondary Weapon")
* [Module:Weapons/data/melee](/w/Module:Weapons/data/melee "Module:Weapons/data/melee") - [Melee](/w/Melee "Melee") weapons
* Module:Weapons/data/archwing - [Archguns](/w/Archgun "Archgun") and [Archmelees](/w/Archmelee "Archmelee")
* [Module:Weapons/data/companion](/w/Module:Weapons/data/companion "Module:Weapons/data/companion") - [Companion](/w/Companion "Companion") weapons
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
	----------------------------------Arch-Gun--------------------------------------
	Arbucep = {
		AmmoPickup = 0,
		AmmoType = "Heavy",
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "1st Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Blast = 16 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 2,
				AttackName = "1st Attack Radial Attack",
				AttackParentIndex = 1,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Blast = 114 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 3,
				AttackName = "2nd Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Corrosive = 16 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 4,
				AttackName = "2nd Attack Radial Attack",
				AttackParentIndex = 3,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Corrosive = 114 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 5,
				AttackName = "3rd Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Gas = 16 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 6,
				AttackName = "3rd Attack Radial Attack",
				AttackParentIndex = 5,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Gas = 114 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 7,
				AttackName = "4th Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Magnetic = 16 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 8,
				AttackName = "4th Attack Radial Attack",
				AttackParentIndex = 7,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Magnetic = 114 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 9,
				AttackName = "5th Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Radiation = 16 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 10,
				AttackName = "5th Attack Radial Attack",
				AttackParentIndex = 9,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Radiation = 114 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 11,
				AttackName = "6th Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Viral = 16 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 12,
				AttackName = "6th Attack Radial Attack",
				AttackParentIndex = 11,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Viral = 114 },
				Falloff = {
					EndRange = 2003,
					Reduction = 1,
					StartRange = 1500,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Tenno/Archwing/Primary/NokkoArchGun/NokkoArchGunInnateMod" },
		Disposition = 1.2,
		UniqueTrait = { Description = "Fires 6 missiles, each inflicting one of the secondary elemental damage types. Striking Nokko's mushrooms increases their pulse rate. Multishot is converted to damage instead of more projectiles." },
		_RetiredDisposition = 0.7,
		Family = "Arbucep",
		GripType = "",
		Image = "Arbucep.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/NokkoArchGun/NokkoArchGun",
		Introduced = "40",
		Link = "Arbucep",
		Magazine = 36,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Arbucep",
		Polarities = { "Madurai", "Naramon" },
		Reload = 1.72,
		ReloadDelay = 1,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = { "Tenno" },
		Trigger = "Auto",
		_TooltipAttackDisplay = 2
	},
	["Arbucep (Atmosphere)"] = {
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "1st Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Blast = 32 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 2,
				AttackName = "1st Attack Radial Attack",
				AttackParentIndex = 1,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Blast = 228 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 3,
				AttackName = "2nd Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Corrosive = 32 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 4,
				AttackName = "2nd Attack Radial Attack",
				AttackParentIndex = 3,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Corrosive = 228 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 5,
				AttackName = "3rd Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Gas = 32 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 6,
				AttackName = "3rd Attack Radial Attack",
				AttackParentIndex = 5,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Gas = 228 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 7,
				AttackName = "4th Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Magnetic = 32 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 8,
				AttackName = "4th Attack Radial Attack",
				AttackParentIndex = 7,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Magnetic = 228 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 9,
				AttackName = "5th Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Radiation = 32 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 10,
				AttackName = "5th Attack Radial Attack",
				AttackParentIndex = 9,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Radiation = 228 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
			{
				AttackIndex = 11,
				AttackName = "6th Attack",
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Viral = 32 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				--ShotSpeed = ,
				ShotType = "Projectile",
				StatusChance = 0.349
			},
			{
				AttackIndex = 12,
				AttackName = "6th Attack Radial Attack",
				AttackParentIndex = 11,
				CritChance = 0.1,
				CritMultiplier = 2.9,
				Damage = { Viral = 228 },
				Falloff = {
					EndRange = 270,
					Reduction = 1,
					StartRange = 200,
				},
				FireRate = 1.5,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.349
			},
		},
		Class = "Launcher",
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Tenno/Archwing/Primary/NokkoArchGun/NokkoArchGunInnateMod" },
		Disposition = 1.2,
		UniqueTrait = { Description = "Fires 6 missiles, each inflicting one of the secondary elemental damage types. Striking Nokko's mushrooms increases their pulse rate. Multishot is converted to damage instead of more projectiles." },
		_RetiredDisposition = 0.7,
		Family = "Arbucep",
		GripType = "",
		Image = "Arbucep.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/NokkoArchGun/NokkoArchGun",
		Introduced = "40",
		Link = "Arbucep",
		Magazine = 36,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = 540,
		Name = "Arbucep (Atmosphere)",
		Polarities = { "Madurai", "Naramon" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno" },
		Trigger = "Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	Arquebex = {
		AmmoPickup = 0,
		AmmoType = "Heavy",
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.5,
				CritMultiplier = 3,
				Damage = { Impact = 10 },
				FireRate = 3.33,
				IsSilent = false,
				MaxSpread = 8,
				MinSpread = 4,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 60,
				ShotType = "Projectile",
				StatusChance = 0.5
			},
			{
				AttackIndex = 2,
				AttackName = "Radial Attack",
				AttackParentIndex = 1,
				CritChance = 0.5,
				CritMultiplier = 3,
				Damage = { Blast = 9000, Heat = 3000 },
				Falloff = { EndRange = 6, Reduction = 0, StartRange = 0 },
				FireRate = 3.33,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 6,
				ShotType = "AoE",
				StatusChance = 0.5
			}
		},
		Class = "Exalted Weapon",
		Conclave = false,
		Family = "Arquebex",
		GripType = "DUAL_GUN_GUN",
		Image = "Arquebex.png",
		InternalName = "/Lotus/Types/Enemies/Orokin/Entrati/EntratiTech/NechroTech/ExaltedArtilleryWeapon",
		Introduced = "29",
		Link = "Arquebex",
		Magazine = 10,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Arquebex",
		Polarities = { "Madurai" },
		Reload = 3,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Entrati" },
		Trigger = "Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	["Cortege (Atmosphere)"] = {
		AmmoMax = 300,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Held",
				CritChance = 0.2,
				CritMultiplier = 1.9,
				Damage = { Heat = 180 },
				FireRate = 12,
				IsSilent = false,
				MaxSpread = 14,
				MinSpread = 10,
				Multishot = 1,
				PunchThrough = 0,
				Range = 28,
				ShotType = "Hit-Scan",
				StatusChance = 0.4
			},
			{
				AmmoCost = 0,
				AttackIndex = 2,
				AttackName = "Grenade Impact",
				CritChance = 0.3,
				CritMultiplier = 2.4,
				Damage = { Impact = 20 },
				FireRate = 0.25,
				Gravity = true,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 3,
				PunchThrough = 0,
				StatusChance = 0.167,
				Trigger = "Active"
			},
			{
				AttackIndex = 3,
				AttackName = "Radial Attack",
				AttackParentIndex = 2,
				CritChance = 0.3,
				CritMultiplier = 2.4,
				Damage = { Blast = 2000 },
				Detonation = { "Impact", "Remote" },
				Falloff = { EndRange = 4, Reduction = 0.3, StartRange = 0 },
				FireRate = 0.25,
				IsSilent = false,
				Multishot = 3,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.167
			}
		},
		Class = "Rifle",
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Kills with Primary Fire charge up Alternate Fire, which shoots three grenades that explode upon impact or manual detonation. Blast explosion leaves Heat Damage area for 11 seconds" },
		_RetiredDisposition = 1,
		Family = "Cortege",
		GripType = "",
		Image = "Cortege.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ThanoTechArchGun/ThanoTechArchGun",
		Introduced = "29",
		Link = "Cortege",
		Magazine = 100,
		Mastery = 14,
		MaxRank = 30,
		Name = "Cortege (Atmosphere)",
		Polarities = {  },
		Reload = 2.5,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Tradable = 4,
		Traits = { "Entrati" },
		Trigger = "Held",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	Cortege = {
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Held",
				CritChance = 0.2,
				CritMultiplier = 1.9,
				Damage = {
					Heat = 90,
				},
				FireRate = 12,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotType = "Hit-Scan",
				StatusChance = 0.4,
			},
			{
				AmmoCost = 0,
				AttackIndex = 2,
				AttackName = "Grenade Impact",
				CritChance = 0.3,
				CritMultiplier = 2.4,
				Damage = {
					Impact = 10,
				},
				FireRate = 0.25,
				Gravity = true,
				IsSilent = false,
				Lifetime = 3,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 3,
				PunchThrough = 0,
				StatusChance = 0.167,
				Trigger = "Active",
			},
			{
				AttackIndex = 3,
				AttackName = "Radial Attack",
				AttackParentIndex = 2,
				CritChance = 0.3,
				CritMultiplier = 2.4,
				Damage = {
					Blast = 1000,
				},
				Detonation = { "Impact", "Remote" },
				Falloff = {
					EndRange = 4,
					Reduction = 0.3,
					StartRange = 0,
				},
				FireRate = 0.25,
				IsSilent = false,
				Multishot = 3,
				PunchThrough = 0,
				Range = 4,
				ShotType = "AoE",
				StatusChance = 0.167,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Kills with Primary Fire charge up Alternate Fire, which shoots three grenades that explode upon impact or manual detonation. Blast explosion leaves Heat Damage area for 11 seconds" },
		_RetiredDisposition = 1,
		Family = "Cortege",
		GripType = "",
		Image = "Cortege.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ThanoTechArchGun/ThanoTechArchGun",
		Introduced = "29",
		Link = "Cortege",
		Magazine = 100,
		Mastery = 14,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Cortege",
		Polarities = { "Madurai" },
		Reload = 3,
		ReloadDelay = 1,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 4,
		Traits = {
			"Entrati",
		},
		Trigger = "Held",
		_TooltipAttackDisplay = 1,
	},
	["Corvas (Atmosphere)"] = {
		AmmoMax = 100,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Uncharged Shot",
				BodyPunchThrough = true,
				CritChance = 0.4,
				CritMultiplier = 3,
				Damage = { Impact = 64, Puncture = 8, Slash = 8 },
				Falloff = { EndRange = 120, Reduction = 0.5, StartRange = 60 },
				FireRate = 2,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				MaxSpread = 16,
				MinSpread = 6,
				Multishot = 11,
				PunchThrough = 2.4,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.013
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Charged Shot",
				BodyPunchThrough = true,
				ChargeTime = 0.5,
				CritChance = 0.4,
				CritMultiplier = 3,
				Damage = { Impact = 128, Puncture = 16, Slash = 16 },
				Falloff = { EndRange = 120, Reduction = 0.5, StartRange = 60 },
				FireRate = 2,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				Multishot = 11,
				PunchThrough = 2.4,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.013
			}
		},
		Class = "Shotgun",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.2,
		Family = "Corvas",
		GripType = "",
		Image = "Corvas.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/LaunchGrenade/ArchCannon",
		Introduced = "24.2",
		Link = "Corvas",
		Magazine = 25,
		Mastery = 1,
		MaxRank = 30,
		Name = "Corvas (Atmosphere)",
		Polarities = { "Naramon" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno" },
		Trigger = "Charge",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	Corvas = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Uncharged Shot",
				CritChance = 0.4,
				CritMultiplier = 2.6,
				Damage = {
					Heat = 240,
					Impact = 200,
				},
				FireRate = 2,
				ForcedProcs = {
					"Impact",
				},
				IsSilent = false,
				Lifetime = 0.5,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 400,
				ShotType = "Projectile",
				StatusChance = 0.13,
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Charged Shot",
				ChargeTime = 0.5,
				CritChance = 0.4,
				CritMultiplier = 3,
				Damage = {
					Heat = 480,
					Impact = 400,
				},
				Falloff = {
					EndRange = 1200,
					StartRange = 600,
				},
				FireRate = 2,
				ForcedProcs = {
					"Impact",
				},
				IsSilent = false,
				Lifetime = 0.5,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 400,
				ShotType = "Projectile",
				StatusChance = 0.13,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.2,
		Family = "Corvas",
		GripType = "",
		Image = "Corvas.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/LaunchGrenade/ArchCannon",
		Introduced = "15.0",
		Link = "Corvas",
		Magazine = 25,
		Mastery = 1,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Corvas",
		Polarities = {
			"Naramon",
		},
		Reload = 8,
		ReloadDelay = 3,
		ReloadRate = 5,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Tenno",
		},
		Trigger = "Charge",
		_TooltipAttackDisplay = 2,
	},
	["Corvas Prime (Atmosphere)"] = {
		AmmoMax = 120,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Uncharged Shot",
				BodyPunchThrough = true,
				CritChance = 0.44,
				CritMultiplier = 3,
				Damage = { Impact = 230, Heat = 330 },
				FireRate = 2,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 1.4,
				Range = 60,
				ShotSpeed = 120,
				ShotType = "Projectile",
				StatusChance = 0.20
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Charged Shot",
				BodyPunchThrough = true,
				ChargeTime = 0.5,
				CritChance = 0.56,
				CritMultiplier = 3,
				Damage = { Impact = 430, Heat = 530 },
				Falloff = { EndRange = 200, Reduction = 0.5, StartRange = 100 },
				FireRate = 2,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 1.4,
				Range = 70,
				ShotSpeed = 140,
				ShotType = "Projectile",
				StatusChance = 0.3
			}
		},
		Class = "Shotgun",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.0,
		Family = "Corvas",
		GripType = "",
		Image = "CorvasPrime.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/PrimeCorvas/PrimeCorvasWeapon",
		Introduced = "31.3",
		Link = "Corvas Prime",
		Magazine = 20,
		Mastery = 14,
		MaxRank = 30,
		Name = "Corvas Prime (Atmosphere)",
		Polarities = { "Madurai", "Madurai", "Naramon" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Tradable = 2,
		Traits = { "Prime" },
		Trigger = "Charge",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	["Corvas Prime"]= {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Uncharged Shot",
				CritChance = 0.44,
				CritMultiplier = 3,
				Damage = { Impact = 230, Heat = 330 },
				FireRate = 2,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				Lifetime = 0.5,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotSpeed = 400,
				ShotType = "Projectile",
				StatusChance = 0.20
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Charged Shot",
				ChargeTime = 0.5,
				CritChance = 0.56,
				CritMultiplier = 3,
				Damage = { Impact = 430, Heat = 530 },
				Falloff = { EndRange = 1200, Reduction = 0.5, StartRange = 600 },
				FireRate = 2,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				Lifetime = 0.5,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotSpeed = 400,
				ShotType = "Projectile",
				StatusChance = 0.3
			}
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.0,
		Family = "Corvas",
		GripType = "",
		Image = "CorvasPrime.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/PrimeCorvas/PrimeCorvasWeapon",
		Introduced = "31.3",
		Link = "Corvas Prime",
		Magazine = 20,
		Mastery = 14,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Corvas Prime",
		Polarities = { "Madurai", "Madurai", "Naramon" },
		Reload = 2,
		ReloadDelay = 1,
		ReloadRate = 20,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 2,
		Traits = { "Prime" },
		Trigger = "Charge",
		_TooltipAttackDisplay = 2,
	},
	["Cyngas (Atmosphere)"] = {
		AmmoMax = 480,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				BurstCount = 3,
				BurstDelay = 0.06,
				CritChance = 0.2,
				CritMultiplier = 2.2,
				Damage = { Impact = 80, Puncture = 80, Slash = 80 },
				FireRate = 6.67,
				IsSilent = false,
				MaxSpread = 6,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 1.5,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.3
			}
		},
		Class = "Rifle",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.3,
		Family = "Cyngas",
		GripType = "",
		Image = "Cyngas.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchBurstGun/ArchBurstGun",
		Introduced = "24.2",
		Link = "Cyngas",
		Magazine = 30,
		Mastery = 4,
		MaxRank = 30,
		Name = "Cyngas (Atmosphere)",
		Reload = 1.2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno" },
		Trigger = "Burst",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	Cyngas = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				BurstCount = 3,
				BurstDelay = 0.06,
				CritChance = 0.2,
				CritMultiplier = 2.2,
				Damage = {
					Impact = 39.6,
					Puncture = 39.6,
					Slash = 40.8,
				},
				Falloff = {
					EndRange = 3000,
					Reduction = 0.8,
					StartRange = 1500,
				},
				FireRate = 6.67,
				IsSilent = false,
				MaxSpread = 8,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 220,
				ShotType = "Projectile",
				StatusChance = 0.3,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.3,
		Family = "Cyngas",
		GripType = "",
		Image = "Cyngas.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchBurstGun/ArchBurstGun",
		Introduced = "Specters of the Rail 0.0",
		Link = "Cyngas",
		Magazine = 30,
		Mastery = 4,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Cyngas",
		Reload = 1.25,
		ReloadDelay = 0.25,
		ReloadRate = 30,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Tenno",
		},
		Trigger = "Auto-Burst",
		_TooltipAttackDisplay = 1,
	},
	["Dual Decurion (Atmosphere)"] = {
		AmmoMax = 512,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.28,
				CritMultiplier = 2.2,
				Damage = { Impact = 85.5, Puncture = 52.25, Slash = 52.25 },
				FireRate = 10.42,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 1.2,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.14
			}
		},
		Class = "Dual Pistols",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.3,
		Family = "Dual Decurion",
		GripType = "",
		Image = "DualDecurion.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchwingHeavyPistols/ArchHeavyPistols",
		Introduced = "24.2",
		Link = "Dual Decurion",
		Magazine = 64,
		Mastery = 1,
		MaxRank = 30,
		Name = "Dual Decurion (Atmosphere)",
		Reload = 1.4,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno" },
		Trigger = "Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	['Dual Decurion'] = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.28,
				CritMultiplier = 2.2,
				Damage = {
					Impact = 49.5,
					Puncture = 30.25,
					Slash = 30.25,
				},
				Falloff = {
					EndRange = 3000,
					Reduction = 0.5,
					StartRange = 1500,
				},
				FireRate = 10.42,
				IsSilent = false,
				MaxSpread = 9,
				MinSpread = 7,
				Multishot = 1,
				PunchThrough = 1.2,
				ShotSpeed = 220,
				ShotType = "Projectile",
				StatusChance = 0.14,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.3,
		Family = "Dual Decurion",
		GripType = "",
		Image = "DualDecurion.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchwingHeavyPistols/ArchHeavyPistols",
		Introduced = "15.5",
		Link = "Dual Decurion",
		Magazine = 64,
		Mastery = 1,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Dual Decurion",
		Reload = 1.53,
		ReloadDelay = 0.25,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Tenno",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	["Fluctus (Atmosphere)"] = {
		AmmoMax = 160,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.22,
				CritMultiplier = 2,
				Damage = { Impact = 100, Puncture = 50, Slash = 350 },
				FireRate = 5,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = math.huge,
				Range = 54,
				ShotSpeed = 45,
				ShotType = "Projectile",
				StatusChance = 0.16
			}
		},
		Class = "Rifle",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Fluctus",
		GripType = "",
		Image = "Fluctus.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/RocketArtillery/ArchRocketCrossbow",
		Introduced = "24.2",
		Link = "Fluctus",
		Magazine = 40,
		Mastery = 2,
		MaxRank = 30,
		Name = "Fluctus (Atmosphere)",
		Polarities = { "Naramon" },
		Reload = 3,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno", "Corpus" },
		Trigger = "Semi-Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	Fluctus = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.22,
				CritMultiplier = 2,
				Damage = {
					Impact = 50,
					Puncture = 25,
					Slash = 175,
				},
				Falloff = {
					EndRange = 1600,
					Reduction = 0.5,
					StartRange = 800,
				},
				FireRate = 5,
				ForcedProcs = {
					"Impact",
				},
				IsSilent = false,
				Lifetime = 1.1,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = math.huge,
				Range = 450,
				ShotSpeed = 300,
				ShotType = "Projectile",
				StatusChance = 0.16,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Fluctus",
		GripType = "",
		Image = "Fluctus.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/RocketArtillery/ArchRocketCrossbow",
		Introduced = "15.7.2",
		Link = "Fluctus",
		Magazine = 40,
		Mastery = 2,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Fluctus",
		Polarities = {
			"Naramon",
		},
		Reload = 5,
		ReloadDelay = 1,
		ReloadRate = 10,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Tenno",
			"Corpus",
		},
		Trigger = "Semi-Auto",
		_TooltipAttackDisplay = 1,
	},
	["Grattler (Atmosphere)"] = {
		AmmoMax = 180,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Projectile Impact",
				CritChance = 0.25,
				CritMultiplier = 2,
				Damage = { Impact = 22.5, Puncture = 180, Slash = 22.5 },
				FireRate = 6.25,
				IsSilent = false,
				MaxSpread = 7,
				MinSpread = 5,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				Range = 225,
				ShotSpeed = 250,
				ShotType = "Projectile",
				StatusChance = 0.25
			},
			{
				AttackIndex = 2,
				AttackName = "Explosion",
				AttackParentIndex = 1,
				CritChance = 0.25,
				CritMultiplier = 2,
				Damage = { Blast = 310 },
				Falloff = { EndRange = 9, Reduction = 0.7, StartRange = 0 },
				FireRate = 6.25,
				IsSilent = false,
				Multishot = 1,
				Range = 9,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.25
			}
		},
		Class = "Launcher",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Grattler",
		GripType = "",
		Image = "Grattler.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/RepurposedGrineerAntiAircraftGun/ArchGRNAAGun",
		Introduced = "24.2",
		Link = "Grattler",
		Magazine = 30,
		Mastery = 4,
		MaxRank = 30,
		Name = "Grattler (Atmosphere)",
		Polarities = { "Madurai" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Spool = 4,
		Traits = { "Grineer" },
		Trigger = "Auto-Spool",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	Grattler = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Projectile Impact",
				BodyPunchThrough = true,
				CritChance = 0.25,
				CritMultiplier = 2,
				Damage = { Impact = 15, Puncture = 120, Slash = 15 },
				Falloff = {
					EndRange = 2000,
					StartRange = 1000,
				},
				FireRate = 6.25,
				IsSilent = false,
				Lifetime = 0.9,
				MaxSpread = 7,
				MinSpread = 5,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 250,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
			{
				AttackIndex = 2,
				AttackName = "Explosion",
				AttackParentIndex = 1,
				CritChance = 0.25,
				CritMultiplier = 2,
				Damage = {
					Blast = 205,
				},
				Falloff = {
					EndRange = 9,
					Reduction = 0.7,
					StartRange = 0,
				},
				FireRate = 6.25,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.25,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Grattler",
		GripType = "",
		Image = "Grattler.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/RepurposedGrineerAntiAircraftGun/ArchGRNAAGun",
		Introduced = "17.0",
		Link = "Grattler",
		Magazine = 30,
		Mastery = 4,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Grattler",
		Polarities = {
			"Madurai",
		},
		Reload = 4,
		ReloadDelay = 1,
		ReloadRate = 10,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Spool = 4,
		Traits = {
			"Grineer",
		},
		Trigger = "Auto-Spool",
		_TooltipAttackDisplay = 2,
	},
	["Imperator (Atmosphere)"] = {
		AmmoMax = 800,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.24,
				CritMultiplier = 2,
				Damage = { Impact = 40, Puncture = 35, Slash = 25 },
				FireRate = 16.7,
				IsSilent = false,
				MaxSpread = 3,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 1.2,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.12
			}
		},
		Class = "Rifle",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Imperator",
		GripType = "",
		Image = "Imperator.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/FoldingMachineGun/ArchMachineGun",
		Introduced = "24.2",
		Link = "Imperator",
		Magazine = 200,
		Mastery = 0,
		MaxRank = 30,
		Name = "Imperator (Atmosphere)",
		Polarities = { "Madurai" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Tradable = 2,
		Traits = { "Tenno" },
		Trigger = "Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	Imperator = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.24,
				CritMultiplier = 2,
				Damage = {
					Impact = 20,
					Puncture = 17.5,
					Slash = 12.5,
				},
				Falloff = {
					EndRange = 3000,
					Reduction = 0.5,
					StartRange = 1500,
				},
				FireRate = 16.7,
				IsSilent = false,
				MaxSpread = 3,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 220,
				ShotType = "Projectile",
				StatusChance = 0.12,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Imperator",
		GripType = "",
		Image = "Imperator.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/FoldingMachineGun/ArchMachineGun",
		Introduced = "15.0",
		Link = "Imperator",
		Magazine = 200,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Imperator",
		Polarities = {
			"Madurai",
		},
		Reload = 4.25,
		ReloadDelay = 0.25,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 2,
		Traits = {
			"Tenno",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	["Imperator Vandal (Atmosphere)"] = {
		AmmoMax = 1200,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.28,
				CritMultiplier = 2.4,
				Damage = { Impact = 40, Puncture = 35, Slash = 25 },
				FireRate = 25,
				IsSilent = false,
				MaxSpread = 3,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 1.2,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.12
			}
		},
		Class = "Rifle",
		CodexSecret = false,
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 0.95,
		Family = "Imperator",
		GripType = "",
		Image = "ImperatorVandal.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/FoldingMachineGun/ArchMachineGunVandal",
		Introduced = "24.2",
		Link = "Imperator Vandal",
		Magazine = 300,
		Mastery = 5,
		MaxRank = 30,
		Name = "Imperator Vandal (Atmosphere)",
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Spool = 16,
		SpoolStartFireRate = 0.5333,
		Tradable = 2,
		Traits = { "Tenno", "Vandal" },
		Trigger = "Auto-Spool",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	['Imperator Vandal'] = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.28,
				CritMultiplier = 2.4,
				Damage = {
					Impact = 20,
					Puncture = 17.5,
					Slash = 12.5,
				},
				Falloff = {
					EndRange = 3000,
					Reduction = 0.5,
					StartRange = 1500,
				},
				FireRate = 25,
				IsSilent = false,
				MaxSpread = 3,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 220,
				ShotType = "Projectile",
				StatusChance = 0.12,
			},
		},
		Class = "Archgun",
		CodexSecret = false,
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 0.95,
		Family = "Imperator",
		GripType = "",
		Image = "ImperatorVandal.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/FoldingMachineGun/ArchMachineGunVandal",
		Introduced = "15.8",
		Link = "Imperator Vandal",
		Magazine = 300,
		Mastery = 5,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Imperator Vandal",
		Polarities = {
			"Madurai",
		},
		Reload = 4.25,
		ReloadDelay = 0.15,
		ReloadDelayEmpty = 0.25,
		ReloadRate = 75,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Spool = 16,
		SpoolStartFireRate = 0.5333,
		Tradable = 2,
		Traits = {
			"Tenno",
			"Vandal",
		},
		Trigger = "Auto-Spool",
		_TooltipAttackDisplay = 1,
	},
	["Kuva Ayanga (Atmosphere)"] = {
		AmmoMax = 165,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Grenade Impact",
				CritChance = 0.35,
				CritMultiplier = 2,
				Damage = { Impact = 130 },
				FireRate = 4.58,
				Gravity = true,
				IsSilent = false,
				MaxSpread = 4,
				MinSpread = 4,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 55,
				ShotType = "Projectile",
				StatusChance = 0.2
			},
			{
				AttackIndex = 2,
				AttackName = "Explosion",
				AttackParentIndex = 1,
				CritChance = 0.35,
				CritMultiplier = 2,
				Damage = { Blast = 280 },
				Falloff = { EndRange = 6, Reduction = 0.5, StartRange = 0 },
				FireRate = 4.58,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 6,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.2
			}
		},
		Class = "Launcher",
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Grineer/KuvaLich/Upgrades/InnateDamageRandomMod" },
		Disposition = 1.2,
		_RetiredDisposition = 0.95,
		Family = "Kuva Ayanga",
		GripType = "",
		Image = "KuvaAyanga.png",
		InternalName = "/Lotus/Weapons/Grineer/HeavyWeapons/GrnHeavyGrenadeLauncher",
		Introduced = "26",
		IsLichWeapon = true,
		Link = "Kuva Ayanga",
		Magazine = 33,
		Mastery = 13,
		MaxRank = 40,
		Name = "Kuva Ayanga (Atmosphere)",
		Polarities = { "Naramon" },
		Reload = 3,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Tradable = 3,
		Traits = { "Grineer", "Kuva Lich" },
		Trigger = "Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	['Kuva Ayanga'] = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Grenade Impact",
				CritChance = 0.35,
				CritMultiplier = 2,
				Damage = {
					Impact = 87,
				},
				Falloff = {
					EndRange = 2400,
					StartRange = 1200,
				},
				FireRate = 4.58,
				Gravity = true,
				IsSilent = false,
				Lifetime = 1.4,
				MaxSpread = 4,
				MinSpread = 4,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 300,
				ShotType = "Projectile",
				StatusChance = 0.2,
			},
			{
				AttackIndex = 2,
				AttackName = "Explosion",
				AttackParentIndex = 1,
				CritChance = 0.35,
				CritMultiplier = 2,
				Damage = {
					Blast = 187,
				},
				Falloff = {
					EndRange = 9,
					Reduction = 0.3,
					StartRange = 0,
				},
				FireRate = 4.58,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.2,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Grineer/KuvaLich/Upgrades/InnateDamageRandomMod" },
		Disposition = 1.2,
		_RetiredDisposition = 0.95,
		Family = "Kuva Ayanga",
		GripType = "",
		Image = "KuvaAyanga.png",
		InternalName = "/Lotus/Weapons/Grineer/HeavyWeapons/GrnHeavyGrenadeLauncher",
		Introduced = "26",
		IsLichWeapon = true,
		Link = "Kuva Ayanga",
		Magazine = 33,
		Mastery = 13,
		MaxRank = 40,
		AmmoMax = 0,
		Name = "Kuva Ayanga",
		Polarities = { "Naramon" },
		Reload = 1.2,
		ReloadDelay = 0.7,
		ReloadRate = 66,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 3,
		Traits = {
			"Grineer",
			"Kuva Lich",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 2,
	},
	["Kuva Grattler (Atmosphere)"] = {
		AmmoMax = 320,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Projectile Impact",
				BodyPunchThrough = true,
				CritChance = 0.27,
				CritMultiplier = 2,
				Damage = { Impact = 14, Puncture = 112, Slash = 14 },
				FireRate = 5.55,
				IsSilent = false,
				MaxSpread = 7,
				MinSpread = 5,
				Multishot = 1,
				PunchThrough = 0,
				Range = 225,
				ShotSpeed = 250,
				ShotType = "Projectile",
				StatusChance = 0.27
			},
			{
				AttackIndex = 2,
				AttackName = "Explosion",
				AttackParentIndex = 1,
				CritChance = 0.27,
				CritMultiplier = 2,
				Damage = { Blast = 235 },
				Falloff = { EndRange = 9, Reduction = 0.7, StartRange = 0 },
				FireRate = 5.55,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.27
			}
		},
		Class = "Launcher",
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Grineer/KuvaLich/Upgrades/InnateDamageRandomMod" },
		Disposition = 1.2,
		_RetiredDisposition = 0.7,
		Family = "Grattler",
		GripType = "",
		Image = "KuvaGrattler.png",
		InternalName = "/Lotus/Weapons/Grineer/KuvaLich/HeavyWeapons/Grattler/KuvaGrattler",
		Introduced = "30.5",
		IsLichWeapon = true,
		Link = "Kuva Grattler",
		Magazine = 60,
		Mastery = 15,
		MaxRank = 40,
		Name = "Kuva Grattler (Atmosphere)",
		Polarities = { "Madurai", "Madurai", "Madurai" },
		Reload = 2.5,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Tradable = 3,
		Traits = { "Grineer", "Kuva Lich" },
		Trigger = "Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	['Kuva Grattler'] = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Projectile Impact",
				BodyPunchThrough = true,
				CritChance = 0.27,
				CritMultiplier = 2.1,
				Damage = { Impact = 9.4, Puncture = 75.2, Slash = 9.4 },
				Falloff = {
					EndRange = 2000,
					StartRange = 1000,
				},
				FireRate = 5.55,
				IsSilent = false,
				Lifetime = 0.9,
				MaxSpread = 7,
				MinSpread = 5,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 250,
				ShotType = "Projectile",
				StatusChance = 0.27,
			},
			{
				AttackIndex = 2,
				AttackName = "Explosion",
				AttackParentIndex = 1,
				CritChance = 0.27,
				CritMultiplier = 2.1,
				Damage = {
					Blast = 155,
				},
				Falloff = {
					EndRange = 9,
					Reduction = 0.7,
					StartRange = 0,
				},
				FireRate = 5.55,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.27,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Grineer/KuvaLich/Upgrades/InnateDamageRandomMod" },
		Disposition = 1.2,
		_RetiredDisposition = 0.7,
		Family = "Grattler",
		GripType = "",
		Image = "KuvaGrattler.png",
		InternalName = "/Lotus/Weapons/Grineer/KuvaLich/HeavyWeapons/Grattler/KuvaGrattler",
		Introduced = "30.5",
		IsLichWeapon = true,
		Link = "Kuva Grattler",
		Magazine = 60,
		Mastery = 15,
		MaxRank = 40,
		AmmoMax = 0,
		Name = "Kuva Grattler",
		Polarities = {
			"Madurai",
			"Madurai",
			"Madurai",
		},
		Reload = 4,
		ReloadDelay = 1,
		ReloadRate = 20,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 3,
		Traits = {
			"Grineer",
			"Kuva Lich",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 2,
	},
	["Larkspur (Atmosphere)"] = {
		AmmoMax = 400,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				ChainDamage = 0.8,
				ChainRange = 6,
				ChainTargets = 3,
				CritChance = 0.1,
				CritMultiplier = 1.4,
				Damage = { Impact = 20, Radiation = 160 },
				FireRate = 12,
				IsSilent = false,
				LockOnAngle = 15,
				LockOnRange = 20,
				MaxSpread = 14,
				MinSpread = 10,
				Multishot = 1,
				PunchThrough = 0,
				Range = 40,
				ShotType = "Hit-Scan",
				StatusChance = 0.5
			},
			{
				AmmoCost = 10,
				AttackIndex = 2,
				AttackName = "Alt-Fire Projectile Impact",
				BodyPunchThrough = true,
				ChargeHoldLimit = 3,
				ChargeTime = 0.5,
				CritChance = 0.26,
				CritMultiplier = 2.2,
				Damage = { Blast = 360, Impact = 280, Radiation = 200 },
				FireRate = 1,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				Range = 100,
				ShotSpeed = 100,
				ShotType = "Projectile",
				StatusChance = 0.34
			},
			{
				AttackIndex = 3,
				AttackName = "Explosion",
				AttackParentIndex = 2,
				CritChance = 0.26,
				CritMultiplier = 2.2,
				Damage = { Blast = 800, Radiation = 800 },
				Falloff = { EndRange = 9.6, Reduction = 0.6, StartRange = 0 },
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9.6,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.34
			}
		},
		Class = "Rifle",
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Tenno/Archwing/Primary/TnShieldframeArchGun/TnShieldFrameArchGunInnateMod" },
		Disposition = 1.2,
		UniqueTrait = { Description = "Alternate Fire switches between a Held chaining beam and a Charge explosive that pierces enemies and explodes on surfaces. +300 Ammo Maximum when wielded by Hildryn" },
		_RetiredDisposition = 1.05,
		Family = "Larkspur",
		GripType = "",
		Image = "Larkspur.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/TnShieldframeArchGun/TnShieldFrameArchGun",
		Introduced = "24.4",
		Link = "Larkspur",
		Magazine = 100,
		Mastery = 8,
		MaxRank = 30,
		Name = "Larkspur (Atmosphere)",
		Polarities = { "Madurai" },
		Reload = 2.5,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno" },
		Trigger = "Held",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	Larkspur = {
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				ChainDamage = 0.8,
				ChainRange = 30,
				ChainTargets = 3,
				CritChance = 0.1,
				CritMultiplier = 1.4,
				Damage = {
					Impact = 10,
					Radiation = 80,
				},
				FireRate = 12,
				IsSilent = false,
				LockOnAngle = 15,
				MaxSpread = 14,
				MinSpread = 10,
				Multishot = 1,
				PunchThrough = 0,
				Range = 160,
				ShotType = "Hit-Scan",
				StatusChance = 0.5,
			},
			{
				AmmoCost = 10,
				AttackIndex = 2,
				AttackName = "Alt-Fire Projectile Impact",
				BodyPunchThrough = true,
				ChargeHoldLimit = 3,
				ChargeTime = 0.5,
				CritChance = 0.26,
				CritMultiplier = 2.2,
				Damage = {
					Blast = 180,
					Impact = 140,
					Radiation = 100,
				},
				FireRate = 1,
				ForcedProcs = {
					"Knockdown",
				},
				IsSilent = false,
				Lifetime = 1,
				MaxSpread = 0,
				MinCharge = 1,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 100,
				ShotType = "Projectile",
				StatusChance = 0.34,
			},
			{
				AttackIndex = 3,
				AttackName = "Explosion",
				AttackParentIndex = 2,
				CritChance = 0.26,
				CritMultiplier = 2.2,
				Damage = {
					Blast = 400,
					Radiation = 400,
				},
				Falloff = {
					EndRange = 9.6,
					Reduction = 0.6,
					StartRange = 0,
				},
				FireRate = 1,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9.6,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.34,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Tenno/Archwing/Primary/TnShieldframeArchGun/TnShieldFrameArchGunInnateMod" },
		Disposition = 1.2,
		UniqueTrait = { Description = "Alternate Fire switches between a Held chaining beam and a Charge explosive that pierces enemies and explodes on surfaces. +300 Ammo Maximum when wielded by Hildryn" },
		_RetiredDisposition = 1.05,
		Family = "Larkspur",
		GripType = "",
		Image = "Larkspur.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/TnShieldframeArchGun/TnShieldFrameArchGun",
		Introduced = "24.4",
		Link = "Larkspur",
		Magazine = 100,
		Mastery = 8,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Larkspur",
		Polarities = { "Madurai" },
		Reload = 4.5,
		ReloadDelay = 2.5,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Tenno",
		},
		Trigger = "Held",
		_TooltipAttackDisplay = 1,
	},
	["Larkspur Prime (Atmosphere)"] = {
		AmmoMax = 400,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				ChainDamage = 0.8,
				ChainRange = 6,
				ChainTargets = 3,
				CritChance = 0.14,
				CritMultiplier = 1.6,
				Damage = { Impact = 20, Radiation = 160 },
				FireRate = 12,
				IsSilent = false,
				LockOnAngle = 20,
				LockOnRange = 30,
				MaxSpread = 14,
				MinSpread = 10,
				Multishot = 1,
				PunchThrough = 0,
				Range = 50,
				ShotType = "Hit-Scan",
				StatusChance = 0.5
			},
			{
				AmmoCost = 10,
				AttackIndex = 2,
				AttackName = "Alt-Fire Projectile Impact",
				BodyPunchThrough = true,
				ChargeHoldLimit = 3,
				ChargeTime = 0.5,
				CritChance = 0.28,
				CritMultiplier = 2.2,
				Damage = { Blast = 360, Impact = 280, Radiation = 200 },
				FireRate = 2,
				ForcedProcs = { "Impact", "Knockdown" },
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 0,
				Range = 100,
				ShotSpeed = 100,
				ShotType = "Projectile",
				StatusChance = 0.38
			},
			{
				AttackIndex = 3,
				AttackName = "Explosion",
				AttackParentIndex = 2,
				CritChance = 0.28,
				CritMultiplier = 2.2,
				Damage = { Blast = 800, Radiation = 800 },
				Falloff = { EndRange = 9.6, Reduction = 0.6, StartRange = 0 },
				FireRate = 2,
				ForcedProcs = { "Ragdoll" },
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9.6,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.38
			}
		},
		Class = "Rifle",
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Tenno/Archwing/Primary/TnShieldframeArchGun/TnShieldFrameArchGunInnateMod" },
		Disposition = 1.2,
		UniqueTrait = { Description = "Alternate Fire switches between a Held chaining beam and a Charge explosive that pierces enemies and explodes on surfaces. +300 Ammo Maximum when wielded by Hildryn" },
		_RetiredDisposition = 0.8,
		Family = "Larkspur",
		GripType = "",
		Image = "LarkspurPrime.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/PrimeLarkspur/PrimeLarkspurWeapon",
		Introduced = "32.3.6",
		Link = "Larkspur Prime",
		Magazine = 100,
		Mastery = 8,
		MaxRank = 30,
		Name = "Larkspur Prime (Atmosphere)",
		Polarities = { "Madurai", "Madurai", "Madurai" },
		Tradable = 2,
		Reload = 2.5,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno" },
		Trigger = "Held",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	['Larkspur Prime'] = {
		Attacks = {
			{
				AmmoCost = 0.5,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				ChainDamage = 0.8,
				ChainRange = 30,
				ChainTargets = 3,
				CritChance = 0.14,
				CritMultiplier = 1.6,
				Damage = {
					Impact = 10,
					Radiation = 80,
				},
				FireRate = 12,
				IsSilent = false,
				LockOnAngle = 20,
				MaxSpread = 14,
				MinSpread = 10,
				Multishot = 1,
				PunchThrough = 0,
				Range = 180,
				ShotType = "Hit-Scan",
				StatusChance = 0.5,
			},
			{
				AmmoCost = 10,
				AttackIndex = 2,
				AttackName = "Alt-Fire Projectile Impact",
				BodyPunchThrough = true,
				ChargeHoldLimit = 3,
				ChargeTime = 0.5,
				CritChance = 0.28,
				CritMultiplier = 2.2,
				Damage = {
					Blast = 180,
					Impact = 140,
					Radiation = 100,
				},
				FireRate = 2,
				ForcedProcs = {
					"Knockdown",
				},
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 100,
				ShotType = "Projectile",
				StatusChance = 0.38,
			},
			{
				AttackIndex = 3,
				AttackName = "Explosion",
				AttackParentIndex = 2,
				CritChance = 0.28,
				CritMultiplier = 2.2,
				Damage = {
					Blast = 400,
					Radiation = 400,
				},
				Falloff = {
					EndRange = 9.6,
					Reduction = 0.6,
					StartRange = 0,
				},
				FireRate = 2,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 9.6,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.38,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		DefaultUpgrades = { "/Lotus/Weapons/Tenno/Archwing/Primary/TnShieldframeArchGun/TnShieldFrameArchGunInnateMod" },
		Disposition = 1.2,
		UniqueTrait = { Description = "Alternate Fire switches between a Held chaining beam and a Charge explosive that pierces enemies and explodes on surfaces. +300 Ammo Maximum when wielded by Hildryn" },
		_RetiredDisposition = 0.8,
		Family = "Larkspur",
		GripType = "",
		Image = "LarkspurPrime.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/PrimeLarkspur/PrimeLarkspurWeapon",
		Introduced = "32.3.6",
		Link = "Larkspur Prime",
		Magazine = 100,
		Mastery = 8,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Larkspur Prime",
		Polarities = { "Madurai", "Madurai", "Madurai" },
		Tradable = 2,
		Reload = 4.5,
		ReloadDelay = 2.5,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Tenno",
		},
		Trigger = "Held",
		_TooltipAttackDisplay = 1,
	},
	["Mandonel (Atmosphere)"] = {
		AmmoMax = 300,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Horizontal Spread",
				AmmoCost = 1,
				BodyPunchThrough = true,
				Damage = { Impact = 50, Puncture = 30, Slash = 20, Radiation = 80 },
				CritChance = 0.25,
				CritMultiplier = 2,
				Multiplicative = { "ConditionOverload" },
				StatusChance = 0.15,
				FireRate = 3,
				MaxSpread = 80,
				MinSpread = 60,
				Multishot = 8,
				ShotType = "Projectile",
				ShotSpeed = 125
			},
			{
				AttackIndex = 2,
				AttackName = "Charge",
				AmmoCost = 1,
				BodyPunchThrough = true,
				Damage = { Puncture = 400, Heat = 600, Radiation = 800 },
				ChargeTime = 1.5,
				CritChance = 0.3,
				CritMultiplier = 2.5,
				StatusChance = 0.2,
				FireRate = 3,
				MaxSpread = 0,
				MinSpread = 0,
				PunchThrough = 2.4,
				ShotType = "Hit-Scan",
				Trigger = "Charge"
			}
		},
		Class = "Shotgun",
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Mandonel's beams charge Qorvex's Chyrinka Pillars. Fully charged shots dissolve into a radiation field. Projectiles that pass through the field gain 2x Damage, 2x Status Chance, +10% Critical Chance, +50% Critical Damage, +2 Bounce, +1m Punch Through, and increased Projectile Speed." },
		_RetiredDisposition = 1.1,
		Family = "Mandonel",
		GripType = "",
		Image = "Mandonel.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/TnConcreteArchgun/TnConcreteArchgunWeapon",
		Introduced = "35",
		Link = "Mandonel",
		Magazine = 30,
		Mastery = 10,
		MaxRank = 30,
		Name = "Mandonel (Atmosphere)",
		Polarities = { "Madurai" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Tradable = 2,
		Trigger = "Charge",
		Traits = { "Entrati" },
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1,
	},
	Mandonel = {
		AmmoMax = 0,
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Horizontal Spread",
				AmmoCost = 1,
				BodyPunchThrough = true,
				Damage = { Impact = 25, Puncture = 15, Slash = 10, Radiation = 40 },
				CritChance = 0.25,
				CritMultiplier = 2,
				StatusChance = 0.15,
				FireRate = 3,
				MaxSpread = 80,
				MinSpread = 60,
				Multishot = 8,
				ShotType = "Projectile",
				ShotSpeed = 125
			},
			{
				AttackIndex = 2,
				AttackName = "Charge",
				AmmoCost = 1,
				BodyPunchThrough = true,
				Damage = { Puncture = 200, Heat = 300, Radiation = 400 },
				ChargeTime = 1.5,
				CritChance = 0.3,
				CritMultiplier = 2.5,
				StatusChance = 0.2,
				FireRate = 3,
				MaxSpread = 0,
				MinSpread = 0,
				PunchThrough = 2.4,
				ShotType = "Hit-Scan",
				Trigger = "Charge"
			}
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Mandonel's beams charge Qorvex's Chyrinka Pillars. Fully charged shots dissolve into a radiation field. Projectiles that pass through the field gain 2x Damage, 2x Status Chance, +10% Critical Chance, +50% Critical Damage, +2 Bounce, +1m Punch Through, and increased Projectile Speed." },
		_RetiredDisposition = 1.1,
		Family = "Mandonel",
		GripType = "",
		Image = "Mandonel.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/TnConcreteArchgun/TnConcreteArchgunWeapon",
		Introduced = "35",
		Link = "Mandonel",
		Magazine = 30,
		Mastery = 10,
		MaxRank = 30,
		Name = "Mandonel",
		Polarities = { "Madurai" },
		Reload = 3,
		ReloadDelay = 1,
		ReloadRate = 15,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 2,
		Trigger = "Charge",
		Traits = { "Entrati" },
		_TooltipAttackDisplay = 1,
	},
	["Mausolon (Atmosphere)"] = {
		AmmoMax = 900,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Auto",
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = { Heat = 75, Impact = 35, Puncture = 70 },
				FireRate = 8.33,
				IsSilent = false,
				MaxSpread = 1.5,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.26,
				Trigger = "Auto"
			},
			{
				AttackIndex = 2,
				AttackName = "Auto Radial Attack",
				AttackParentIndex = 1,
				BonusShare = { ConditionOverload = 2.5 },
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = { Heat = 72 },
				Falloff = { EndRange = 1.8, Reduction = 0.2, StartRange = 0 },
				FireRate = 8.33,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 1.8,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.26
			},
			{
				AltFireCharges = { Kills = 5 },
				AmmoCost = 0,
				AttackIndex = 3,
				AttackName = "Charged Shot Laser",
				ChargeTime = 0.8,
				CritChance = 0.5,
				CritMultiplier = 3.5,
				Damage = { Heat = 750, Impact = 150, Puncture = 600 },
				FireRate = 0.5,
				ForcedProcs = { "Lifted" },
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.5,
				Trigger = "Charge"
			},
			{
				AttackIndex = 4,
				AttackName = "Charged Shot Explosion",
				AttackParentIndex = 3,
				BonusShare = { ConditionOverload = 0.3333 },
				CritChance = 0.5,
				CritMultiplier = 3.5,
				Damage = { Heat = 4500 },
				Falloff = { EndRange = 8, Reduction = 0.4, StartRange = 0 },
				FireRate = 0.5,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 8,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.5,
				Trigger = "Semi-Auto"
			}
		},
		Class = "Rifle",
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Kills with Primary Fire charge up Alternate Fire, which shoots a charged explosion that damages and Lifts enemies" },
		_RetiredDisposition = 0.5,
		Family = "Mausolon",
		GripType = "",
		Image = "Mausolon.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ThanoTechArchLongGun/ThanoTechLongGun",
		Introduced = "29",
		Link = "Mausolon",
		Magazine = 300,
		Mastery = 14,
		MaxRank = 30,
		Name = "Mausolon (Atmosphere)",
		Polarities = { "Madurai" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Entrati" },
		Trigger = "Auto / Semi",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	Mausolon = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Auto",
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = {
					Heat = 50,
					Impact = 24,
					Puncture = 46,
				},
				Falloff = {
					EndRange = 2800,
					Reduction = 1,
					StartRange = 1400,
				},
				FireRate = 8.33,
				ForcedProcs = {
					"Impact",
				},
				IsSilent = false,
				MaxSpread = 1.5,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.26,
				Trigger = "Auto",
			},
			{
				AttackIndex = 2,
				AttackName = "Auto Radial Attack",
				AttackParentIndex = 1,
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = {
					Heat = 48,
				},
				Falloff = {
					EndRange = 1.8,
					Reduction = 0.1,
					StartRange = 0,
				},
				FireRate = 8.33,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 1.8,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.26,
			},
			{
				AltFireCharges = { Kills = 5 },
				AmmoCost = 0,
				AttackIndex = 3,
				AttackName = "Charged Shot Laser",
				ChargeTime = 0.8,
				CritChance = 0.5,
				CritMultiplier = 3.5,
				Damage = {
					Heat = 500,
					Impact = 100,
					Puncture = 400,
				},
				FireRate = 0.5,
				ForcedProcs = {
					"Ragdoll",
				},
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.5,
				Trigger = "Charge"
			},
			{
				AttackIndex = 4,
				AttackName = "Charged Shot Explosion",
				AttackParentIndex = 3,
				CritChance = 0.5,
				CritMultiplier = 3.5,
				Damage = {
					Heat = 3000,
				},
				Falloff = {
					EndRange = 8,
					Reduction = 0.4,
					StartRange = 0,
				},
				FireRate = 0.5,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 8,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.5,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Kills with Primary Fire charge up Alternate Fire, which shoots a charged explosion that damages and Lifts enemies" },
		_RetiredDisposition = 0.5,
		Family = "Mausolon",
		GripType = "",
		Image = "Mausolon.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ThanoTechArchLongGun/ThanoTechLongGun",
		Introduced = "29",
		Link = "Mausolon",
		Magazine = 300,
		Mastery = 14,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Mausolon",
		Polarities = {
			"Madurai",
		},
		Reload = 5.5,
		ReloadDelay = 4,
		ReloadRate = 200,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Entrati",
		},
		Trigger = "Auto / Semi",
		_TooltipAttackDisplay = 1,
	},
	["Morgha (Atmosphere)"] = {
		AmmoMax = 160,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Auto-Burst",
				BurstCount = 2,
				BurstDelay = 0,
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = { Impact = 64 },
				FireRate = 3,
				IsSilent = false,
				MaxSpread = 20,
				MinSpread = 10,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 60,
				ShotType = "Projectile",
				StatusChance = 0.28
			},
			{
				AttackIndex = 2,
				AttackName = "Radial Attack",
				AttackParentIndex = 1,
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = { Blast = 328 },
				Falloff = { EndRange = 3, Reduction = 0.3, StartRange = 0 },
				FireRate = 3,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 3,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.28
			},
			{
				AltFireCharges = { Kills = 5 },
				AmmoCost = 0,
				AttackIndex = 3,
				AttackName = "Charged Shot",
				CritChance = 0.4,
				CritMultiplier = 3,
				Damage = { Impact = 200 },
				FireRate = 0.833,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotType = "Projectile",
				StatusChance = 0.5,
				Trigger = "Semi-Auto"
			},
			{
				AttackIndex = 4,
				AttackName = "Charged Shot Explosion",
				AttackParentIndex = 3,
				CritChance = 0.4,
				CritMultiplier = 3,
				Damage = { Blast = 2400, Impact = 1200, Puncture = 1600, Slash = 2000 },
				Falloff = { EndRange = 12, Reduction = 0.6, StartRange = 0 },
				FireRate = 0.833,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 12,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.5,
				Trigger = "Semi-Auto"
			}
		},
		Class = "Launcher",
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Kills with Primary Fire charge up Alternate Fire, which shoots a bouncing projectile that explodes after traveling 14m" },
		_RetiredDisposition = 1,
		Family = "Morgha",
		GripType = "",
		Image = "Morgha.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ThanoTechGrenadeLaunch/ThanoTechGrenadeLauncher",
		Introduced = "29.5",
		Link = "Morgha",
		Magazine = 100,
		Mastery = 15,
		MaxRank = 30,
		Name = "Morgha (Atmosphere)",
		Polarities = { "Madurai" },
		Reload = 3,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Tradable = 4,
		Traits = { "Entrati" },
		Trigger = "Auto-Burst",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	Morgha = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Auto-Burst",
				BurstCount = 2,
				BurstDelay = 0,
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = {
					Impact = 32,
				},
				FireRate = 3,
				IsSilent = false,
				MaxSpread = 20,
				MinSpread = 10,
				Multishot = 1,
				PunchThrough = 0,
				ShotType = "Projectile",
				ShotSpeed= 160,
				StatusChance = 0.28,
			},
			{
				AttackIndex = 2,
				AttackName = "Auto Burst Explosion",
				AttackParentIndex = 1,
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = {
					Blast = 164,
				},
				Falloff = {
					EndRange = 3,
					Reduction = 0.3,
					StartRange = 0,
				},
				FireRate = 3,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 3,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.28,
			},
			{
				AltFireCharges = { Kills = 5 },
				AmmoCost = 0,
				AttackIndex = 3,
				AttackName = "Charged Shot",
				CritChance = 0.4,
				CritMultiplier = 3,
				Damage = {
					Impact = 100,
				},
				FireRate = 0.833,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotType = "Projectile",
				StatusChance = 0.5,
				Trigger = "Semi-Auto",
			},
			{
				AttackIndex = 4,
				AttackName = "Charged Shot Explosion",
				AttackParentIndex = 3,
				CritChance = 0.4,
				CritMultiplier = 3,
				Damage = {
					Blast = 1200,
					Impact = 600,
					Puncture = 800,
					Slash = 1000,
				},
				Falloff = {
					EndRange = 20,
					Reduction = 0.6,
					StartRange = 0,
				},
				FireRate = 0.833,
				IsSilent = false,
				Multishot = 1,
				PunchThrough = 0,
				Range = 20,
				SelfStagger = true,
				ShotType = "AoE",
				StatusChance = 0.5,
				Trigger = "Semi-Auto",
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		UniqueTrait = { Description = "Kills with Primary Fire charge up Alternate Fire, which shoots a bouncing projectile that explodes after traveling 14m" },
		_RetiredDisposition = 1,
		Family = "Morgha",
		GripType = "",
		Image = "Morgha.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ThanoTechGrenadeLaunch/ThanoTechGrenadeLauncher",
		Introduced = "29.5",
		Link = "Morgha",
		Magazine = 100,
		Mastery = 15,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Morgha",
		Polarities = {
			"Madurai",
		},
		Reload = 3,
		ReloadDelay = 1,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 4,
		Traits = {
			"Entrati",
		},
		Trigger = "Auto-Burst",
		_TooltipAttackDisplay = 2,
	},
	["Phaedra (Atmosphere)"] = {
		AmmoMax = 960,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.14,
				CritMultiplier = 2,
				Damage = { Impact = 29, Puncture = 75.4, Slash = 11.6 },
				FireRate = 18.75,
				IsSilent = false,
				MaxSpread = 7,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 1.2,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.3
			}
		},
		Class = "Rifle",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.25,
		Family = "Phaedra",
		GripType = "",
		Image = "Phaedra.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchLongRifle/ArchLongRifle",
		Introduced = "24.2",
		Link = "Phaedra",
		Magazine = 240,
		Mastery = 3,
		MaxRank = 30,
		Name = "Phaedra (Atmosphere)",
		Polarities = { "Madurai" },
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Spool = 11,
		SpoolStartFireRate = 0.5,
		Traits = { "Tenno" },
		Trigger = "Auto-Spool",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	Phaedra = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.14,
				CritMultiplier = 2,
				Damage = {
					Impact = 14,
					Puncture = 36.4,
					Slash = 5.6,
				},
				Falloff = {
					EndRange = 3000,
					Reduction = 0.6786,
					StartRange = 1500,
				},
				FireRate = 18.75,
				IsSilent = false,
				MaxSpread = 7,
				MinSpread = 1,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 220,
				ShotType = "Projectile",
				StatusChance = 0.3,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.25,
		Family = "Phaedra",
		GripType = "",
		Image = "Phaedra.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchLongRifle/ArchLongRifle",
		Introduced = "17.5",
		Link = "Phaedra",
		Magazine = 240,
		Mastery = 3,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Phaedra",
		Polarities = {
			"Madurai",
		},
		Reload = 5.05,
		ReloadDelay = 0.25,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Spool = 11,
		SpoolStartFireRate = 0.5,
		Traits = {
			"Tenno",
		},
		Trigger = "Auto-Spool",
		_TooltipAttackDisplay = 1,
	},
	["Prisma Dual Decurions (Atmosphere)"] = {
		AmmoMax = 512,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = { Impact = 99, Puncture = 60.5, Slash = 60.5 },
				FireRate = 12.5,
				IsSilent = false,
				MaxSpread = 0,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 1.2,
				Range = 300,
				ShotType = "Hit-Scan",
				StatusChance = 0.24
			}
		},
		Class = "Dual Pistols",
		CodexSecret = true,
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.25,
		Family = "Dual Decurion",
		GripType = "DUAL_GUN_GUN",
		Image = "PrismaDualDecurions.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchwingHeavyPistols/Prisma/PrismaArchHeavyPistols",
		Introduced = "29.5.8",
		Link = "Prisma Dual Decurions",
		Magazine = 64,
		Mastery = 1,
		MaxRank = 30,
		Name = "Prisma Dual Decurions (Atmosphere)",
		Polarities = { "Madurai", "Madurai" },
		Reload = 1.4,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Prisma", "Baro" },
		Trigger = "Auto",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1
	},
	['Prisma Dual Decurions'] = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.3,
				CritMultiplier = 2.2,
				Damage = {
					Impact = 49.5,
					Puncture = 30.25,
					Slash = 30.25,
				},
				Falloff = {
					EndRange = 3000,
					Reduction = 0.5,
					StartRange = 1500,
				},
				FireRate = 12.5,
				IsSilent = false,
				MaxSpread = 12,
				MinSpread = 0.5,
				Multishot = 1,
				PunchThrough = 1.2,
				ShotSpeed = 300,
				ShotType = "Projectile",
				StatusChance = 0.24,
			},
		},
		Class = "Archgun",
		CodexSecret = true,
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.25,
		Family = "Dual Decurion",
		GripType = "DUAL_GUN_GUN",
		Image = "PrismaDualDecurions.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/ArchwingHeavyPistols/Prisma/PrismaArchHeavyPistols",
		Introduced = "29.5.8",
		Link = "Prisma Dual Decurions",
		Magazine = 64,
		Mastery = 1,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Prisma Dual Decurions",
		Polarities = {
			"Madurai",
			"Madurai",
		},
		Reload = 1.53,
		ReloadDelay = 0.25,
		ReloadRate = 50,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Tradable = 1,
		Traits = {
			"Prisma",
			"Baro",
		},
		Trigger = "Auto",
		_TooltipAttackDisplay = 1,
	},
	["Velocitus (Atmosphere)"] = {
		AmmoMax = 60,
		AmmoPickup = 1000,
		AmmoType = "Heavy",
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Uncharged Shot",
				CritChance = 0.3,
				CritMultiplier = 2,
				Damage = { Impact = 300, Magnetic = 300, Puncture = 300, Slash = 300 },
				FireRate = 5,
				IsSilent = false,
				MaxSpread = 7,
				MinSpread = 0,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 5,
				ShotSpeed = 125,
				ShotType = "Projectile",
				StatusChance = 0.25
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Charged Shot",
				ChargeTime = 1,
				CritChance = 0.6,
				CritMultiplier = 3.6,
				Damage = { Impact = 800, Magnetic = 800, Puncture = 800, Slash = 800 },
				FireRate = 5,
				ForcedProcs = { "Impact" },
				IsSilent = false,
				Multiplicative = { "ConditionOverload" },
				Multishot = 1,
				PunchThrough = 5,
				ShotSpeed = 125,
				ShotType = "Projectile",
				StatusChance = 0.25
			}
		},
		Class = "Rifle",
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Velocitus",
		GripType = "",
		Image = "Velocitus.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/Railgun/ArchRailgun",
		Introduced = "24.2",
		Link = "Velocitus",
		Magazine = 10,
		Mastery = 0,
		MaxRank = 30,
		Name = "Velocitus (Atmosphere)",
		Reload = 2,
		SellPrice = 5000,
		Slot = "Archgun (Atmosphere)",
		Traits = { "Tenno" },
		Trigger = "Charge",
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 2
	},
	Velocitus = {
		Attacks = {
			{
				AmmoCost = 1,
				AttackIndex = 1,
				AttackName = "Uncharged Shot",
				BodyPunchThrough = true,
				CritChance = 0.3,
				CritMultiplier = 2,
				Damage = {
					Impact = 150,
					Magnetic = 150,
					Puncture = 150,
					Slash = 150,
				},
				FireRate = 5,
				IsSilent = false,
				Lifetime = 3,
				MaxSpread = 7,
				MinSpread = 0,
				Multishot = 1,
				PunchThrough = 0,
				ShotSpeed = 500,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
			{
				AmmoCost = 1,
				AttackIndex = 2,
				AttackName = "Charged Shot",
				BodyPunchThrough = true,
				ChargeTime = 1,
				CritChance = 0.6,
				CritMultiplier = 3.6,
				Damage = {
					Impact = 400,
					Magnetic = 400,
					Puncture = 400,
					Slash = 400,
				},
				FireRate = 5,
				IsSilent = false,
				Lifetime = 3,
				Multishot = 1,
				PunchThrough = 5,
				ShotSpeed = 500,
				ShotType = "Projectile",
				StatusChance = 0.25,
			},
		},
		Class = "Archgun",
		CompatibilityTags = { "BATTERY" },
		Conclave = false,
		Disposition = 1.2,
		_RetiredDisposition = 1.1,
		Family = "Velocitus",
		GripType = "",
		Image = "Velocitus.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Primary/Railgun/ArchRailgun",
		Introduced = "15.2",
		Link = "Velocitus",
		Magazine = 10,
		Mastery = 0,
		MaxRank = 30,
		AmmoMax = 0,
		Name = "Velocitus",
		Reload = 1.4,
		ReloadDelay = 1,
		ReloadRate = 25,
		ReloadStyle = "Regenerate",
		SellPrice = 5000,
		Slot = "Archgun",
		Traits = {
			"Tenno",
		},
		Trigger = "Charge",
		_TooltipAttackDisplay = 2,
	},
	----------------------------------Archmelee------------------------------------
	Agkuza = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.05,
				CritMultiplier = 1.5,
				Damage = {
					Impact = 65.4,
					Puncture = 305.2,
					Slash = 65.4,
				},
				FireRate = 1,
				IsSilent = true,
				StatusChance = 0.15,
			},
		},
		Class = "Archmelee",
		Conclave = false,
		Family = "Agkuza",
		GripType = "MELEE_ONE_HAND",
		Image = "Agkuza.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/ArchSwordHook/ArchHookSwordWeapon",
		Introduced = "Specters of the Rail 0.0",
		Link = "Agkuza",
		Mastery = 3,
		MaxRank = 30,
		MeleeRange = 142.5,
		Name = "Agkuza",
		Polarities = { "Vazarin" },
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Tenno",
		},
		_TooltipAttackDisplay = 1,
	},
	Centaur = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.25,
				CritMultiplier = 2,
				Damage = {
					Impact = 37.6,
					Puncture = 75.2,
					Slash = 263.2,
				},
				FireRate = 1.08,
				IsSilent = true,
				StatusChance = 0.2,
			},
		},
		Class = "Archmelee",
		Conclave = false,
		Family = "Centaur",
		GripType = "MELEE_ONE_HAND",
		Image = "Centaur.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/Archswordandshield/ArchSwordShield",
		Introduced = "15.7.2",
		Link = "Centaur",
		Mastery = 8,
		MaxRank = 30,
		MeleeRange = 142.5,
		Name = "Centaur",
		Polarities = {
			"Madurai",
		},
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Tenno",
		},
		_TooltipAttackDisplay = 1,
	},
	Ironbride = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.45,
				CritMultiplier = 3,
				Damage = {
					Impact = 225,
					Puncture = 225,
					Slash = 1050,
				},
				FireRate = 0.833,
				IsSilent = true,
				StatusChance = 0.15,
			},
		},
		BlockAngle = 90,
		Class = "Exalted Weapon",
		ComboDur = 5,
		Conclave = false,
		FollowThrough = 0.7,
		GripType = "MELEE_ONE_HAND",
		HeavyAttack = 1500,
		HeavyRadialDmg = 300,
		HeavySlamAttack = 300,
		HeavySlamRadius = 12,
		Image = "Ironbride.png",
		InternalName = "/Lotus/Types/Enemies/Orokin/Entrati/EntratiTech/NechroTech/AbilitySword/NechroTechSwordWeapon",
		Introduced = "29.5",
		Link = "Ironbride",
		MeleeRange = 3,
		MaxRank = 30,
		Name = "Ironbride",
		Polarities = {
			"Vazarin",
		},
		SlamAttack = 600,
		SlamRadius = 10,
		SlideAttack = 600,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Entrati",
		},
		Users = {
			"Bonewidow",
		},
		WindUp = 0.7,
		_IgnoreInMasteryCount = true,
		_TooltipAttackDisplay = 1,
	},
	Kaszas = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.15,
				CritMultiplier = 2,
				Damage = {
					Impact = 19.7,
					Puncture = 313.6,
					Slash = 58.7,
				},
				FireRate = 1,
				IsSilent = true,
				StatusChance = 0.2,
			},
		},
		Class = "Archmelee",
		Conclave = false,
		Family = "Kaszas",
		GripType = "MELEE_ONE_HAND",
		Image = "Kaszas.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/ArchScythe/ArchScythe",
		Introduced = "17.5",
		Link = "Kaszas",
		Mastery = 4,
		MaxRank = 30,
		MeleeRange = 142.5,
		Name = "Kaszas",
		Polarities = {
			"Vazarin",
		},
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Tenno",
		},
		_TooltipAttackDisplay = 1,
	},
	Knux = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.13,
				CritMultiplier = 2,
				Damage = {
					Impact = 400.5,
					Puncture = 22.25,
					Slash = 22.25,
				},
				FireRate = 1,
				IsSilent = true,
				StatusChance = 0.3,
			},
		},
		Class = "Archmelee",
		Conclave = false,
		Family = "Knux",
		GripType = "MELEE_ONE_HAND",
		Image = "Knux.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/GrnArchHand/GrnArchHandWeapon",
		Introduced = "17.2",
		Link = "Knux",
		Mastery = 7,
		MaxRank = 30,
		MeleeRange = 142.5,
		Name = "Knux",
		Polarities = {
			"Vazarin",
		},
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Grineer",
		},
		Users = {
			"Tyl Regor",
		},
		_TooltipAttackDisplay = 1,
	},
	Onorix = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.15,
				CritMultiplier = 1.25,
				Damage = {
					Impact = 123.6,
					Puncture = 82.4,
					Slash = 206,
				},
				FireRate = 1,
				IsSilent = true,
				StatusChance = 0.05,
			},
		},
		Class = "Archmelee",
		Conclave = false,
		Family = "Onorix",
		GripType = "MELEE_ONE_HAND",
		Image = "Onorix.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/Archaxe/ArchAxeWeapon",
		Introduced = "15.0",
		Link = "Onorix",
		Mastery = 1,
		MaxRank = 30,
		MeleeRange = 142.5,
		Name = "Onorix",
		Polarities = {
			"Madurai",
		},
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Tenno",
		},
		_TooltipAttackDisplay = 1,
	},
	['Prisma Veritux'] = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.3,
				CritMultiplier = 2,
				Damage = {
					Impact = 59.1,
					Puncture = 59.1,
					Slash = 275.8,
				},
				FireRate = 1,
				IsSilent = true,
				StatusChance = 0.2,
			},
		},
		Class = "Archmelee",
		CodexSecret = true,
		Conclave = false,
		Family = "Veritux",
		GripType = "MELEE_ONE_HAND",
		Image = "PrismaVeritux.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/VoidTraderArchsword/VTArchSwordWeapon",
		Introduced = "15.13.3",
		Link = "Prisma Veritux",
		Mastery = 8,
		MaxRank = 30,
		MeleeRange = 143,
		Name = "Prisma Veritux",
		Polarities = {
			"Vazarin",
		},
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Tradable = 1,
		Traits = {
			"Tenno",
			"Prisma",
		},
		_TooltipAttackDisplay = 1,
	},
	Rathbone = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.2,
				CritMultiplier = 2,
				Damage = {
					Impact = 360,
					Puncture = 67.5,
					Slash = 22.5,
				},
				FireRate = 0.917,
				IsSilent = true,
				StatusChance = 0.12,
			},
		},
		Class = "Archmelee",
		Conclave = false,
		Family = "Rathbone",
		GripType = "MELEE_ONE_HAND",
		Image = "Rathbone.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/ArchHammer/ArchHammer",
		Introduced = "15.2",
		Link = "Rathbone",
		Mastery = 6,
		MaxRank = 30,
		MeleeRange = 142,
		Name = "Rathbone",
		Polarities = {
			"Madurai",
		},
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Tenno",
		},
		_TooltipAttackDisplay = 1,
	},
	Veritux = {
		Attacks = {
			{
				AttackIndex = 1,
				AttackName = "Normal Attack",
				CritChance = 0.05,
				CritMultiplier = 1.5,
				Damage = {
					Impact = 70.5,
					Puncture = 70.5,
					Slash = 329,
				},
				FireRate = 0.833,
				IsSilent = true,
				StatusChance = 0.1,
			},
		},
		Class = "Archmelee",
		Conclave = false,
		Family = "Veritux",
		GripType = "MELEE_ONE_HAND",
		Image = "Veritux.png",
		InternalName = "/Lotus/Weapons/Tenno/Archwing/Melee/Archsword/ArchSwordWeapon",
		Introduced = "15.0",
		Link = "Veritux",
		Mastery = 0,
		MaxRank = 30,
		MeleeRange = 143,
		Name = "Veritux",
		Polarities = {
			"Vazarin",
		},
		SellPrice = 5000,
		Slot = "Archmelee",
		SweepRadius = 0.5,
		Traits = {
			"Tenno",
		},
		_TooltipAttackDisplay = 1,
	},
}
```

