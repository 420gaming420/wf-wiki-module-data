---
title: "Module:Decrees/data"
wiki_url: "https://wiki.warframe.com/w/Module/Decrees/data"
wiki_timestamp: "2026-12-26T19:36:50Z"
---

[![](/images/thumb/Photo-4.png/60px-Photo-4.png?13cbd)](/w/Lotus "Lotus")

*"It's taking longer than I calculated."*

**This page is actively being worked on** and may not be completely correct. Please assist in making this page accurate by [adding more info](https://wiki.warframe.com/w/Module:Decrees/data?action=edit). For guidance on performing research, see [WARFRAME Wiki:Research](/w/WARFRAME_Wiki:Research "WARFRAME Wiki:Research").

Database for [Decrees](/w/Decree "Decree").

## Decree Entry Schema

[[edit](/w/Module:Decrees/data/doc?action=edit&section=T-1 "Edit Section using Source Editor:
Decree Entry Schema")]

## Decree Data

[[edit](/w/Module:Decrees/data/doc?action=edit&section=T-2 "Edit Section using Source Editor:
Decree Data")]

---

```lua
return {
	["Assassin's Rush"] = {
		--BaseWeight = ,
		Description = "On kill, gain 50% parkour speed for 7 seconds.",
		Icon = "DecreeAssassin'sRush.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/ParkourSpeedBoostOnKill",
		MaxStacks = 1,
		Name = "Assassin's Rush",
		Link = "Assassin's Rush",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Baneful Harmony"] = {
		--BaseWeight = ,
		Description = "Inflicting Cold or Toxin status effects also inflicts Viral status.",
		Icon = "DecreeBanefulHarmony.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ViralOnColdAndToxinProc",
		MaxStacks = 1,
		Name = "Baneful Harmony",
		Link = "Baneful Harmony",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Between the Eyes"] = {
		--BaseWeight = ,
		Description = "On headshot, gain +150% damage for 3 seconds.",
		Icon = "DecreeBetweenTheEyes.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/BonusDamageOnHeadshot",
		MaxStacks = 3,
		Name = "Between the Eyes",
		Link = "Between the Eyes",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Blazing Bombardment"] = {
		--BaseWeight = ,
		Description = "Every fifth shot that hits its target launches a homing fireball at a nearby enemy, dealing 240% Heat Damage and Status.",
		Icon = "DecreeBlazingBombardment.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/StackOnShotFireballUnleash",
		MaxStacks = 3,
		Name = "Blazing Bombardment",
		Link = "Blazing Bombardment",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Bombastine's Malice"] = {
		--BaseWeight = ,
		Description = "On Headshot, 30% chance for enemies near the target will be inflicted with 150% Toxin.",
		Icon = "DecreeBombastine'sMalice.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ToxinSpreadOnHeadshot",
		MaxStacks = 5,
		Name = "Bombastine's Malice",
		Link = "Bombastine's Malice",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Bounce Back"] = {
		--BaseWeight = ,
		Description = "On Warframe Ability cast, refund 25% of Energy spent. On Drifter Ability cast, the Transference bar fills 30% more for 6 seconds.",
		Icon = "DecreeBounceBack.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/EnergyRegenOnAbilityCast",
		MaxStacks = 1,
		Name = "Bounce Back",
		Link = "Bounce Back",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Bountiful Harvest"] = {
		--BaseWeight = ,
		Description = "Double drops from crates and plants.",
		Icon = "DecreeBountifulHarvest.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/DecoDropIncrease",
		MaxStacks = 1,
		Name = "Bountiful Harvest",
		Link = "Bountiful Harvest",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Brimon's Nerve"] = {
		--BaseWeight = ,
		Description = "Finishers grant +200% Ability Strength to your next Power Strike or Warframe Ability.",
		Icon = "DecreeBrimon'sNerve.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AbilityStrengthOnFinisher",
		MaxStacks = 1,
		Name = "Brimon's Nerve",
		Link = "Brimon's Nerve",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Churlish Chatter"] = {
		--BaseWeight = ,
		Description = "Sacrifice weapon accuracy for +150% Multishot.",
		Icon = "DecreeChurlishChatter.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedAccuracyForMultishot",
		MaxStacks = 1,
		Name = "Churlish Chatter",
		Link = "Churlish Chatter",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Cloak and Dagger"] = {
		--BaseWeight = ,
		Description = "Your weapons deal an extra hit with 100% Slash Damage and Status, but 100 Slash Damage with Status are self inflicted when you attack.",
		Icon = "DecreeCloakandDagger.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedSlashBonusForSlashSelf",
		MaxStacks = 1,
		Name = "Cloak and Dagger",
		Link = "Cloak and Dagger",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Close Contagion"] = {
		BaseWeight = 10,
		Description = "Foes inflicted with Status Effects have a 50% chance to spread that Status to enemies within 10m.",
		Icon = "DecreeCloseContagion.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/SpreadStatusOnStatusProc",
		MaxStacks = 1,
		Name = "Close Contagion",
		Link = "Close Contagion",
		Rarity = "Rare",
		Tags = "" 
	},
	["Consuming Rage"] = {
		--BaseWeight = ,
		Description = "Heavy Attacks and Power Strikes consume 10% of Energy or Transference Bar, but gain +300% Damage.",
		Icon = "DecreeConsumingRage.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedEnergyCostForHeavyMeleeDamage",
		MaxStacks = 1,
		Name = "Consuming Rage",
		Link = "Consuming Rage",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Corrosive Grit"] = {
		--BaseWeight = ,
		Description = "Each stack of Corrosion grants 180 Armor, up to 5x, for 12 seconds.",
		Icon = "DecreeCorrosiveGrit.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/ArmorOnCorrosiveProc",
		MaxStacks = 3,
		Name = "Corrosive Grit",
		Link = "Corrosive Grit",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Critical Frost"] = {
		--BaseWeight = ,
		Description = "Critical Hits deal an extra hit with 200% Cold Damage with Status.",
		Icon = "DecreeCriticalFrost.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ColdOnCritical",
		MaxStacks = 5,
		Name = "Critical Frost",
		Link = "Critical Frost",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Critical Roll"] = {
		--BaseWeight = ,
		Description = "After rolling, increase Critical Damage by +120% for 4 seconds.",
		Icon = "DecreeCriticalRoll.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/CriticalDamageMultiplierOnRoll",
		MaxStacks = 3,
		Name = "Critical Roll",
		Link = "Critical Roll",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Deadly Momentum"] = {
		--BaseWeight = ,
		Description = "Every second you are moving, gain 5/10/15% damage. Stacks up to 150%. Stacks steadily decay when you are stationary.",
		Icon = "DecreeDeadlyMomentum.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ChargeDamageWhileMoving",
		MaxStacks = 3,
		Name = "Deadly Momentum",
		Link = "Deadly Momentum",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Dominus Temper"] = {
		--BaseWeight = ,
		Description = "Sacrifice -50% Maximum Health to increase damage by +10% for every 100 Health remaining.",
		Icon = "DecreeDominusTemper.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedMaxHpForBonusDamage",
		MaxStacks = 1,
		Name = "Dominus Temper",
		Link = "Dominus Temper",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Dueler's Outburst"] = {
		--BaseWeight = ,
		Description = "On Critical Hit, gain +90% melee attack speed for 3 seconds.",
		Icon = "DecreeDueler'sOutburst.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/MeleeSpeedBuffOnCritical",
		MaxStacks = 3,
		Name = "Dueler's Outburst",
		Link = "Dueler's Outburst",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Duelist's Advantage"] = {
		BaseWeight = 10,
		Description = "Your first shot after reloading deals +400% damage.",
		Icon = "DecreeDuelist'sAdvantage.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/BonusDamageOnReload",
		MaxStacks = 3,
		Name = "Duelist's Advantage",
		Link = "Duelist's Advantage",
		Rarity = "Uncommon",
		Tags = "Reload, Ranged" 
	},
	["Envious Economy"] = {
		BaseWeight = 10,
		Description = "Casting an Ability grants a 90% chance for the next Ability cast to have no cooldown for Drifter or cost no Energy for a Warframe.",
		Icon = "DecreeEnviousEconomy.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/NoCostCastChanceOnCast",
		MaxStacks = 3,
		Name = "Envious Economy",
		Link = "Envious Economy",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Evasive Tremors"] = {
		BaseWeight = 10,
		Description = "Rolling deals 300 damage to nearby enemies and staggers them. Damage radius doubles for Warframes.",
		Icon = "DecreeEvasiveTremors.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AoeStaggerOnRoll",
		MaxStacks = 5,
		Name = "Evasive Tremors",
		Link = "Evasive Tremors",
		Rarity = "Uncommon",
		Tags = "Rolling" 
	},
	["Fault Finder"] = {
		--BaseWeight = ,
		Description = "Weakpoint kills create a 10m field that deals 20% of the killing blow's damage as Electricity Damage every second for 8 seconds.",
		Icon = "DecreeFaultFinder.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ElectricFieldOnWeakPointKill",
		MaxStacks = 3,
		Name = "Fault Finder",
		Link = "Fault Finder",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Fearsome Bonanza"] = {
		BaseWeight = 10,
		Description = "Gain +100% Damage for every enemy affected by Status within 20m.",
		Icon = "DecreeFearsomeBonanza.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/BonusDamagePerNearbyEnemyWithStatus",
		MaxStacks = 5,
		Name = "Fearsome Bonanza",
		Link = "Fearsome Bonanza",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Fleet-footed"] = {
		BaseWeight = 10,
		Description = "Every Decree collected increases movement speed by 10%.",
		Icon = "DecreeFleet-Footed.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/MoveSpeedPerBoon",
		MaxStacks = 1,
		Name = "Fleet-footed",
		Link = "Fleet-footed",
		Rarity = "Uncommon",
		Tags = "BoonStack" 
	},
	["Fortified Will"] = {
		--BaseWeight = ,
		Description = "Every 50 Armor grants 15% Ability Strength and Power Strike damage.",
		Icon = "DecreeFortifiedWill.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AbilityStrengthPerArmor",
		MaxStacks = 3,
		Name = "Fortified Will",
		Link = "Fortified Will",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Fragile Vanity"] = {
		--BaseWeight = ,
		Description = "Sacrifice -50% Armor to increase the base damage of your shots by 1 for every 20 Armor remaining.",
		Icon = "DecreeFragileVanity.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedArmorForShotDamage",
		MaxStacks = 1,
		Name = "Fragile Vanity",
		Link = "Fragile Vanity",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Good Governance"] = {
		--BaseWeight = ,
		Description = "Sacrifice x0.5 from your Critical Chance to gain x3 to your squad's Critical Damage.",
		Icon = "DecreeGoodGovernance.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedSquadCritDamageForSelfCritChance",
		MaxStacks = 1,
		Name = "Good Governance",
		Link = "Good Governance",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Greedy Heal"] = {
		BaseWeight = 10,
		Description = "Killing enemies restores 50% Health.",
		Icon = "DecreeGreedyHeal.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/HealOnKill",
		MaxStacks = 5,
		Name = "Greedy Heal",
		Link = "Greedy Heal",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Grim Armory"] = {
		--BaseWeight = ,
		Description = "On kill: 30% chance to refill the ammo for whatever weapon you have equipped.",
		Icon = "DecreeGrimArmory.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/ReloadOnKill",
		MaxStacks = 3,
		Name = "Grim Armory",
		Link = "Grim Armory",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Hammer of Retribution"] = {
		BaseWeight = 10,
		Description = "Ground Slam or Power Strike boost Attack Speed by +75% for 5 seconds.",
		Icon = "DecreeHammerOfRetribution.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AttackSpeedOnGroundSlam",
		MaxStacks = 3,
		Name = "Hammer of Retribution",
		Link = "Hammer of Retribution",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Inner Absorption"] = {
		--BaseWeight = ,
		Description = "Sacrifice x0.5 from your Weapon Damage to increase your Ability Strength and Power Strike Damage by 600%.",
		Icon = "DecreeInnerAbsorption.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedAbilityStrikeDamageForWeaponDamage",
		MaxStacks = 1,
		Name = "Inner Absorption",
		Link = "Inner Absorption",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Irresistible Bombardment"] = {
		BaseWeight = 10,
		Description = "Each shot briefly increases fire rate by +30% cumulatively.",
		Icon = "DecreeIrresistibleBombardment.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/FireRateOnFire",
		MaxStacks = 3,
		Name = "Irresistible Bombardment",
		Link = "Irresistible Bombardment",
		Rarity = "Uncommon",
		Tags = "Ranged" 
	},
	["Kexat's Pounce"] = {
		--BaseWeight = ,
		Description = "Jump higher. Gain +180% damage while airborne. Effect wears off 2s after landing.",
		Icon = "DecreeKexat'sPounce.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/JumpHeightAndAirborneDamage",
		MaxStacks = 3,
		Name = "Kexat's Pounce",
		Link = "Kexat's Pounce",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Killer's Confidence"] = {
		--BaseWeight = ,
		Description = "On melee kill, gain 120 Overguard. Overguard boost doubles for Warframes.",
		Icon = "DecreeKiller'sConfidence.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/OverguardOnMeleeKill",
		MaxStacks = 3,
		Name = "Killer's Confidence",
		Link = "Killer's Confidence",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["King's Collateral"] = {
		--BaseWeight = ,
		Description = "Take 50% more damage for a 200% chance to receive Rare Decrees.",
		Icon = "DecreeKing'sCollateral.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedMoreDamageTakenForLuckyDecrees",
		MaxStacks = 1,
		Name = "King's Collateral",
		Link = "King's Collateral",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Lodun's Rage"] = {
		BaseWeight = 10,
		Description = "Deal 50 Heat Damage per second to nearby enemies with 15% Status Chance. Enemies struck suffer +50% Heat Damage for 3 seconds.",
		Icon = "DecreeLodun'sRage.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/FireAura",
		MaxStacks = 5,
		Name = "Lodun's Rage",
		Link = "Lodun's Rage",
		Rarity = "Uncommon",
		Tags = "Aura, Status" 
	},
	["Luscinia's Suffering"] = {
		BaseWeight = 10,
		Description = "Nearby enemies are affected by Cold Status, slowing them.",
		Icon = "DecreeLuscinia'sSuffering.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/SlowAura",
		MaxStacks = 1,
		Name = "Luscinia's Suffering",
		Link = "Luscinia's Suffering",
		Rarity = "Uncommon",
		Tags = "Aura, Status" 
	},
	["Majestic Strike"] = {
		BaseWeight = 10,
		Description = "Melee attacks hit twice.",
		Icon = "DecreeMajesticStrike.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/MeleeAttackDoubleStrike",
		MaxStacks = 1,
		Name = "Majestic Strike",
		Link = "Majestic Strike",
		Rarity = "Rare",
		Tags = "Melee" 
	},
	["Marauder's Nerve"] = {
		--BaseWeight = ,
		Description = "Reduce incoming damage by 3% per Decree up to 75%.",
		Icon = "DecreeMarauder'sNerve.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/DamageReductionPerBoon",
		MaxStacks = 1,
		Name = "Marauder's Nerve",
		Link = "Marauder's Nerve",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Mercurial Bent"] = {
		--BaseWeight = ,
		Description = "-50% Status Duration, +200% Status Chance",
		Icon = "DecreeMercurialBent.png",
		InternalName = "/Lotus/Upgrades/Boons/Corrupted/CorruptedStatusDurationForStatusChance",
		MaxStacks = 1,
		Name = "Mercurial Bent",
		Link = "Mercurial Bent",
		Rarity = "Corrupt",
		--Tags = "" 
	},
	["Molten Mettle"] = {
		--BaseWeight = ,
		Description = "On Finishers, deal 60% of enemy's maximum Health as a Heat Damage 10m around the target.",
		Icon = "DecreeMoltenMettle.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AreaHeatDamageOnFinisher",
		MaxStacks = 3,
		Name = "Molten Mettle",
		Link = "Molten Mettle",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Morale Boost"] = {
		BaseWeight = 10,
		Description = "With full Health, Warframes regenerate 5 Energy per second and Drifter's Transference bar fills 20% more.",
		Icon = "DecreeMoraleBoost.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/EnergyRegenWhenFullHealth",
		MaxStacks = 1,
		Name = "Morale Boost",
		Link = "Morale Boost",
		Rarity = "Uncommon",
		Tags = "Regen" 
	},
	["Nimble Gunner"] = {
		--BaseWeight = ,
		Description = "Rolling grants 75% Ammo Efficiency for 4 seconds.",
		Icon = "DecreeNimbleGunner.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AmmoEfficiencyOnRoll",
		MaxStacks = 3,
		Name = "Nimble Gunner",
		Link = "Nimble Gunner",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Nourishing Terror"] = {
		BaseWeight = 10,
		Description = "Inflicting a Status Effect restores 100 Health.",
		Icon = "DecreeNourishingTerror.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/HealOnStatusProc",
		MaxStacks = 5,
		Name = "Nourishing Terror",
		Link = "Nourishing Terror",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Paragrimm's Wisdom"] = {
		--BaseWeight = ,
		Description = "Gain +3 Decree Rerolls.",
		Icon = "DecreeParagrimm'sWisdom.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/DecreeRerollIncrease",
		MaxStacks = 1,
		Name = "Paragrimm's Wisdom",
		Link = "Paragrimm's Wisdom",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Persistent Attrition"] = {
		--BaseWeight = ,
		Description = "The target becomes 10% more vulnerable to damage with each shot.",
		Icon = "DecreePersistentAttrition.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ArmorShred",
		MaxStacks = 1,
		Name = "Persistent Attrition",
		Link = "Persistent Attrition",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Proficient Fighter"] = {
		--BaseWeight = ,
		Description = "Drifter Ability cooldown reduced by 45%. Warframes gain +45% Ability Efficiency.",
		Icon = "DecreeProficientFighter.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AbilityCooldownEfficiency",
		MaxStacks = 3,
		Name = "Proficient Fighter",
		Link = "Proficient Fighter",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Rain of Vitality"] = {
		--BaseWeight = ,
		Description = "Enemies have +60% additional chance to drop Health Orbs. Health Orbs increase Armor by 240 for 10 seconds. Effect triples for Warframes.",
		Icon = "DecreeRainofVitality.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/ArmorOnLifeOrbPickup",
		MaxStacks = 3,
		Name = "Rain of Vitality",
		Link = "Rain of Vitality",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Ranger's Reload"] = {
		BaseWeight = 10,
		Description = "Rolling reloads the equipped weapon.",
		Icon = "DecreeRanger'sReload.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/ReloadOnRoll",
		MaxStacks = 1,
		Name = "Ranger's Reload",
		Link = "Ranger's Reload",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Rising Agony"] = {
		BaseWeight = 10,
		Description = "Critical melee hits grant +150% Critical Damage for 7 seconds.",
		Icon = "DecreeRisingAgony.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/CriticalDamageOnMeleeCritical",
		MaxStacks = 3,
		Name = "Rising Agony",
		Link = "Rising Agony",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Royal Wrath"] = {
		BaseWeight = 10,
		Description = "Each successful melee hit grants cumulative +30% Critical Chance for 3 seconds.",
		Icon = "DecreeRoyalWrath.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/CriticalChanceOnMeleeHit",
		MaxStacks = 3,
		Name = "Royal Wrath",
		Link = "Royal Wrath",
		Rarity = "Uncommon",
		Tags = "" 
	},
	["Salted Wound"] = {
		--BaseWeight = ,
		Description = "Heavy Attacks deal an extra hit with +180% Corrosive Damage and Status.",
		Icon = "DecreeSaltedWound.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/CorrosiveHitOnHeavyMelee",
		MaxStacks = 3,
		Name = "Salted Wound",
		Link = "Salted Wound",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Scornful Cast"] = {
		--BaseWeight = ,
		Description = "Casting an Ability deals 250 Corrosive Damage to nearby enemies and applies 10 Corrosion stacks. Damage radius doubles for Warframes.",
		Icon = "DecreeScornfulCast.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AoeCorrosiveOnCast",
		MaxStacks = 5,
		Name = "Scornful Cast",
		Link = "Scornful Cast",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Serpent's Path"] = {
		--BaseWeight = ,
		Description = "While sliding, deal 240 Toxin Damage to nearby enemies.",
		Icon = "DecreeSerpent'sPath.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ToxicSlide",
		MaxStacks = 3,
		Name = "Serpent's Path",
		Link = "Serpent's Path",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Shattering Frost"] = {
		BaseWeight = 10,
		Description = "Deal +240% damage to enemies affected by Cold Status.",
		Icon = "DecreeShatteringFrost.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/BonusDamageFreezeProc",
		MaxStacks = 3,
		Name = "Shattering Frost",
		Link = "Shattering Frost",
		Rarity = "Uncommon",
		Tags = "Status" 
	},
	["Smoldering Strike"] = {
		BaseWeight = 10,
		Description = "Melee Attacks are imbued with fire, dealing +210% Heat Damage. +20% Status Chance.",
		Icon = "DecreeSmolderingStrike.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/HeatDamageMelee",
		MaxStacks = 3,
		Name = "Smoldering Strike",
		Link = "Smoldering Strike",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Stable Stance"] = {
		--BaseWeight = ,
		Description = "Gains 25% resistance to knockdown for each enemy within 20m.",
		Icon = "DecreeStableStance.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/KnockdownResistancePerNearbyEnemy",
		MaxStacks = 1,
		Name = "Stable Stance",
		Link = "Stable Stance",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Storm Caller"] = {
		--BaseWeight = ,
		Description = "300% Magazine Capacity. Gain 1 Electricity Damage by every bullet reloaded to your weapon.",
		Icon = "DecreeStormCaller.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/MagazineAndElectricDamageOnReload",
		MaxStacks = 3,
		Name = "Storm Caller",
		Link = "Storm Caller",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Sweeping Blow"] = {
		BaseWeight = 10,
		Description = "Melee Heavy Attacks create a shockwave, dealing 180% damage.",
		Icon = "DecreeSweepingBlow.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/HeavyMeleeAttackDamageWave",
		MaxStacks = 3,
		Name = "Sweeping Blow",
		Link = "Sweeping Blow",
		Rarity = "Uncommon",
		Tags = "Status, Melee" 
	},
	["Swooping Miasma"] = {
		--BaseWeight = ,
		Description = "Gain +2 jumps. Jumping slide kicks cause 300 Viral Damage and 5 Viral status effects in an area around hit enemies.",
		Icon = "DecreeSwoopingMiasma.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AoeViralOnJumpKicks",
		MaxStacks = 5,
		Name = "Swooping Miasma",
		Link = "Swooping Miasma",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Sythel's Outburst"] = {
		--BaseWeight = ,
		Description = "Finisher attacks imbue your melee weapons with 180% Electricity Damage for 15 seconds and increase their Range by 4m.",
		Icon = "DecreeSythel's Outburst.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/RangeElectricDamageOnFinisher",
		MaxStacks = 3,
		Name = "Sythel's Outburst",
		Link = "Sythel's Outburst",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Tactical Repositioning"] = {
		BaseWeight = 10,
		Description = "After taking damage, roll immediately to recover 75% of the damage taken.",
		Icon = "DecreeMoraleBoost.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/InvulnDuringRoll",
		MaxStacks = 3,
		Name = "Tactical Repositioning",
		Link = "Tactical Repositioning",
		Rarity = "Uncommon",
		Tags = "Rolling" 
	},
	["Tamm's Fortune"] = {
		--BaseWeight = ,
		Description = "Finisher attacks grant +500 Armor for 10 seconds. Armor boost triples for Warframes.",
		Icon = "DecreeTamm'sFortune.png",
		InternalName = "/Lotus/Upgrades/Boons/Defensive/ArmorOnFinisher",
		MaxStacks = 1,
		Name = "Tamm's Fortune",
		Link = "Tamm's Fortune",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Temporal Acceleration"] = {
		BaseWeight = 10,
		Description = "Casting Abilities boosts movement speed by +150% for 5 seconds.",
		Icon = "DecreeTemporalAcceleration.png",
		InternalName = "/Lotus/Upgrades/Boons/Utility/SpeedBoostOnCast",
		MaxStacks = 3,
		Name = "Temporal Acceleration",
		Link = "Temporal Acceleration",
		Rarity = "Uncommon",
		Tags = "AbilityCast" 
	},
	["Toxic Approach"] = {
		--BaseWeight = ,
		Description = "During combat, leave behind a Toxin cloud every 10 seconds for 5 seconds. Enemies within the cloud suffer 25 Impact and 25 Toxin Damage per second.",
		Icon = "DecreeToxicApproach.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ToxicAreasWhileAlerted",
		MaxStacks = 1,
		Name = "Toxic Approach",
		Link = "Toxic Approach",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Tumbling Frost"] = {
		BaseWeight = 10,
		Description = "Drop a frost explosive when you roll. The explosion deals 250 Cold Damage to nearby enemies and applies 10 Cold Stacks. Explosion radius doubles for Warframes.",
		Icon = "DecreeTumblingFrost.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AoeColdOnRoll",
		MaxStacks = 5,
		Name = "Tumbling Frost",
		Link = "Tumbling Frost",
		Rarity = "Uncommon",
		Tags = "Rolling, Status" 
	},
	["Twofold Torment"] = {
		BaseWeight = 10,
		Description = "Status Effects deal double damage.",
		Icon = "DecreeTwofoldTorment.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/TripleStatusDamage",
		MaxStacks = 1,
		Name = "Twofold Torment",
		Link = "Twofold Torment",
		Rarity = "Rare",
		Tags = "" 
	},
	["Venomous Touch"] = {
		--BaseWeight = ,
		Description = "Every third melee attack deals 300% Toxin Damage with Status.",
		Icon = "DecreeVenomousTouch.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ToxicEmpoweredMeleeAttack",
		MaxStacks = 3,
		Name = "Venomous Touch",
		Link = "Venomous Touch",
		Rarity = "Uncommon",
		--Tags = "" 
	},
	["Vicious Barb"] = {
		BaseWeight = 10,
		Description = "Critical Damage is doubled.",
		Icon = "DecreeViciousBarb.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/DoubleCriticalDamage",
		MaxStacks = 1,
		Name = "Vicious Barb",
		Link = "Vicious Barb",
		Rarity = "Rare",
		Tags = "Critical" 
	},
	["Wyrmling's Aid"] = {
		--BaseWeight = ,
		Description = "Shots deal an extra hit with 200% Corrosive Damage and Status.",
		Icon = "DecreeWyrmling'sAid.png",
		InternalName = "/Lotus/Upgrades/Boons/Offensive/CorrosiveHitOnShot",
		MaxStacks = 5,
		Name = "Wyrmling's Aid",
		Link = "Wyrmling's Aid",
		Rarity = "Uncommon",
		--Tags = "" 
	},
		["/Lotus/Upgrades/Boons/Defensive/HealOnToxinProc"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Defensive/HealOnToxinProc",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Defensive/HealthPerBoon"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Defensive/HealthPerBoon",
		MaxStacks = 1,
		Tags = "BoonStack" 
	},
	["/Lotus/Upgrades/Boons/Defensive/ProjectileImmunityOnReload"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Defensive/ProjectileImmunityOnReload",
		MaxStacks = 1,
		Tags = "Reload" 
	},
	["/Lotus/Upgrades/Boons/Defensive/ShieldRestoreOnMeleeKill"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Defensive/ShieldRestoreOnMeleeKill",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/AbilityStrengthNextCastOnHolster"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AbilityStrengthNextCastOnHolster",
		MaxStacks = 3,
		Tags = "AbilityCast" 
	},
	["/Lotus/Upgrades/Boons/Offensive/AbilityStrengthPerBoon"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AbilityStrengthPerBoon",
		MaxStacks = 1,
		Tags = "BoonStack" 
	},
	["/Lotus/Upgrades/Boons/Offensive/AoeStaggerOnAbility"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AoeStaggerOnAbility",
		MaxStacks = 1,
		Tags = "AbilityCast" 
	},
	["/Lotus/Upgrades/Boons/Offensive/ArmorShred"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ArmorShred",
		MaxStacks = 1,
		Tags = "Ranged" 
	},
	["/Lotus/Upgrades/Boons/Offensive/ArmorStripOnStatusProc"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ArmorStripOnStatusProc",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/BetterCritsInAir"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/BetterCritsInAir",
		MaxStacks = 3,
		Tags = "Glide, Jump, Critical" 
	},
	["/Lotus/Upgrades/Boons/Offensive/BladeAura"] = {
		BaseWeight = 0,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/BladeAura",
		MaxStacks = 3,
		Tags = "Aura, Status" 
	},
	["/Lotus/Upgrades/Boons/Offensive/AreaBlindChanceOnMeleeKill"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/AreaBlindChanceOnMeleeKill",
		MaxStacks = 1,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/BlastOnCritical"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/BlastOnCritical",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/ChargeDamageWhileMoving"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ChargeDamageWhileMoving",
		MaxStacks = 3,
		Tags = "Movement" 
	},
	["/Lotus/Upgrades/Boons/Offensive/ChargeDamageWhileSliding"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ChargeDamageWhileSliding",
		MaxStacks = 3,
		Tags = "Sliding" 
	},
	["/Lotus/Upgrades/Boons/Offensive/DamageBuffOnEximusKill"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/DamageBuffOnEximusKill",
		MaxStacks = 1,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/DamageHeadshotCombo"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/DamageHeadshotCombo",
		MaxStacks = 3,
		Tags = "Ranged" 
	},
	["/Lotus/Upgrades/Boons/Offensive/ElectricEmpoweredMeleeAttack"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ElectricEmpoweredMeleeAttack",
		MaxStacks = 3,
		Tags = "Melee, Status" 
	},
	["/Lotus/Upgrades/Boons/Offensive/ElectricSlide"] = {
		BaseWeight = 0,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/ElectricSlide",
		MaxStacks = 3,
		Tags = "Sliding, Status" 
	},
	["/Lotus/Upgrades/Boons/Offensive/FasterWindupOnGroundSlam"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/FasterWindupOnGroundSlam",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/FireballOnMeleeAttackInAir"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/FireballOnMeleeAttackInAir",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/GasProcOnHeadshot"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/GasProcOnHeadshot",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/GroundSlamHeatDamage"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/GroundSlamHeatDamage",
		MaxStacks = 3,
		Tags = "Melee, Status" 
	},
	["/Lotus/Upgrades/Boons/Offensive/IgnoreArmorWhileSliding"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/IgnoreArmorWhileSliding",
		MaxStacks = 1,
		Tags = "Sliding, Ranged" 
	},
	["/Lotus/Upgrades/Boons/Offensive/MeleeSlamBuffOnCriticalInAir"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/MeleeSlamBuffOnCriticalInAir",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/NextCritMultiplierOnJump"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/NextCritMultiplierOnJump",
		MaxStacks = 3,
		Tags = "Jump, Critical" 
	},
	["/Lotus/Upgrades/Boons/Offensive/PullEnemyOnGroundSlam"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/PullEnemyOnGroundSlam",
		MaxStacks = 1,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/RagdollWaveOnGroundSlam"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/RagdollWaveOnGroundSlam",
		MaxStacks = 1,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/RangedCriticalChanceInAir"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/RangedCriticalChanceInAir",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Offensive/RefillClipOnHeavyMeleeHit"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/RefillClipOnHeavyMeleeHit",
		MaxStacks = 3,
		Tags = "Melee" 
	},
	["/Lotus/Upgrades/Boons/Offensive/SemiAutoFireRateReloadCombo"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/SemiAutoFireRateReloadCombo",
		MaxStacks = 3,
		Tags = "Ranged" 
	},
	["/Lotus/Upgrades/Boons/Offensive/StackOnShotFireballUnleash"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Offensive/StackOnShotFireballUnleash",
		MaxStacks = 3,
		Tags = "Ranged, Status" 
	},
	["/Lotus/Upgrades/Boons/Utility/ArrowProjectileSpeed"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/ArrowProjectileSpeed",
		MaxStacks = 1,
		Tags = "Ranged" 
	},
	["/Lotus/Upgrades/Boons/Utility/EnemyLiftAreasWhileAlerted"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/EnemyLiftAreasWhileAlerted",
		MaxStacks = 1,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Utility/EnergyRegenOnDamageTaken"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/EnergyRegenOnDamageTaken",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Utility/EnergyRegenOnHeadshot"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/EnergyRegenOnHeadshot",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Utility/EnergyRegenOnReload"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/EnergyRegenOnReload",
		MaxStacks = 3,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Utility/GlobalSilencer"] = {
		BaseWeight = 0,
		InternalName = "/Lotus/Upgrades/Boons/Utility/GlobalSilencer",
		MaxStacks = 1,
		Tags = "Stealth, Ranged" 
	},
	["/Lotus/Upgrades/Boons/Utility/RefillClipWhileCrouching"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/RefillClipWhileCrouching",
		MaxStacks = 1,
		Tags = "Crouch, Reload, Ranged" 
	},
	["/Lotus/Upgrades/Boons/Utility/ReloadOnCast"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/ReloadOnCast",
		MaxStacks = 4,
		Tags = "" 
	},
	["/Lotus/Upgrades/Boons/Utility/RestoreDoubleJumpOnKill"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/RestoreDoubleJumpOnKill",
		MaxStacks = 1,
		Tags = "Jump, Glide" 
	},
	["/Lotus/Upgrades/Boons/Utility/SlideSpeedBoostOnSlideKill"] = {
		BaseWeight = 10,
		InternalName = "/Lotus/Upgrades/Boons/Utility/SlideSpeedBoostOnSlideKill",
		MaxStacks = 1,
		Tags = "Sliding" 
	},
}
```

