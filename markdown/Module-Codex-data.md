---
title: "Module:Codex/data"
wiki_url: "https://wiki.warframe.com/w/Module/Codex/data"
wiki_timestamp: "2026-12-19T00:52:50Z"
---

[![](/images/thumb/Photo-4.png/60px-Photo-4.png?13cbd)](/w/Lotus "Lotus")

*"It's taking longer than I calculated."*

**This page is actively being worked on** and may not be completely correct. Please assist in making this page accurate by [adding more info](https://wiki.warframe.com/w/Module:Codex/data?action=edit). For guidance on performing research, see [WARFRAME Wiki:Research](/w/WARFRAME_Wiki:Research "WARFRAME Wiki:Research").

Once [Module:Enemies/data](/w/Module:Enemies/data "Module:Enemies/data") is populated, can probably make this module store a subset of that data for relevant Codex information.
Also include [Synthesis](/w/Synthesis "Synthesis") information.

Database for [Codex](/w/Codex "Codex") entries. There are 2 lists (Enemy and Object) and entries will be displayed in the order found here, so add new ones in the correct place!

## Codex Entry Schema

[[edit](/w/Module:Codex/data/doc?action=edit&section=T-1 "Edit Section using Source Editor:
Codex Entry Schema")]

```lua
		["Codex Entry Name"] = {
			FlipImage = false,
			Image = "ImageName.png",
			Name = "Codex Entry Name",
			Section = "Grineer" 
		},
```

| Key/Column Name | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- |
| `FlipImage` | Boolean | ❌ | Reflect wiki uploaded image across vertical axis to match in-game Codex representation | `true` |
| `Image` | String | ✔️ | Image file name of the item as uploaded to the wiki | `"002-ER.png"` |
| `Name` | String | ✔️ | Name of item | `"002-ER"` |
| `Section` | String | ✔️ | The tab the entry appears on in-game | `"Grineer"` |

## Codex Data

[[edit](/w/Module:Codex/data/doc?action=edit&section=T-2 "Edit Section using Source Editor:
Codex Data")]

---

```lua
local CodexData = {
    Enemy = {
        ["002-ER"] = { 
         	Image = "002-ER.png", 
         	Name = "002-ER", 
         	Section = "Corpus" 
        },
        ["Aerial Commander"] = {
            Image = "EidolonVipPilot.png",
            Name = "Aerial Commander",
            Section = "Grineer"
        },
        ["Aerolyst"] = { 
         	Image = "Aerolyst.png", 
         	Name = "Aerolyst", 
         	Section = "Sentient" 
        },
        ["Akkalak Turret"] = { 
         	Image = "EidolonAutoTurret.png", 
         	Name = "Akkalak Turret", 
         	Section = "Grineer" 
        },
        ["Alad V"] = { 
          	Image = "AladVPortrait_d.png", 
          	Name = "Alad V", 
          	Section = "Corpus" 
        },
        ["Alpine Monitor Sawgaw"] = {
            Image = "SnowBirdUncommon.png",
            Link = "Conservation",
            Name = "Alpine Monitor Sawgaw",
            Section = "Unaffiliated"
        },
        ["Amalgam Alkonost"] = {
            Image = "AmalgamAlkonost.png",
            Name = "Amalgam Alkonost",
            Section = "Corpus" 
        },
        ["Amalgam Alkonost Eximus"] = {
            Image = "AmalgamAlkonost.png",
            Name = "Amalgam Alkonost Eximus",
            Section = "Corpus" 
        },
        ["Amalgam Arca Heqet"] = {
            Image = "AmalgamArcaHeqet.png",
            Name = "Amalgam Arca Heqet",
            Section = "Corpus" 
        },
        ["Amalgam Arca Kucumatz"] = {
            Image = "AmalgamArcaKucumatz.png",
            Name = "Amalgam Arca Kucumatz",
            Section = "Corpus" 
        },
        ["Amalgam Cinder Machinist"] = {
            Image = "AmalgamCinderMachinist.png",
            Name = "Amalgam Cinder Machinist",
            Section = "Corpus" 
        },
        ["Amalgam Heqet"] = {
            Image = "AmalgamHeqet.png",
            Name = "Amalgam Heqet",
            Section = "Corpus" 
        },
        ["Amalgam Heqet Eximus"] = {
            Image = "AmalgamHeqet.png",
            Name = "Amalgam Heqet Eximus",
            Section = "Corpus" 
        },
        ["Amalgam Kucumatz"] = {
            Image = "AmalgamKucumatz.png",
            Name = "Amalgam Kucumatz",
            Section = "Corpus" 
        },
        ["Amalgam Kucumatz Eximus"] = {
            Image = "AmalgamKucumatz.png",
            Name = "Amalgam Kucumatz Eximus",
            Section = "Corpus" 
        },
        ["Amalgam Machinist"] = {
            Image = "AmalgamMachinist.png",
            Name = "Amalgam Machinist",
            Section = "Corpus" 
        },
        ["Amalgam Machinist Eximus"] = {
            Image = "AmalgamMachinist.png",
            Name = "Amalgam Machinist Eximus",
            Section = "Corpus" 
        },
        ["Amalgam Machinist MOA"] = {
            Image = "AmalgamMoa.png",
            Link = "Amalgam MOA",
            Name = "Amalgam MOA",
            Section = "Corpus" 
        },
        ["Amalgam Machinist MOA Eximus"] = {
            Image = "AmalgamMoa.png",
            Link = "Amalgam MOA",
            Name = "Amalgam MOA Eximus",
            Section = "Corpus" 
        },
        ["Amalgam Osprey"] = {
            Image = "AmalgamOsprey.png",
            Name = "Amalgam Osprey",
            Section = "Corpus" 
        },
        ["Amalgam Osprey Eximus"] = {
            Image = "AmalgamOsprey.png",
            Name = "Amalgam Osprey Eximus",
            Section = "Corpus" 
        },
        ["Amalgam Phase Moa"] = {
            Image = "AmalgamPhaseMoa.png",
            Name = "Amalgam Phase Moa",
            Section = "Corpus" 
        },
        ["Amalgam Satyr"] = { 
          	Image = "AmalgamSatyr.png", 
          	Name = "Amalgam Satyr", 
          	Section = "Corpus" 
        },
        ["Amalgam Satyr Eximus"] = { 
         	Image = "AmalgamSatyr.png", 
         	Name = "Amalgam Satyr Eximus", 
         	Section = "Corpus" 
        },
        ["Amalgam Swarm Satyr"] = {
            Image = "AmalgamSwarmSatyr.png",
            Name = "Amalgam Swarm Satyr",
            Section = "Corpus" 
        },
        Ambulas = { 
         	Image = "CodexAmbulas.png", 
         	Name = "Ambulas", 
         	Section = "Corpus" 
        },
        ["Amethyst Nexifera"] = {
            Image = "AmethystNexifera.png",
            Link = "Conservation",
            Name = "Amethyst Nexifera",
            Section = "Unaffiliated" 
        },
        ["Anarch Arcus"] = {
            Image = "AnarchArcus.png",
            Name = "Anarch Arcus",
            Section = "Anarchs"
        },
        ["Anarch Arcus Eximus"] = {
            Image = "AnarchArcus.png",
            Name = "Anarch Arcus Eximus",
            Section = "Anarchs"
        },
        ["Anarch Capsarii"] = {
            Image = "AnarchCapsarii.png",
            Name = "Anarch Capsarii",
            Section = "Anarchs"
        },
        ["Anarch Capsarii Eximus"] = {
            Image = "AnarchCapsarii.png",
            Name = "Anarch Capsarii Eximus",
            Section = "Anarchs"
        },
        ["Anarch Gladius"] = {
            Image = "AnarchGladius.png",
            Name = "Anarch Gladius",
            Section = "Anarchs"
        },
        ["Anarch Gladius Eximus"] = {
            Image = "AnarchGladius.png",
            Name = "Anarch Gladius Eximus",
            Section = "Anarchs"
        },
        ["Anarch Grineer Lancer"] = {
            Image = "AnarchGrineerLancer.png",
            Name = "Anarch Grineer Lancer",
            Section = "Anarchs"
        },
        ["Anarch Grineer Lancer Eximus"] = {
            Image = "AnarchGrineerLancer.png",
            Name = "Anarch Grineer Lancer Eximus",
            Section = "Anarchs"
        },
        ["Anarch Grineer Trapper Eximus"] = {
            Image = "AnarchGrineerTrapper.png",
            Name = "Anarch Grineer Trapper",
            Section = "Anarchs"
        },
        ["Anarch Grineer Trapper"] = {
            Image = "AnarchGrineerTrapper.png",
            Name = "Anarch Grineer Trapper Eximus",
            Section = "Anarchs"
        },
        ["Anarch Libritor"] = {
            Image = "AnarchLibritor.png",
            Name = "Anarch Libritor",
            Section = "Anarchs"
        },
        ["Anarch Libritor Eximus"] = {
            Image = "AnarchLibritor.png",
            Name = "Anarch Libritor Eximus",
            Section = "Anarchs"
        },
        ["Anarch Tenebra"] = {
            Image = "AnarchTenebra.png",
            Name = "Anarch Tenebra",
            Section = "Anarchs"
        },
        ["Anarch Tenebra Eximus"] = {
            Image = "AnarchTenebra.png",
            Name = "Anarch Tenebra Eximus",
            Section = "Anarchs"
        },
        ["Ancient Disruptor"] = {
            Image = "AncientAvatar.png",
            Name = "Ancient Disruptor",
            Section = "Infestation" 
        },
        ["Ancient Disruptor Eximus"] = {
            Image = "AncientAvatar.png",
            Name = "Ancient Disruptor Eximus",
            Section = "Infestation" 
        },
        ["Ancient Healer"] = {
            Image = "HealingAncientAvatar.png",
            Name = "Ancient Healer",
            Section = "Infestation" 
        },
        ["Ancient Healer Eximus"] = {
            Image = "HealingAncientAvatar.png",
            Name = "Ancient Healer Eximus",
            Section = "Infestation" 
        },
        ["Ancient Maggot"] = {
            Image = "AncientMaggot.png",
            Name = "Ancient Maggot",
            Section = "Infestation"
        },
        ["Ancient Mutalist"] = {
            Image = "AncientMutalist.png",
            Name = "Ancient Mutalist",
            Section = "Infestation"
        },
        ["Ancient Protector"] = {
            Image = "AncientProtector.png",
            Name = "Ancient Protector",
            Section = "Infestation" 
        },
        ["Ancient Protector Eximus"] = {
            Image = "AncientProtector.png",
            Name = "Ancient Protector Eximus",
            Section = "Infestation" 
        },
		["Ancient Thumper"] = {
			Image = "AncientThumper.png",
			Name = "Ancient Thumper",
			Section = "Sump Dazannah" 
		},
        ["Ancient Undying Flyer"] = {
            Image = "UndyingFlyer.png",
            Name = "Ancient Undying Flyer",
            Section = "Infestation"
        },
        ["Ancient Undying Flyer Eximus"] = {
            Image = "UndyingFlyer.png",
            Name = "Ancient Undying Flyer Eximus",
            Section = "Infestation"
        },
        ["Angst"] = { 
         	Image = "StrikerAcolyte.png", 
         	Name = "Angst", 
         	Section = "Stalker" 
        },
        ["Anti MOA"] = { 
         	Image = "DEAntiMoa.png", 
         	Name = "Anti MOA", 
         	Section = "Corpus" 
        },
        ["Anti MOA Eximus"] = { 
         	Image = "DEAntiMoa.png", 
         	Name = "Anti MOA Eximus", 
         	Section = "Corpus" 
        },
        ["Arbitration Shield Drone"] = {
            Image = "ArbiterDrone.png",
            Name = "Arbitration Shield Drone",
            Section = "Unaffiliated" 
        },
        ["Arcane Boiler"] = { 
         	Image = "ArcaneBoiler.png", 
         	Name = "Arcane Boiler", 
         	Section = "Infestation" 
        },
        ["Arid Butcher"] = {
            Image = "DesertBladeSawmanAvatar.png",
            Name = "Arid Butcher",
            Section = "Grineer" 
        },
        ["Arid Butcher Eximus"] = {
            Image = "DesertBladeSawmanAvatar.png",
            Name = "Arid Butcher Eximus",
            Section = "Grineer" 
        },
        ["Arid Eviscerator"] = {
            Image = "DesertEvisceratorLancerAvatar.png",
            Name = "Arid Eviscerator",
            Section = "Grineer" 
        },
        ["Arid Eviscerator Eximus"] = {
            Image = "DesertEvisceratorLancerAvatar.png",
            Name = "Arid Eviscerator Eximus",
            Section = "Grineer" 
        },
        ["Arid Heavy Gunner"] = {
            Image = "DesertHeavyFemaleGrineerAvatarDesert.png",
            Name = "Arid Heavy Gunner",
            Section = "Grineer" 
        },
        ["Arid Heavy Gunner Eximus"] = {
            Image = "DesertHeavyFemaleGrineerAvatarDesert.png",
            Name = "Arid Heavy Gunner Eximus",
            Section = "Grineer" 
        },
        ["Arid Hellion"] = {
            Image = "DesertJetpackMarineAvatar.png",
            Name = "Arid Hellion",
            Section = "Grineer" 
        },
        ["Arid Lancer"] = {
            Image = "DesertRifleLancerAvatar.png",
            Name = "Arid Lancer",
            Section = "Grineer" 
        },
        ["Arid Lancer Eximus"] = {
            Image = "DesertRifleLancerAvatar.png",
            Name = "Arid Lancer Eximus",
            Section = "Grineer" 
        },
        ["Arid Seeker"] = {
            Image = "DesertGrineerMarinePistolAvatar.png",
            Name = "Arid Seeker",
            Section = "Grineer" 
        },
        ["Arid Seeker Eximus"] = {
            Image = "DesertGrineerMarinePistolAvatar.png",
            Name = "Arid Seeker Eximus",
            Section = "Grineer" 
        },
        ["Arid Trooper"] = {
            Image = "DesertShotgunLancerAvatar.png",
            Name = "Arid Trooper",
            Section = "Grineer" 
        },
        ["Arid Trooper Eximus"] = {
            Image = "DesertShotgunLancerAvatar.png",
            Name = "Arid Trooper Eximus",
            Section = "Grineer" 
        },
        ["Armaments Director"] = {
            Image = "ArmamentsDirector.png",
            Name = "Armaments Director",
            Section = "Corpus" 
        },
        ["Armis Ulta"] = { 
         	Image = "ArmisUlta.png", 
         	Name = "Armis Ulta", 
         	Section = "Corpus" 
        },
        ["Artificer"] = { 
         	Image = "GrineerArtificer.png", 
         	Name = "Artificer", 
         	Section = "Grineer" 
        },
        ["Ashen Kuaka"] = { 
         	Image = "KuakaUncommon.png", 
         	Link = "Conservation",
         	Name = "Ashen Kuaka", 
         	Section = "Unaffiliated" 
        },
        ["Attack Drone"] = {
            Caption = "Archwing Enemy",
            Image = "CorpusAttackDrone.png",
            Link = "Attack Drone (Archwing Enemy)",
            Name = "Attack Drone",
            Section = "Corpus" 
        },
        ["Attack Drone Eximus"] = {
            Image = "CorpusAttackDrone.png",
            Name = "Attack Drone Eximus",
            Section = "Corpus" 
        },
        ["Attack Mutalist"] = {
            Image = "AttackMutalist.png",
            Name = "Attack Mutalist",
            Section = "Infestation"
        },
        ["Attack Mutalist (2)"] = {
            Caption = "Duplicate entry",
            Image = "AttackMutalist.png",
            Name = "Attack Mutalist",
            Section = "Infestation"
        },
        ["Auditor"] = { 
         	Image = "CCTeamBRiotMoaAgent.png", 
         	Name = "Auditor", 
         	Section = "Corpus" 
        },
        ["Aurax Actinic"] = { 
         	Image = "AuraxActinic.png", 
         	Name = "Aurax Actinic", 
         	Section = "Corpus" 
        },
        ["Aurax Actinic Eximus"] = {
            Image = "AuraxActinic.png",
            Name = "Aurax Actinic Eximus",
            Section = "Corpus"
        },
        ["Aurax Atloc Raknoid"] = {
            Image = "AuraxAtlocRaknoid.png",
            Name = "Aurax Atloc Raknoid",
            Section = "Corpus" 
        },
        ["Aurax Atloc Raknoid Eximus"] = {
            Image = "AuraxAtlocRaknoid.png",
            Name = "Aurax Atloc Raknoid Eximus",
            Section = "Corpus"
        },
        ["Aurax Baculus"] = { 
         	Image = "AuraxBaculus.png", 
         	Name = "Aurax Baculus", 
         	Section = "Corpus" 
        },
        ["Aurax Baculus Eximus"] = {
            Image = "AuraxBaculus.png",
            Name = "Aurax Baculus Eximus",
            Section = "Corpus"
        },
        ["Aurax Culveri MOA"] = { 
         	Image = "AuraxCulveriMOA.png", 
         	Name = "Aurax Culveri MOA", 
         	Section = "Corpus" 
        },
        ["Aurax Culveri MOA Eximus"] = {
            Image = "AuraxCulveriMOA.png",
            Name = "Aurax Culveri MOA Eximus",
            Section = "Corpus"
        },
        ["Aurax Polaris MOA"] = { 
         	Image = "AuraxPolarisMOA.png", 
         	Name = "Aurax Polaris MOA", 
         	Section = "Corpus" 
        },
        ["Aurax Polaris MOA Eximus"] = {
            Image = "AuraxPolarisMOA.png",
            Name = "Aurax Polaris MOA Eximus",
            Section = "Corpus"
        },
        ["Aurax Vertec"] = { 
         	Image = "AuraxVertec.png", 
         	Name = "Aurax Vertec", 
         	Section = "Corpus" 
        },
        ["Aurax Vertec Eximus"] = {
            Image = "AuraxVertec.png",
            Name = "Aurax Vertec Eximus",
            Section = "Corpus"
        },
        ["Axio Basilisk"] = { 
         	Image = "AxioBasilisk.png", 
         	Name = "Axio Basilisk", 
         	Section = "Corpus" 
        },
        ["Axio Crewman"] = { 
         	Image = "AxioCrewman.png", 
         	Name = "Axio Crewman", 
         	Section = "Corpus" 
        },
        ["Axio Crewman Eximus"] = {
            Image = "AxioCrewman.png",
            Name = "Axio Crewman Eximus",
            Section = "Corpus"
        },
        ["Axio Crewship"] = { 
         	Image = "AxioCrewship.png", 
         	Name = "Axio Crewship", 
         	Section = "Corpus" 
        },
        ["Axio Detron Crewman"] = {
            Image = "AxioDetronCrewman.png",
            Name = "Axio Detron Crewman",
            Section = "Corpus" 
        },
        ["Axio Detron Crewman Eximus"] = {
            Image = "AxioDetronCrewman.png",
            Name = "Axio Detron Crewman Eximus",
            Section = "Corpus"
        },
        ["Axio Disc MOA"] = { 
          	Image = "AxioDiscMOA.png", 
          	Name = "Axio Disc MOA", 
          	Section = "Corpus" 
        },
        ["Axio Disc MOA Eximus"] = {
            Image = "AxioDiscMOA.png",
            Name = "Axio Disc MOA Eximus",
            Section = "Corpus"
        },
        ["Axio Elite Crewman"] = {
            Image = "AxioEliteCrewman.png",
            Name = "Axio Elite Crewman",
            Section = "Corpus" 
        },
        ["Axio Elite Crewman Eximus"] = {
            Image = "AxioEliteCrewman.png",
            Name = "Axio Elite Crewman Eximus",
            Section = "Corpus"
        },
        ["Axio Engineer"] = { 
         	Image = "AxioEngineer.png", 
         	Name = "Axio Engineer", 
         	Section = "Corpus" 
        },
        ["Axio Engineer Eximus"] = {
            Image = "AxioEngineer.png",
            Name = "Axio Engineer Eximus",
            Section = "Corpus"
        },
        ["Axio Gox"] = { 
         	Image = "AxioGox.png", 
         	Name = "Axio Gox", 
         	Section = "Corpus" 
        },
        ["Axio Harpi"] = { 
         	Image = "AxioHarpi.png", 
         	Name = "Axio Harpi", 
         	Section = "Corpus" 
        },
        ["Axio MOA"] = { 
         	Image = "AxioMOA.png", 
         	Name = "Axio MOA", 
         	Section = "Corpus" 
        },
        ["Axio MOA Eximus"] = {
            Image = "AxioMOA.png",
            Name = "Axio MOA Eximus",
            Section = "Corpus"
        },
        ["Axio Nullifier Crewman"] = {
            Image = "AxioNullifierCrewman.png",
            Name = "Axio Nullifier Crewman",
            Section = "Corpus" 
        },
        ["Axio Nullifier Crewman Eximus"] = {
            Image = "AxioNullifierCrewman.png",
            Name = "Axio Nullifier Crewman Eximus",
            Section = "Corpus"
        },
        ["Axio Numon"] = { 
         	Image = "AxioNumon.png", 
         	Name = "Axio Numon", 
         	Section = "Corpus" 
        },
        ["Axio Numon Eximus"] = {
            Image = "AxioNumon.png",
            Name = "Axio Numon Eximus",
            Section = "Corpus"
        },
        ["Axio Pilot"] = { 
         	Image = "AxioPilot.png", 
         	Name = "Axio Pilot", 
         	Section = "Corpus" 
        },
        ["Axio Pilot Eximus"] = {
            Image = "AxioPilot.png",
            Name = "Axio Pilot Eximus",
            Section = "Corpus"
        },
        ["Axio Railgun MOA"] = { 
          	Image = "AxioRailgunMOA.png", 
          	Name = "Axio Railgun MOA", 
          	Section = "Corpus" 
        },
        ["Axio Ranger Crewman"] = {
            Image = "AxioRangerCrewman.png",
            Name = "Axio Ranger Crewman",
            Section = "Corpus" 
        },
        ["Axio Ranger Crewman Eximus"] = {
            Image = "AxioRangerCrewman.png",
            Name = "Axio Ranger Crewman Eximus",
            Section = "Corpus"
        },
        ["Axio Shield Osprey"] = {
            Image = "AxioShieldOsprey.png",
            Name = "Axio Shield Osprey",
            Section = "Corpus" 
        },
        ["Axio Shield Osprey Eximus"] = {
            Image = "AxioShieldOsprey.png",
            Name = "Axio Shield Osprey Eximus",
            Section = "Corpus"
        },
        ["Axio Shockwave MOA"] = {
            Image = "AxioShockwaveMOA.png",
            Name = "Axio Shockwave MOA",
            Section = "Corpus" 
        },
        ["Axio Shockwave MOA Eximus"] = {
            Image = "AxioShockwaveMOA.png",
            Name = "Axio Shockwave MOA Eximus",
            Section = "Corpus"
        },
        ["Axio Stropha Crewman"] = {
            Image = "AxioStrophaCrewman.png",
            Name = "Axio Stropha Crewman",
            Section = "Corpus" 
        },
        ["Axio Stropha Crewman Eximus"] = {
            Image = "AxioStrophaCrewman.png",
            Name = "Axio Stropha Crewman Eximus",
            Section = "Corpus"
        },
        ["Axio Tech"] = { 
         	Image = "AxioTech.png", 
         	Name = "Axio Tech", 
         	Section = "Corpus" 
        },
        ["Axio Tech Eximus"] = {
            Image = "AxioTech.png",
            Name = "Axio Tech Eximus",
            Section = "Corpus"
        },
        ["Axio Vambac"] = { 
         	Image = "AxioVambac.png", 
         	Name = "Axio Vambac", 
         	Section = "Corpus" 
        },
        ["Axio Vambac Eximus"] = {
            Image = "AxioVambac.png",
            Name = "Axio Vambac Eximus",
            Section = "Corpus"
        },
        ["Axio Weaver"] = {
            Image = "AxioWeaverElite.png",
            Name = "Axio Weaver",
            Section = "Corpus" 
        },
        ["Axio Zerca"] = { 
         	Image = "AxioZerca.png", 
         	Name = "Axio Zerca", 
         	Section = "Corpus" 
        },
        ["Axio Zerca Eximus"] = {
            Image = "AxioZerca.png",
            Name = "Axio Zerca Eximus",
            Section = "Corpus"
        },
        ["Azoth"] = { 
         	Image = "CCTeamBHyenaAgent.png", 
         	Name = "Azoth", 
         	Section = "Corpus" 
        },
        ["Bailiff"] = { 
         	Image = "GrineerCrusher.png", 
         	Name = "Bailiff", 
         	Section = "Grineer" 
        },
        ["Bailiff Eximus"] = { 
         	Image = "GrineerCrusher.png", 
         	Name = "Bailiff Eximus", 
         	Section = "Grineer" 
        },
        ["Ballista"] = { 
         	Image = "FemaleGrineerAvatar.png", 
         	Name = "Ballista", 
         	Section = "Grineer" 
        },
        ["Ballista Eximus"] = {
            Image = "FemaleGrineerAvatar.png",
            Name = "Ballista Eximus",
            Section = "Grineer" 
        },
        ["Basal Diploid"] = { 
         	Image = "BasalDiploid.png", 
         	Name = "Basal Diploid", 
         	Section = "Infestation" 
        },
        ["Basal Diploid Eximus"] = {
            Image = "BasalDiploid.png",
            Name = "Basal Diploid Eximus",
            Section = "Infestation" 
        },
        ["Basal Diploid Rex"] = {
            Image = "BasalDiploidRex.png",
            Name = "Basal Diploid Rex",
            Section = "Infestation" 
        },
        ["Battalyst"] = { 
         	Image = "SentientTrooper.png", 
         	Name = "Battalyst", 
         	Section = "Sentient" 
        },
        ["Bau Vasca Kavat"] = {
            Image = "VascaKavatUncommon.png",
            Link = "Conservation",
            Name = "Bau Vasca Kavat",
            Section = "Unaffiliated" 
        },
        ["Black-Banded Bolarola"] = {
            Image = "BolarolaUncommon.png",
            Link = "Conservation",
            Name = "Black-Banded Bolarola",
            Section = "Unaffiliated" 
        },
        ["Bladeswarm Bailiff"] = {
            Image = "BladeswarmBailiff.png",
            Name = "Bladeswarm Bailiff",
            Section = "Other"
        },
        ["Bladeswarm Bailiff Eximus"] = {
            Image = "BladeswarmBailiff.png",
            Name = "Bladeswarm Bailiff Eximus",
            Section = "Other"
        },
        ["Bladeswarm Basilisk"] = {
            Image = "BladeswarmBasilisk.png",
            Name = "Bladeswarm Basilisk",
            Section = "Other"
        },
        ["Bladeswarm Basilisk (2)"] = {
            Caption = "Duplicate entry",
            Image = "BladeswarmBasilisk.png",
            Name = "Bladeswarm Basilisk",
            Section = "Other"
        },
        ["Bladeswarm Crewship"] = {
            Image = "BladeswarmCrewship.png",
            Name = "Bladeswarm Crewship",
            Section = "Other"
        },
        ["Bladeswarm Derivator"] = {
            Image = "BladeswarmDerivator.png",
            Name = "Bladeswarm Derivator",
            Section = "Other"
        },
        ["Bladeswarm Dreg"] = {
            Image = "BladeswarmDreg.png",
            Name = "Bladeswarm Dreg",
            Section = "Other"
        },
        ["Bladeswarm Eviscerator"] = {
            Image = "BladeswarmEviscerator.png",
            Name = "Bladeswarm Eviscerator",
            Section = "Other"
        },
        ["Bladeswarm Eviscerator Eximus"] = {
            Image = "BladeswarmEviscerator.png",
            Name = "Bladeswarm Eviscerator Eximus",
            Section = "Other"
        },
        ["Bladeswarm Gox"] = {
            Image = "BladeswarmGox.png",
            Name = "Bladeswarm Gox",
            Section = "Other"
        },
        ["Bladeswarm Lich"] = {
            Image = "BladeswarmLich.png",
            Name = "Bladeswarm Lich",
            Section = "Other"
        },
        ["Bladeswarm Nullifier Crewman"] = {
            Image = "BladeswarmNullifierCrewman.png",
            Name = "Bladeswarm Nullifier Crewman",
            Section = "Other"
        },
        ["Bladeswarm Outrider"] = {
            Image = "BladeswarmOutrider.png",
            Name = "Bladeswarm Outrider",
            Section = "Other"
        },
        ["Bladeswarm Ramsled"] = {
            Image = "BladeswarmRamsled.png",
            Name = "Bladeswarm Ramsled",
            Section = "Other"
        },
        ["Bladeswarm Roller"] = {
            Image = "BladeswarmRoller.png",
            Name = "Bladeswarm Roller",
            Section = "Other"
        },
        ["Bladeswarm Roller Sentry"] = {
            Image = "BladeswarmRollerSentry.png",
            Name = "Bladeswarm Roller Sentry",
            Section = "Other"
        },
        ["Bladeswarm Roller Sentry Eximus"] = {
            Image = "BladeswarmRollerSentry.png",
            Name = "Bladeswarm Roller Sentry Eximus",
            Section = "Other"
        },
        ["Bladeswarm Scrambus"] = {
            Image = "BladeswarmScrambus.png",
            Name = "Bladeswarm Scrambus",
            Section = "Other"
        },
        ["Bladeswarm Scrambus Eximus"] = {
            Image = "BladeswarmScrambus.png",
            Name = "Bladeswarm Scrambus Eximus",
            Section = "Other"
        },
        ["Bladeswarm Shield Osprey"] = {
            Image = "BladeswarmShieldOsprey.png",
            Name = "Bladeswarm Shield Osprey",
            Section = "Other"
        },
        ["Bladeswarm Shield Osprey Eximus"] = {
            Image = "BladeswarmShieldOsprey.png",
            Name = "Bladeswarm Shield Osprey Eximus",
            Section = "Other"
        },
        ["Bladeswarm Shockwave Moa"] = {
            Image = "BladeswarmShockwaveMoa.png",
            Name = "Bladeswarm Shockwave Moa",
            Section = "Other"
        },
        ["Bladeswarm Sniper Crewman"] = {
            Image = "BladeswarmSniperCrewman.png",
            Name = "Bladeswarm Sniper Crewman",
            Section = "Other"
        },
        ["Bladeswarm Sniper Crewman Eximus"] = {
            Image = "BladeswarmSniperCrewman.png",
            Name = "Bladeswarm Sniper Crewman Eximus",
            Section = "Other"
        },
        ["Bladeswarm Weaver"] = {
            Image = "BladeswarmWeaver.png",
            Name = "Bladeswarm Weaver",
            Section = "Other"
        },
        ["Blite Captain"] = { 
         	Image = "BliteCaptain.png", 
         	Name = "Blite Captain", 
         	Section = "Grineer" 
        },
        ["Bloodfrenzy Bailiff"] = {
            Image = "BloodfrenzyBailiff.png",
            Name = "Bloodfrenzy Bailiff",
            Section = "Other"
        },
        ["Bloodfrenzy Bailiff Eximus"] = {
            Image = "BloodfrenzyBailiff.png",
            Name = "Bloodfrenzy Bailiff Eximus",
            Section = "Other"
        },
        ["Bloodfrenzy Dreg"] = {
            Image = "BloodfrenzyDreg.png",
            Name = "Bloodfrenzy Dreg",
            Section = "Other"
        },
        ["Bloodfrenzy Elite Outrider"] = {
            Image = "BloodfrenzyEliteOutrider.png",
            Name = "Bloodfrenzy Elite Outrider",
            Section = "Other"
        },
        ["Bloodfrenzy Exo Cutter"] = {
            Image = "BloodfrenzyExoCutter.png",
            Name = "Bloodfrenzy Exo Cutter",
            Section = "Other"
        },
        ["Bloodfrenzy Expired"] = {
            Image = "BloodfrenzyExpired.png",
            Name = "Bloodfrenzy Expired",
            Section = "Other"
        },
        ["Bloodfrenzy Expired Eximus"] = {
            Image = "BloodfrenzyExpired.png",
            Name = "Bloodfrenzy Expired Eximus",
            Section = "Other"
        },
        ["Bloodfrenzy Gox"] = {
            Image = "BloodfrenzyGox.png",
            Name = "Bloodfrenzy Gox",
            Section = "Other"
        },
        ["Bloodfrenzy Harpi"] = {
            Image = "BloodfrenzyHarpi.png",
            Name = "Bloodfrenzy Harpi",
            Section = "Other"
        },
        ["Bloodfrenzy Harpi (2)"] = {
            Caption = "Duplicate entry",
            Image = "BloodfrenzyHarpi.png",
            Name = "Bloodfrenzy Harpi",
            Section = "Other"
        },
        ["Bloodfrenzy Hyena"] = {
            Image = "BloodfrenzyHyena.png",
            Name = "Bloodfrenzy Hyena",
            Section = "Other"
        },
        ["Bloodfrenzy Hyena Eximus"] = {
            Image = "BloodfrenzyHyena.png",
            Name = "Bloodfrenzy Hyena Eximus",
            Section = "Other"
        },
        ["Bloodfrenzy Latcher"] = {
            Image = "BloodfrenzyLatcher.png",
            Name = "Bloodfrenzy Latcher",
            Section = "Other"
        },
        ["Bloodfrenzy Machinist"] = {
            Image = "BloodfrenzyMachinist.png",
            Name = "Bloodfrenzy Machinist",
            Section = "Other"
        },
        ["Bloodfrenzy Optio"] = {
            Image = "BloodfrenzyOptio.png",
            Name = "Bloodfrenzy Optio",
            Section = "Other"
        },
        ["Bloodfrenzy Optio Eximus"] = {
            Image = "BloodfrenzyOptio.png",
            Name = "Bloodfrenzy Optio Eximus",
            Section = "Other"
        },
        ["Bloodfrenzy Orm Gox"] = {
            Image = "BloodfrenzyOrmGox.png",
            Name = "Bloodfrenzy Orm Gox",
            Section = "Other"
        },
        ["Bloodfrenzy Powerclaw"] = {
            Image = "BloodfrenzyPowerclaw.png",
            Name = "Bloodfrenzy Powerclaw",
            Section = "Other"
        },
        ["Bloodfrenzy Raptor"] = {
            Image = "BloodfrenzyRaptor.png",
            Name = "Bloodfrenzy Raptor",
            Section = "Other"
        },
        ["Bloodfrenzy Sister"] = {
            Image = "BloodfrenzySister.png",
            Name = "Bloodfrenzy Sister",
            Section = "Other"
        },
        ["Bloodfrenzy Trencher"] = {
            Image = "BloodfrenzyTrencher.png",
            Name = "Bloodfrenzy Trencher",
            Section = "Other"
        },
        ["Bloodfrenzy Trencher (2)"] = {
            Caption = "Duplicate entry",
            Image = "BloodfrenzyTrencherEntry2.png",
            Name = "Bloodfrenzy Trencher",
            Section = "Other"
        },
        ["Bloodfrenzy Trencher Eximus"] = {
            Image = "BloodfrenzyTrencher.png",
            Name = "Bloodfrenzy Trencher Eximus",
            Section = "Other"
        },
        ["Bloodfrenzy Vertec"] = {
            Image = "BloodfrenzyVertec.png",
            Name = "Bloodfrenzy Vertec",
            Section = "Other"
        },
        ["Boiler"] = { 
         	Image = "PussAncient.png", 
         	Name = "Boiler", 
         	Section = "Infestation" 
        },
        ["Boiler Eximus"] = { 
         	Image = "PussAncient.png", 
         	Name = "Boiler Eximus", 
         	Section = "Infestation" 
        },
        ["Bombard"] = {
            Image = "RocketBombardAvatar.png",
            Name = "Bombard",
            Section = "Grineer" 
        },
        ["Bombard Eximus"] = {
            Image = "RocketBombardAvatar.png",
            Name = "Bombard Eximus",
            Section = "Grineer" 
        },
        ["Brachiolyst"] = {
            Image = "Brachiolyst.png",
            Name = "Brachiolyst",
            Section = "Sentient" 
        },
        ["Brindle Kubrodon"] = {
            Image = "KubrodonCommon.png",
            Link = "Conservation",
            Name = "Brindle Kubrodon",
            Section = "Unaffiliated" 
        },
        ["Brood Mother"] = {
            Image = "DiseasedAncient.png",
            Name = "Brood Mother",
            Section = "Infestation" 
        },
        ["Brood Mother Eximus"] = {
            Image = "DiseasedAncient.png",
            Name = "Brood Mother Eximus",
            Section = "Infestation" 
        },
        ["Burrowing Cryptilex"] = {
            Image = "BurrowingCryptilex.png",
            Link = "Conservation",
            Name = "Burrowing Cryptilex",
            Section = "Unaffiliated" 
        },
        ["Butcher"] = {
            Image = "ButcherDE.png",
            Name = "Butcher",
            Section = "Grineer" 
        },
        ["Butcher Eximus"] = {
            Image = "ButcherDE.png",
            Name = "Butcher Eximus",
            Section = "Grineer" 
        },
        ["Cannon Battery"] = { 
         	Image = "CannonBatteryCorpus.png", 
         	Name = "Cannon Battery", 
         	Section = "Corpus" 
        },
        ["Captain Vor"] = { 
         	Image = "CaptainVorBossAvatar.png", 
         	Name = "Captain Vor", 
         	Section = "Grineer" 
        },
--        ["Captive Virmink"] = {
--            Image = "NokkoCritterRescueTarget.png",
--            Name = "Captive Virmink",
--            Section = "Other" 
--        },
        ["Carabus"] = { 
         	Image = "Carabus.png", 
         	Name = "Carabus", 
         	Section = "Grineer" 
        },
        ["Carrier"] = {
            Image = "CrpShipSwarm.png",
            Link = "Carrier (Enemy)",
            Name = "Carrier",
            Section = "Corpus" 
        },
        ["Carrion Charger"] = {
            Image = "CarrionCharger.png",
            Name = "Carrion Charger",
            Section = "Infestation" 
        },
        ["Carrion Charger Eximus"] = {
            Image = "CarrionCharger.png",
            Name = "Carrion Charger Eximus",
            Section = "Infestation" 
        },
        ["Caustic Cryptilex"] = {
            Image = "CausticCryptilex.png",
            Link = "Conservation",
            Name = "Caustic Cryptilex",
            Section = "Unaffiliated" 
        },
        ["Charger"] = {
            Image = "QuadrupedAvatar.png",
            Name = "Charger",
            Section = "Infestation" 
        },
        ["Charger Eximus"] = {
            Image = "QuadrupedAvatar.png",
            Name = "Charger Eximus",
            Section = "Infestation" 
        },
        ["Choralyst"] = { 
         	Image = "Choralyst.png", 
         	Name = "Choralyst", 
         	Section = "Sentient" 
        },
        ["Chroma"] = {
            Image = "Infested-Chroma.png",
            Link = "Infested Chroma",
            Name = "Chroma",
            Section = "Infestation" 
        },
        ["Cinderthresh Hyena"] = {
            Image = "CinderthreshHyena.png",
            Name = "Cinderthresh Hyena",
            Section = "Corpus" 
        },
        ["Cinderthresh Hyena (2)"] = {
        	Caption = "Deepmines",
            Image = "CinderthreshHyena.png",
            Name = "Cinderthresh Hyena",
            Section = "Corpus" 
        },
        ["Clem"] = { 
         	Image = "ClemAvatar.png", 
         	Name = "Clem", 
         	Section = "Other" 
         	
        },
        ["Coastal Mergoo"] = { 
         	Image = "MergooCommon.png", 
         	Link = "Conservation",
         	Name = "Coastal Mergoo", 
         	Section = "Unaffiliated" 
        },
        ["Comet Shard"] = { 
         	Image = "CometShard.png", 
         	Name = "Comet Shard", 
         	Section = "Corpus" 
        },
        ["Comet Shredder Captain"] = {
            Image = "CometShredderCaptain.png",
            Name = "Comet Shredder Captain",
            Section = "Corpus"
        },
        ["Commandeered Ash Prime"] = {
            Image = "AshPrime_Thumb.png",
            Name = "Commandeered Ash Prime",
            Section = "Anarchs"
        },
        ["Commandeered Caliban Prime"] = {
            Image = "CalibanPrime_Thumb.png",
            Name = "Commandeered Caliban Prime",
            Section = "Anarchs"
        },
        ["Commandeered Ember Prime"] = {
            Image = "EmberPrime_Thumb.png",
            Name = "Commandeered Ember Prime",
            Section = "Anarchs"
        },
        ["Commandeered Mesa Prime"] = {
            Image = "MesaPrime_Thumb.png",
            Name = "Commandeered Mesa Prime",
            Section = "Anarchs"
        },
        ["Commandeered Protea Prime"] = {
            Image = "ProteaPrime_Thumb.png",
            Name = "Commandeered Protea Prime",
            Section = "Anarchs"
        },
        ["Commandeered Trinity Prime"] = {
            Image = "TrinityPrime_Thumb.png",
            Name = "Commandeered Trinity Prime",
            Section = "Anarchs"
        },
        ["Commandeered Volt Prime"] = {
            Image = "VoltPrime_Thumb.png",
            Name = "Commandeered Volt Prime",
            Section = "Anarchs"
        },
        ["Commander Eximus"] = {
            Image = "GrineerMarineLeaderAvatar.png",
            Name = "Commander Eximus",
            Section = "Grineer" 
        },
        ["Common Avichaea"] = {
            Image = "CommonAvichaea.png",
            Link = "Conservation",
            Name = "Common Avichaea",
            Section = "Unaffiliated" 
        },
        ["Common Condroc"] = { 
         	Image = "CondrocCommon.png", 
         	Link = "Conservation",
         	Name = "Common Condroc", 
         	Section = "Unaffiliated" 
        },
        ["Conculyst"] = { 
         	Image = "SentientMeleeTrooper.png", 
         	Name = "Conculyst", 
         	Section = "Sentient" 
        },
        ["Condor Dropship"] = {
            Image = "CodexCondorDropship.png",
            Name = "Condor Dropship",
            Section = "Corpus" 
        },
        ["Condor Storm Dropship"] = {
            Image = "CodexCondorStormDropship.png",
            Name = "Condor Storm Dropship",
            Section = "Corpus" 
        },
        ["Condrix"] = {
            Image = "Condrix.png",
            Name = "Condrix",
            Section = "Sentient" 
        },
        ["Coolant Raknoid"] = { 
         	Image = "CoolantRaknoid.png", 
         	Name = "Coolant Raknoid", 
         	Section = "Corpus" 
        },
        ["Corpus Cargo Ship"] = {
            Image = "CorpusCargoShip.png",
            Name = "Corpus Cargo Ship",
            Section = "Corpus"
        },
        ["Corpus Cestra Target"] = {
            Image = "CorpusCestraTarget.png",
            Name = "Corpus Cestra Target",
            Section = "Corpus" 
        },
        ["Corpus Power Carrier Alpha"] = {
            Image = "PowercellCrewman.png",
            Link = "Power Carrier",
            Name = "Corpus Power Carrier",
            Section = "Corpus" 
        },
        ["Corpus Power Carrier Beta"] = {
        	Caption = "Terra",
            Image = "CorpusPowerCarrierOrbVallis.png",
            Link = "Power Carrier",
            Name = "Corpus Power Carrier",
            Section = "Corpus" 
        },
        ["Corpus Ramsled"] = { 
         	Image = "CorpusRamsled.png", 
         	Name = "Corpus Ramsled", 
         	Section = "Corpus" 
        },
        ["Corpus Ramsled (2)"] = {
            Caption = "Uranus",
            Image = "CorpusRamsled.png",
            Name = "Corpus Ramsled",
            Section = "Corpus"
        },
        ["Corpus Sniper Target"] = {
            Image = "CorpusSniperTarget.png",
            Name = "Corpus Sniper Target",
            Section = "Corpus" 
        },
        ["Corpus Supra Target"] = {
            Image = "CorpusSupraTarget.png",
            Name = "Corpus Supra Target",
            Section = "Corpus" 
        },
        ["Corpus Target"] = {
            Image = "CorpusCaptureTarget.png",
            Name = "Corpus Target",
            Section = "Corpus" 
        },
        ["Corpus Tech"] = { 
         	Image = "CrewmanTech.png", 
         	Name = "Corpus Tech", 
         	Section = "Corpus" 
        },
        ["Corpus Tech Eximus"] = { 
         	Image = "CrewmanTech.png", 
         	Name = "Corpus Tech Eximus", 
         	Section = "Corpus" 
        },
        ["Corpus Trencher Target"] = {
            Image = "CorpusTrencherTarget.png",
            Name = "Corpus Trencher Target",
            Section = "Corpus" 
        },
        ["Corpus Warden"] = {
            Image = "DECorpusWarden.png",
            Name = "Corpus Warden",
            Section = "Corpus" 
        },
        ["Corpus Warden Eximus"] = {
            Image = "DECorpusWarden.png",
            Name = "Corpus Warden Eximus",
            Section = "Corpus" 
        },
--       ["Corrupted Ancient"] = {
--	        Image = "OrokinHealingAncientAvatar.png",
--          Name = "Corrupted Ancient",
--          Section = "Orokin" 
--      },
        ["Corrupted Ancient Eximus"] = {
            Image = "OrokinHealingAncientAvatar.png",
            Name = "Corrupted Ancient Eximus",
            Section = "Orokin" 
        },
        ["Corrupted Bombard"] = {
            Image = "CorruptedBombardNew.png",
            Name = "Corrupted Bombard",
            Section = "Orokin" 
        },
        ["Corrupted Bombard Eximus"] = {
            Image = "CorruptedBombardNew.png",
            Name = "Corrupted Bombard Eximus",
            Section = "Orokin" 
        },
        ["Corrupted Butcher"] = {
            Image = "OrokinBladeSawman.png",
            Name = "Corrupted Butcher",
            Section = "Orokin" 
        },
        ["Corrupted Butcher Eximus"] = {
            Image = "OrokinBladeSawman.png",
            Name = "Corrupted Butcher Eximus",
            Section = "Orokin" 
        },
        ["Corrupted Crewman"] = {
            Image = "OrokinRifleSpacemanAvatar.png",
            Name = "Corrupted Crewman",
            Section = "Orokin" 
        },
        ["Corrupted Crewman Eximus"] = {
            Image = "OrokinRifleSpacemanAvatar.png",
            Name = "Corrupted Crewman Eximus",
            Section = "Orokin" 
        },
        ["Corrupted Drahk Master"] = {
            Image = "CorruptedDrahkMaster.png",
            Name = "Corrupted Drahk Master",
            Section = "Orokin" 
        },
        ["Corrupted Heavy Gunner"] = {
            Image = "OrokinHeavyGunner.png",
            Name = "Corrupted Heavy Gunner",
            Section = "Orokin" 
        },
        ["Corrupted Heavy Gunner Eximus"] = {
            Image = "OrokinHeavyGunner.png",
            Name = "Corrupted Heavy Gunner Eximus",
            Section = "Orokin" 
        },
        ["Corrupted Lancer"] = {
            Image = "OrokinRifleLancerAvatar.png",
            Name = "Corrupted Lancer",
            Section = "Orokin" 
        },
        ["Corrupted Lancer Eximus"] = {
            Image = "OrokinRifleLancerAvatar.png",
            Name = "Corrupted Lancer Eximus",
            Section = "Orokin" 
        },
        ["Corrupted MOA"] = {
            Image = "OrokinMoaBipedAvatar.png",
            Name = "Corrupted MOA",
            Section = "Orokin" 
        },
        ["Corrupted MOA Eximus"] = {
            Image = "OrokinMoaBipedAvatar.png",
            Name = "Corrupted MOA Eximus",
            Section = "Orokin" 
        },
        ["Corrupted Nullifier"] = {
            Image = "OrokinNullifySpaceman.png",
            Name = "Corrupted Nullifier",
            Section = "Orokin" 
        },
        ["Corrupted Nullifier Eximus"] = {
            Image = "OrokinNullifySpaceman.png",
            Name = "Corrupted Nullifier Eximus",
            Section = "Orokin" 
        },
        ["Corrupted Vor"] = { 
         	Image = "VorTwo.png", 
         	Name = "Corrupted Vor", 
         	Section = "Grineer" 
        },
        ["Corrupted Warden"] = {
            Image = "OrokinHeavyFemaleAvatar.png",
            Name = "Corrupted Warden",
            Section = "Orokin" 
        },
        ["Corrupted Warden Eximus"] = {
            Image = "OrokinHeavyFemaleAvatar.png",
            Name = "Corrupted Warden Eximus",
            Section = "Orokin" 
        },
        ["Corvette"] = {
            Image = "CrpShipFlak.png",
            Name = "Corvette",
            Section = "Corpus" 
        },
        ["Corvette Eximus"] = {
            Image = "CrpShipFlak.png",
            Name = "Corvette Eximus",
            Section = "Corpus" 
        },
        ["Councilor Vay Hek"] = { 
         	Image = "VayHekPortrait.png", 
         	Name = "Councilor Vay Hek", 
         	Section = "Grineer" 
        },
        ["Crawler"] = {
            Image = "CrawlerAvatar.png",
            Name = "Crawler",
            Section = "Infestation" 
        },
        ["Crawler Eximus"] = {
            Image = "CrawlerAvatar.png",
            Name = "Crawler Eximus",
            Section = "Infestation" 
        },
        ["Crescent Vulpaphyla"] = {
            Image = "CrescentVulpaphyla.png",
            Link = "Conservation",
            Name = "Crescent Vulpaphyla",
            Section = "Unaffiliated" 
        },
        ["Crewman"] = {
            Image = "CrewmanNormal.png",
            Name = "Crewman",
            Section = "Corpus" 
        },
        ["Crewman Eximus"] = {
            Image = "CrewmanNormal.png",
            Name = "Crewman Eximus",
            Section = "Corpus" 
        },
        ["Dactolyst"] = {
        	Image = "Dactolyst.png",
        	Name = "Dactolyst",
        	Section = "Sentient"
        },
        ["Dappled Horrasque"] = {
            Image = "HorrasqueCommon.png",
            Link = "Conservation",
            Name = "Dappled Horrasque",
            Section = "Unaffiliated" 
        },
        ["Darek Draga"] = {
            Image = "SquidFrogLancer.png",
            Name = "Darek Draga",
            Section = "Grineer" 
        },
        ["Dargyn"] = {
            Image = "GrnSkiff.png",
            Link = "Dargyn (Enemy)",
            Name = "Dargyn",
            Section = "Grineer" 
        },
        ["Dargyn Eximus"] = {
            Image = "GrnSkiff.png",
            Link = "Dargyn (Enemy)",
            Name = "Dargyn Eximus",
            Section = "Grineer" 
        },
        ["Dargyn Pilot"] = {
            Image = "EidolonSkiffPilot.png",
            Name = "Dargyn Pilot",
            Section = "Grineer" 
        },
        ["Datalyst"] = { 
         	Image = "CorpusArtificer.png", 
         	Name = "Datalyst", 
         	Section = "Corpus" 
        },
        ["Decaying Battalyst"] = {
            Image = "VoidSentientTrooper.png",
            Name = "Decaying Battalyst",
            Section = "Sentient" 
        },
        ["Deimos Ancient Healer"] = {
            Image = "HealingAncientMicroPlanetAvatar.png",
            Name = "Deimos Ancient Healer",
            Section = "Infestation" 
        },
        ["Deimos Ancient Healer Eximus"] = {
            Image = "HealingAncientMicroPlanetAvatar.png",
            Name = "Deimos Ancient Healer Eximus",
            Section = "Infestation" 
        },
--       ["Deimos Brood Mother"] = {
--           Image = "DiseasedAncient.png",
--           Name = "Deimos Brood Mother",
--           Section = "Infestation" 
--       },
        ["Deimos Brood Mother Eximus"] = {
            Image = "DiseasedAncient.png",
            Name = "Deimos Brood Mother Eximus",
            Section = "Infestation" 
        },
        ["Deimos Carnis"] = { 
          	Image = "AshenAvatar.png", 
          	Name = "Deimos Carnis", 
          	Section = "Infestation" 
        },
        ["Deimos Carnis Eximus"] = {
            Image = "AshenAvatar.png",
            Name = "Deimos Carnis Eximus",
            Section = "Infestation" 
        },
        ["Deimos Carnis Rex"] = {
            Image = "AshenBigAvatar.png",
            Name = "Deimos Carnis Rex",
            Section = "Infestation" 
        },
        ["Deimos Charger"] = {
            Image = "QuadrupedMicroPlanetAvatar.png",
            Name = "Deimos Charger",
            Section = "Infestation" 
        },
        ["Deimos Charger Eximus"] = {
            Image = "QuadrupedMicroPlanetAvatar.png",
            Name = "Deimos Charger Eximus",
            Section = "Infestation" 
        },
        ["Deimos Genetrix"] = {
            Image = "InfestedBigDropShipAvatar.png",
            Name = "Deimos Genetrix",
            Section = "Infestation" 
        },
        ["Deimos Juggernaut"] = {
            Image = "JuggernautMicroPlanetCasualAvatar.png",
            Name = "Deimos Juggernaut",
            Section = "Infestation" 
        },
        ["Deimos Juggernaut Eximus"] = {
            Image = "JuggernautMicroPlanetCasualAvatar.png",
            Name = "Deimos Juggernaut Eximus",
            Section = "Infestation" 
        },
        ["Deimos Jugulus"] = {
            Image = "BoneBladeAvatar.png",
            Name = "Deimos Jugulus",
            Section = "Infestation" 
        },
        ["Deimos Jugulus Eximus"] = {
            Image = "BoneBladeAvatar.png",
            Name = "Deimos Jugulus Eximus",
            Section = "Infestation" 
        },
        ["Deimos Leaper"] = {
            Image = "LeapingSuicideRunnerAvatar.png",
            Name = "Deimos Leaper",
            Section = "Infestation" 
        },
        ["Deimos Leaping Thrasher"] = {
            Image = "AncientTankMicroPlanetAvatar.png",
            Name = "Deimos Leaping Thrasher",
            Section = "Infestation" 
        },
        ["Deimos Leaping Thrasher Eximus"] = {
            Image = "AncientTankMicroPlanetAvatar.png",
            Name = "Deimos Leaping Thrasher Eximus",
            Section = "Infestation" 
        },
        ["Deimos Mutalist Osprey Carrier"] = {
            Image = "CellCarrierDroneMicroPlanetAvatar.png",
            Name = "Deimos Mutalist Osprey Carrier",
            Section = "Infestation" 
        },
        ["Deimos Rogue Bonewidow"] = {
            Image = "Bonewidow.png",
            Name = "Deimos Rogue Bonewidow",
            Section = "The Murmur"
        },
        ["Deimos Runner"] = {
            Image = "RunnerMicroPlanetAvatar.png",
            Name = "Deimos Runner",
            Section = "Infestation" 
        },
        ["Deimos Runner Eximus"] = {
            Image = "RunnerMicroPlanetAvatar.png",
            Name = "Deimos Runner Eximus",
            Section = "Infestation" 
        },
        ["Deimos Saxum"] = {
            Image = "InfestedFemurAvatar.png",
            Name = "Deimos Saxum",
            Section = "Infestation" 
        },
        ["Deimos Saxum Eximus"] = {
            Image = "InfestedFemurAvatar.png",
            Name = "Deimos Saxum Eximus",
            Section = "Infestation" 
        },
        ["Deimos Saxum Rex"] = {
            Image = "FemurAssassinateTargetAvatar.png",
            Name = "Deimos Saxum Rex",
            Section = "Infestation" 
        },
        ["Deimos Swarm Mutalist Moa"] = {
            Image = "NaniteCloudBipedMicroPlanetAvatar.png",
            Name = "Deimos Swarm Mutalist Moa",
            Section = "Infestation" 
        },
        ["Deimos Swarm Mutalist Moa Eximus"] = {
            Image = "NaniteCloudBipedMicroPlanetAvatar.png",
            Name = "Deimos Swarm Mutalist Moa Eximus",
            Section = "Infestation" 
        },
        ["Deimos Tendril Drone"] = {
            Image = "InfestedTendrilDroneAvatar.png",
            Name = "Deimos Tendril Drone",
            Section = "Infestation" 
        },
        ["Deimos Therid"] = {
            Image = "AncientShellAvatar.png",
            Name = "Deimos Therid",
            Section = "Infestation" 
        },
        ["Deimos Undying Flyer"] = {
            Image = "UndyingFlyer.png",
            Link = "Undying Flyer",
            Name = "Deimos Undying Flyer",
            Section = "Infestation" 
        },
        ["Deimos Venin Mutalist"] = {
            Image = "InfestedAttackDroneMicroPlanetAvatar.png",
            Name = "Deimos Venin Mutalist",
            Section = "Infestation" 
        },
        ["Deimos Venin Mutalist Eximus"] = {
            Image = "InfestedAttackDroneMicroPlanetAvatar.png",
            Name = "Deimos Venin Mutalist Eximus",
            Section = "Infestation" 
        },
        ["Delicate Pobber"] = {
            Image = "PobberUncommon.png",
            Link = "Conservation",
            Name = "Delicate Pobber",
            Section = "Unaffiliated" 
        },
        ["Demolisher Anti Moa"] = {
            Image = "DemolisherAntiMoa.png",
            Name = "Demolisher Anti Moa",
            Section = "Corpus" 
        },
        ["Demolisher Bailiff"] = {
            Image = "DemolisherBailiff.png",
            Name = "Demolisher Bailiff",
            Section = "Grineer" 
        },
        ["Demolisher Boiler"] = {
            Image = "DemolisherBoiler.png",
            Name = "Demolisher Boiler",
            Section = "Infestation" 
        },
        ["Demolisher Bonewidow"] = {
            Image = "Bonewidow.png",
            Name = "Demolisher Bonewidow",
            Section = "The Murmur"
        },
        ["Demolisher Bonewidow (2)"] = {
            Image = "Bonewidow.png",
            Name = "Demolisher Bonewidow",
            Section = "The Murmur"
        },      
        ["Demolisher Bursa"] = {
            Image = "DemolisherBursa.png",
            Name = "Demolisher Bursa",
            Section = "Corpus"
        },
        ["Demolisher Charger"] = {
            Image = "DemolisherCharger.png",
            Name = "Demolisher Charger",
            Section = "Infestation" 
        },
        ["Demolisher Devourer"] = {
            Image = "DemolisherDevourer.png",
            Name = "Demolisher Devourer",
            Section = "Grineer" 
        },
        ["Demolisher Expired"] = {
            Image = "DemolisherExpired.png",
            Name = "Demolisher Expired",
            Section = "Grineer" 
        },
        ["Demolisher Heavy Gunner"] = {
            Image = "DemolisherHeavyGunner.png",
            Name = "Demolisher Heavy Gunner",
            Section = "Grineer" 
        },
        ["Demolisher Hyena"] = { 
         	Image = "DemolisherHyena.png", 
         	Name = "Demolisher Hyena", 
         	Section = "Corpus" 
        },
        ["Demolisher Juggernaut"] = {
            Image = "DemolisherJuggernaut.png",
            Name = "Demolisher Juggernaut",
            Section = "Infestation" 
        },
        ["Demolisher Kuva Guardian"] = {
            Image = "DemolisherKuvaGuardian.png",
            Name = "Demolisher Kuva Guardian",
            Section = "Grineer" 
        },
        ["Demolisher Machinist"] = {
            Image = "DemolisherMachinist.png",
            Name = "Demolisher Machinist",
            Section = "Corpus" 
        },
        ["Demolisher Nox"] = { 
         	Image = "DemolisherNox.png", 
         	Name = "Demolisher Nox", 
         	Section = "Grineer" 
        },
        ["Demolisher Thrasher"] = {
            Image = "DemolisherThrasher.png",
            Name = "Demolisher Thrasher",
            Section = "Infestation" 
        },
        ["Demolisher Voidrig"] = {
            Image = "Voidrig.png",
            Name = "Demolisher Voidrig",
            Section = "The Murmur"
        },
        ["Demolisher Voidrig (2)"] = {
            Image = "Voidrig.png",
            Name = "Demolisher Voidrig",
            Section = "The Murmur"
        },
        ["Demolyst"] = {
            Image = "SpectralystAmalgamMachinist.png",
            Link = "Demolyst (Enemy)",
            Name = "Demolyst",
            Section = "Corpus" 
        },
        ["Demolyst Heqet"] = { 
         	Image = "DemolystHeqet.png", 
         	Name = "Demolyst Heqet", 
         	Section = "Corpus" 
        },
        ["Demolyst Machinist"] = {
            Image = "DemolystMachinist.png",
            Name = "Demolyst Machinist",
            Section = "Corpus" 
        },
        ["Demolyst Moa"] = {
            Image = "DemolystMOA.png",
            Name = "Demolyst Moa",
            Section = "Corpus" 
        },
        ["Demolyst Osprey"] = { 
         	Image = "DemolystOsprey.png", 
         	Name = "Demolyst Osprey", 
         	Section = "Corpus" 
        },
        ["Demolyst Satyr"] = { 
         	Image = "DemolystSatyr.png", 
         	Name = "Demolyst Satyr", 
         	Section = "Corpus" 
        },
        ["Denial Bursa"] = { 
         	Image = "RiotMoaPrevention.png", 
         	Name = "Denial Bursa", 
         	Section = "Corpus" 
        },
        ["Derim Zahn"] = {
            Image = "CCTeamCHackerAgent.png",
            Name = "Derim Zahn",
            Section = "Corpus" 
        },
        ["Derivator Crewman"] = {
            Image = "DerivatorCrewman.png",
            Name = "Derivator Crewman",
            Section = "Corpus" 
        },
        ["Desert Skate"] = {
            Image = "DesertSkateDE.png",
            Name = "Desert Skate",
            Section = "Unaffiliated" 
        },
        ["Detron Crewman"] = { 
         	Image = "CrewmanShotgun.png", 
         	Name = "Detron Crewman", 
         	Section = "Corpus" 
        },
        ["Detron Crewman Eximus"] = {
            Image = "CrewmanShotgun.png",
            Name = "Detron Crewman Eximus",
            Section = "Corpus" 
        },
        ["Devotee"] = { 
         	Image = "Devotee.png", 
         	Name = "Devotee", 
         	Section = "Other" 
        },
        ["Draga"] = {
            Image = "FrogLancer.png",
            Name = "Draga",
            Section = "Grineer" 
        },
        ["Drahk"] = { 
         	Image = "GrnArmoredKubrow.png", 
         	Name = "Drahk", 
         	Section = "Grineer" 
        },
        ["Drahk Master"] = { 
         	Image = "GrnBeastMaster.png", 
         	Name = "Drahk Master", 
         	Section = "Grineer" 
        },
        ["Dreg"] = { 
         	Image = "GrnDrone.png", 
         	Name = "Dreg", 
         	Section = "Grineer" 
        },
        ["Dreg (2)"] = {
            Caption = "Uranus",
            Image = "GrnDrone.png",
            Name = "Dreg",
            Section = "Grineer"
        },
        ["Dreg Eximus"] = { 
         	Image = "GrnDrone.png", 
         	Name = "Dreg Eximus", 
         	Section = "Grineer" 
        },
        ["Dreg Eximus (2)"] = {
            Caption = "Uranus",
            Image = "GrnDrone.png",
            Name = "Dreg Eximus",
            Section = "Grineer"
        },
        ["Drekar Ballista"] = { 
         	Image = "SeaLabBallista.png", 
         	Name = "Drekar Ballista", 
         	Section = "Grineer" 
        },
        ["Drekar Ballista Eximus"] = {
            Image = "SeaLabBallista.png",
            Name = "Drekar Ballista Eximus",
            Section = "Grineer" 
        },
        ["Drekar Butcher"] = { 
         	Image = "SeaLabButcher.png", 
         	Name = "Drekar Butcher", 
         	Section = "Grineer" 
        },
        ["Drekar Butcher Eximus"] = {
            Image = "SeaLabButcher.png",
            Name = "Drekar Butcher Eximus",
            Section = "Grineer" 
        },
        ["Drekar Elite Lancer"] = {
            Image = "SeaLabEliteLancer.png",
            Name = "Drekar Elite Lancer",
            Section = "Grineer" 
        },
        ["Drekar Elite Lancer Eximus"] = {
            Image = "SeaLabEliteLancer.png",
            Name = "Drekar Elite Lancer Eximus",
            Section = "Grineer" 
        },
        ["Drekar Eviscerator"] = {
            Image = "SeaLabEviscerator.png",
            Name = "Drekar Eviscerator",
            Section = "Grineer" 
        },
        ["Drekar Eviscerator Eximus"] = {
            Image = "SeaLabEviscerator.png",
            Name = "Drekar Eviscerator Eximus",
            Section = "Grineer" 
        },
        ["Drekar Heavy Gunner"] = {
            Image = "SeaLabHeavyGunner.png",
            Name = "Drekar Heavy Gunner",
            Section = "Grineer" 
        },
        ["Drekar Heavy Gunner Eximus"] = {
            Image = "SeaLabHeavyGunner.png",
            Name = "Drekar Heavy Gunner Eximus",
            Section = "Grineer" 
        },
        ["Drekar Hellion"] = { 
            Image = "SeaLabHellion.png", 
            Name = "Drekar Hellion", 
            Section = "Grineer" 
        },
        ["Drekar Hellion Eximus"] = { 
            Image = "SeaLabHellion.png", 
            Name = "Drekar Hellion Eximus", 
            Section = "Grineer" 
        },
        ["Drekar Lancer"] = { 
         	Image = "SeaLabLancer.png", 
         	Name = "Drekar Lancer", 
         	Section = "Grineer" 
        },
        ["Drekar Lancer Eximus"] = { 
          	Image = "SeaLabLancer.png", 
          	Name = "Drekar Lancer Eximus", 
          	Section = "Grineer" 
        },
        ["Drekar Manic"] = { 
         	Image = "SeaLabManic.png", 
         	Name = "Drekar Manic", 
         	Section = "Grineer" 
        },
        ["Drekar Manic Bombard"] = {
            Image = "SeaLabManicBombard.png",
            Name = "Drekar Manic Bombard",
            Section = "Grineer" 
        },
        ["Drekar Scorpion"] = { 
         	Image = "SeaLabScorpion.png", 
         	Name = "Drekar Scorpion", 
         	Section = "Grineer" 
        },
        ["Drekar Scorpion Eximus"] = {
            Image = "SeaLabScorpion.png",
            Name = "Drekar Scorpion Eximus",
            Section = "Grineer" 
        },
        ["Drekar Seeker"] = { 
         	Image = "SeaLabHeavySeeker.png", 
         	Name = "Drekar Seeker", 
         	Section = "Grineer" 
        },
        ["Drekar Seeker Eximus"] = {
            Image = "SeaLabHeavySeeker.png",
            Name = "Drekar Seeker Eximus",
            Section = "Grineer" 
        },
        ["Drekar Trooper"] = { 
         	Image = "SeaLabTrooper.png", 
         	Name = "Drekar Trooper", 
         	Section = "Grineer" 
        },
        ["Drekar Trooper Eximus"] = {
            Image = "SeaLabTrooper.png",
            Name = "Drekar Trooper Eximus",
            Section = "Grineer" 
        },
        ["Drover Bursa"] = { 
         	Image = "RiotMoaControl.png", 
         	Name = "Drover Bursa", 
         	Section = "Corpus" 
        },
        ["Drowner Aerofolis"] = {
            Image = "DrownerAerofolis.png",
            Name = "Drowner Aerofolis",
            Section = "Fornax Drowners"
        },
        ["Drowner Aerofolis Eximus"] = {
            Image = "DrownerAerofolis.png",
            Name = "Drowner Aerofolis Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Aeroglabe"] = {
            Image = "DrownerAeroglabe.png",
            Name = "Drowner Aeroglabe",
            Section = "Fornax Drowners"
        },
        ["Drowner Aeroglabe Eximus"] = {
            Image = "DrownerAeroglabe.png",
            Name = "Drowner Aeroglabe Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Aerospira"] = {
            Image = "DrownerAerospira.png",
            Name = "Drowner Aerospira",
            Section = "Fornax Drowners"
        },
        ["Drowner Aerospira Eximus"] = {
            Image = "DrownerAerospira.png",
            Name = "Drowner Aerospira Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Alkonost"] = {
            Image = "DrownerAlkonost.png",
            Name = "Drowner Alkonost",
            Section = "Fornax Drowners"
        },
        ["Drowner Alkonost Eximus"] = {
            Image = "DrownerAlkonost.png",
            Name = "Drowner Alkonost Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Brachiolyst"] = {
            Image = "DrownerBrachiolyst.png",
            Name = "Drowner Brachiolyst",
            Section = "Fornax Drowners"
        },
        ["Drowner Clotholyst"] = {
            Image = "DrownerClotholyst.png",
            Name = "Drowner Clotholyst",
            Section = "Fornax Drowners"
        },
        ["Drowner Clotholyst Eximus"] = {
            Image = "DrownerClotholyst.png",
            Name = "Drowner Clotholyst Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Dowager"] = {
            Image = "DrownerDowager.png",
            Name = "Drowner Dowager",
            Section = "Fornax Drowners"
        },
        ["Drowner Raknolyst"] = {
            Image = "DrownerRaknolyst.png",
            Name = "Drowner Raknolyst",
            Section = "Fornax Drowners"
        },
        ["Drowner Raknolyst Eximus"] = {
            Image = "DrownerRaknolyst.png",
            Name = "Drowner Raknolyst Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Soldato"] = {
            Image = "DrownerSoldato.png",
            Name = "Drowner Soldato",
            Section = "Fornax Drowners"
        },
        ["Drowner Soldato Eximus"] = {
            Image = "DrownerSoldato.png",
            Name = "Drowner Soldato Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Stevidact"] = {
            Image = "DrownerStevidact.png",
            Name = "Drowner Stevidact",
            Section = "Fornax Drowners"
        },
        ["Drowner Stevidact Eximus"] = {
            Image = "DrownerStevidact.png",
            Name = "Drowner Stevidact Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Summulyst"] = {
            Image = "DrownerSummulyst.png",
            Name = "Drowner Summulyst",
            Section = "Fornax Drowners"
        },
        ["Drowner Summulyst Eximus"] = {
            Image = "DrownerSummulyst.png",
            Name = "Drowner Summulyst Eximus",
            Section = "Fornax Drowners"
        },
        ["Drowner Vomvalyst"] = {
            Image = "DrownerVomvalyst.png",
            Name = "Drowner Vomvalyst",
            Section = "Fornax Drowners"
        },
        ["Drowner Vomvalyst Eximus"] = {
            Image = "DrownerVomvalyst.png",
            Name = "Drowner Vomvalyst Eximus",
            Section = "Fornax Drowners"
        },
        ["Dru Pesfor"] = { 
         	Image = "DruPesfor.png", 
         	Name = "Dru Pesfor", 
         	Section = "Corpus" 
        },
        ["Drudge Brazer"] = { 
         	Image = "DrudgeBrazer.png", 
         	Name = "Drudge Brazer", 
         	Section = "Grineer" 
        },
        ["Drudge Foreman"] = { 
         	Image = "DrudgeForeman.png", 
         	Name = "Drudge Foreman", 
         	Section = "Grineer" 
        },
        ["Drudge Scrapper"] = {
            Image = "DrudgeScrapper.png",
            Name = "Drudge Scrapper",
            Section = "Grineer" 
        },
        ["Dusky-Headed Virmink"] = {
            Image = "VirminkUncommon.png",
            Link = "Conservation",
            Name = "Dusky-Headed Virmink",
            Section = "Unaffiliated" 
        },
        ["Eidolon Gantulyst"] = { 
         	Image = "TeralystBig.png", 
         	Name = "Eidolon Gantulyst", 
         	Section = "Sentient" 
        },
        ["Eidolon Hydrolyst"] = { 
         	Image = "TeralystRain.png", 
         	Name = "Eidolon Hydrolyst", 
         	Section = "Sentient" 
        },
        ["Eidolon Lure"] = { 
         	Image = "VomvalystLureDrone.png", 
         	Name = "Eidolon Lure", 
         	Section = "Grineer" 
        },
        ["Eidolon Teralyst"] = {
            Image = "Teralyst.png",
            Name = "Eidolon Teralyst",
            Section = "Sentient" 
        },
        ["Eidolon Vomvalyst"] = { 
         	Image = "Vomvalyst.png", 
         	Name = "Eidolon Vomvalyst", 
         	Section = "Sentient" 
        },
        ["Electric Crawler"] = {
            Image = "DEElectricCrawler.png",
            Name = "Electric Crawler",
            Section = "Infestation" 
        },
        ["Electric Crawler Eximus"] = {
            Image = "DEElectricCrawler.png",
            Name = "Electric Crawler Eximus",
            Section = "Infestation" 
        },
        ["Elementa Arcocanid Eximus"] = {
            Image = "RogueArcocanid.png",
            Name = "Elementa Arcocanid Eximus",
            Section = "The Murmur"
        },   
        ["Elementa Culverin Eximus"] = {
            Image = "RogueCulverin.png",
            Name = "Elementa Culverin Eximus",
            Section = "The Murmur"
        },
        ["Elite Arid Lancer"] = {
            Image = "DesertEliteRifleLancerAvatar.png",
            Name = "Elite Arid Lancer",
            Section = "Grineer" 
        },
        ["Elite Arid Lancer Eximus"] = {
            Image = "DesertEliteRifleLancerAvatar.png",
            Name = "Elite Arid Lancer Eximus",
            Section = "Grineer" 
        },
        ["Elite Axio Basilisk"] = {
            Image = "AxioBasiliskElite.png",
            Name = "Elite Axio Basilisk",
            Section = "Corpus" 
        },
        ["Elite Axio Harpi"] = { 
            Image = "AxioHarpiElite.png",
            Name = "Elite Axio Harpi",
            Section = "Corpus"
            },
        ["Elite Axio Weaver"] = { 
            Image = "AxioWeaverElite.png",
            Name = "Elite Axio Weaver",
            Section = "Corpus"
            },
        ["Elite Bladeswarm Basilisk"] = {
            Image = "EliteBladeswarmBasilisk.png",
            Name = "Elite Bladeswarm Basilisk",
            Section = "Other"
        },
        ["Elite Bladeswarm Weaver"] = {
            Image = "EliteBladeswarmWeaver.png",
            Name = "Elite Bladeswarm Weaver",
            Section = "Other"
        },
        ["Elite Bursa"] = {
            Image = "DemolisherBursa.png",
            Name = "Elite Bursa",
            Section = "Corpus"
        },
        ["Elite Crewman"] = { 
         	Image = "CrewmanElite.png", 
         	Name = "Elite Crewman", 
         	Section = "Corpus" 
        },
        ["Elite Crewman Eximus"] = { 
         	Image = "CrewmanElite.png", 
         	Name = "Elite Crewman Eximus", 
         	Section = "Corpus" 
        },
        ["Elite Exo Cutter"] = { 
         	Image = "ExoCutterElite.png", 
         	Name = "Elite Exo Cutter", 
         	Section = "Grineer" 
        },
        ["Elite Exo Cutter (2)"] = {
            Caption = "Uranus",
            Image = "ExoCutterElite.png",
            Name = "Elite Exo Cutter",
            Section = "Grineer"
        },
        ["Elite Exo Flak"] = { 
         	Image = "ExoFlakElite.png", 
         	Name = "Elite Exo Flak", 
         	Section = "Grineer" 
        },
        ["Elite Exo Flak (2)"] = {
            Caption = "Uranus",
            Image = "ExoFlakElite.png",
            Name = "Elite Exo Flak",
            Section = "Grineer"
        },
        ["Elite Exo Outrider"] = {
            Image = "ExoOutriderElite.png",
            Name = "Elite Exo Outrider",
            Section = "Grineer" 
        },
        ["Elite Exo Taktis"] = { 
         	Image = "ExoTaktisElite.png", 
         	Name = "Elite Exo Taktis", 
         	Section = "Grineer" 
        },
        ["Elite Exo Taktis (2)"] = {
            Caption = "Uranus",
            Image = "ExoTaktisElite.png",
            Name = "Elite Exo Taktis",
            Section = "Grineer"
        },
        ["Elite Frontier Lancer"] = {
            Image = "ForestEliteLancer.png",
            Name = "Elite Frontier Lancer",
            Section = "Grineer" 
        },
        ["Elite Frontier Lancer Eximus"] = {
            Image = "ForestEliteLancer.png",
            Name = "Elite Frontier Lancer Eximus",
            Section = "Grineer" 
        },
        ["Elite Gyre Cutter"] = { 
         	Image = "GyreCutterElite.png", 
         	Name = "Elite Gyre Cutter", 
         	Section = "Grineer" 
        },
        ["Elite Gyre Flak"] = { 
          	Image = "GyreFlakElite.png", 
          	Name = "Elite Gyre Flak", 
          	Section = "Grineer" 
        },
        ["Elite Gyre Outrider"] = {
            Image = "GyreOutriderElite.png",
            Name = "Elite Gyre Outrider",
            Section = "Grineer" 
        },
        ["Elite Gyre Taktis"] = { 
         	Image = "GyreTaktisElite.png", 
         	Name = "Elite Gyre Taktis", 
         	Section = "Grineer" 
        },
        ["Elite Kosma Cutter"] = {
            Image = "KosmaCutterElite.png",
            Name = "Elite Kosma Cutter",
            Section = "Grineer" 
        },
        ["Elite Kosma Flak"] = { 
         	Image = "KosmaFlakElite.png", 
         	Name = "Elite Kosma Flak", 
         	Section = "Grineer" 
        },
        ["Elite Kosma Outrider"] = {
            Image = "KosmaOutriderElite.png",
            Name = "Elite Kosma Outrider",
            Section = "Grineer" 
        },
        ["Elite Kosma Taktis"] = {
            Image = "KosmaTaktisElite.png",
            Name = "Elite Kosma Taktis",
            Section = "Grineer" 
        },
        ["Elite Lancer"] = {
            Image = "EliteRifleLancerAvatar.png",
            Name = "Elite Lancer",
            Section = "Grineer" 
        },
        ["Elite Lancer Eximus"] = {
            Image = "EliteRifleLancerAvatar.png",
            Name = "Elite Lancer Eximus",
            Section = "Grineer" 
        },
        ["Elite Orm Basilisk"] = { 
            Image = "OrmBasiliskElite.png", 
            Name = "Elite Orm Basilisk", 
            Section = "Corpus" 
        },
        ["Elite Orm Harpi"] = { 
            Image = "OrmHarpiElite.png", 
            Name = "Elite Orm Harpi", 
            Section = "Corpus"
        },
        ["Elite Orm Harpi (2)"] = {
            Caption = "Uranus",
            Image = "OrmHarpiElite.png",
            Name = "Elite Orm Harpi",
            Section = "Corpus"
        },
        ["Elite Orm Weaver"] = { 
            Image = "OrmWeaverElite.png", 
            Name = "Elite Orm Weaver", 
            Section = "Corpus"
        },
        ["Elite Orm Weaver (2)"] = {
            Caption = "Uranus",
            Image = "OrmWeaverElite.png",
            Name = "Elite Orm Weaver",
            Section = "Corpus"
        },
        ["Elite Shield Lancer"] = {
            Image = "EliteShieldLancer.png",
            Name = "Elite Shield Lancer",
            Section = "Grineer" 
        },
        ["Elite Shield Lancer Eximus"] = {
            Image = "EliteShieldLancer.png",
            Name = "Elite Shield Lancer Eximus",
            Section = "Grineer" 
        },
        ["Elite Taro Basilisk"] = {
            Image = "TaroBasiliskElite.png",
            Name = "Elite Taro Basilisk",
            Section = "Corpus" 
        },
        ["Elite Taro Harpi"] = { 
            Image = "TaroHarpiElite.png", 
            Name = "Elite Taro Harpi", 
            Section = "Corpus"
        },
        ["Elite Taro Weaver"] = { 
            Image = "TaroWeaverElite.png", 
            Name = "Elite Taro Weaver", 
            Section = "Corpus"
        },
        ["Elite Vorac Basilisk"] = {
            Image = "VoracBasiliskElite.png",
            Name = "Elite Vorac Basilisk",
            Section = "Corpus" 
        },
        ["Elite Vorac Harpi"] = { 
            Image = "VoracHarpiElite.png", 
            Name = "Elite Vorac Harpi", 
            Section = "Corpus" 
        },
        ["Elite Vorac Weaver"] = { 
            Image = "VoracWeaverElite.png", 
            Name = "Elite Vorac Weaver", 
            Section = "Corpus" 
        },
        ["Ember Specter"] = { 
         	Image = "EmberHelmet.png", 
         	Name = "Ember Specter", 
         	Section = "Anarchs" 
        },
        ["Emperor Condroc"] = { 
         	Image = "CondrocRare.png", 
         	Link = "Conservation",
         	Name = "Emperor Condroc", 
         	Section = "Unaffiliated" 
        },
        ["Equinox Specter"] = { 
         	Image = "EquinoxHelmet.png", 
         	Name = "Equinox Specter", 
         	Section = "Orokin" 
        },
        ["Errant Specter"] = { 
         	Image = "ErrantSpecter.png", 
         	Name = "Errant Specter", 
         	Section = "Corpus" 
        },
        ["Eviscerator"] = {
            Image = "EliteShotgunLancerAvatar.png",
            Name = "Eviscerator",
            Section = "Grineer" 
        },
        ["Eviscerator Eximus"] = {
            Image = "EliteShotgunLancerAvatar.png",
            Name = "Eviscerator Eximus",
            Section = "Grineer" 
        },
        ["Excalibur Specter"] = { 
         	Image = "ExcaliburHelmet.png", 
         	Name = "Excalibur Specter", 
         	Section = "Orokin" 
        },
        ["Executioner Dhurnam"] = { 
         	Image = "GrineerHeavy.png", 
         	Name = "Executioner Dhurnam", 
         	Section = "Grineer" 
        },
        ["Executioner Dok Thul"] = {
            Image = "GrineerHealer.png",
            Name = "Executioner Dok Thul",
            Section = "Grineer" 
        },
        ["Executioner Garesh"] = { 
         	Image = "GrineerCharger.png", 
         	Name = "Executioner Garesh", 
         	Section = "Grineer" 
        },
        ["Executioner Gorth"] = {
            Image = "GrineerTank.png",
            Name = "Executioner Gorth",
            Section = "Grineer" 
        },
        ["Executioner Harkonar"] = {
            Image = "GrineerSniper.png",
            Name = "Executioner Harkonar",
            Section = "Grineer" 
        },
        ["Executioner Nok"] = { 
         	Image = "GrineerGrunt.png", 
         	Name = "Executioner Nok", 
         	Section = "Grineer" 
        },
        ["Executioner Reth"] = { 
         	Image = "GrineerEngineer.png", 
         	Name = "Executioner Reth", 
         	Section = "Grineer" 
        },
        ["Executioner Vay Molta"] = {
            Image = "GrineerHellion.png",
            Name = "Executioner Vay Molta",
            Section = "Grineer" 
        },
        ["Executioner Zura"] = {
            Image = "GrineerBeastMaster.png",
            Name = "Executioner Zura",
            Section = "Grineer" 
        },
        ["Exo Butcher"] = {
            Image = "ExoButcher.png",
            Name = "Exo Butcher",
            Section = "Grineer" 
        },
        ["Exo Butcher Eximus"] = {
            Image = "ExoButcher.png",
            Name = "Exo Butcher Eximus",
            Section = "Grineer"
        },
        ["Exo Carabus"] = {
            Image = "ExoCarabus.png",
            Name = "Exo Carabus",
            Section = "Corpus"
        },
        ["Exo Cutter"] = { 
          	Image = "ExoCutter.png", 
          	Name = "Exo Cutter", 
          	Section = "Grineer" 
        },
        ["Exo Cutter (2)"] = {
            Caption = "Uranus",
            Image = "ExoCutter.png",
            Name = "Exo Cutter",
            Section = "Grineer"
        },
        ["Exo Elite Lancer"] = { 
         	Image = "ExoEliteLancer.png", 
         	Name = "Exo Elite Lancer", 
         	Section = "Grineer" 
        },
        ["Exo Elite Lancer Eximus"] = {
            Image = "ExoEliteLancer.png",
            Name = "Exo Elite Lancer Eximus",
            Section = "Grineer"
        },
        ["Exo Eviscerator"] = { 
         	Image = "ExoEviscerator.png", 
         	Name = "Exo Eviscerator", 
         	Section = "Grineer" 
        },
        ["Exo Eviscerator Eximus"] = {
            Image = "ExoEviscerator.png",
            Name = "Exo Eviscerator Eximus",
            Section = "Grineer"
        },
        ["Exo Flak"] = { 
         	Image = "ExoFlak.png", 
         	Name = "Exo Flak", 
         	Section = "Grineer"
        },
        ["Exo Flak (2)"] = {
            Caption = "Uranus",
            Image = "ExoFlak.png",
            Name = "Exo Flak",
            Section = "Grineer"
        },
        ["Exo Gokstad Crewship"] = {
            Image = "ExoGokstadCrewship.png",
            Name = "Exo Gokstad Crewship",
            Section = "Grineer" 
        },
        ["Exo Gokstad Officer"] = {
            Image = "ExoGokstadOfficer.png",
            Name = "Exo Gokstad Officer",
            Section = "Grineer" 
        },
        ["Exo Gokstad Officer Eximus"] = {
            Image = "ExoGokstadOfficer.png",
            Name = "Exo Gokstad Officer Eximus",
            Section = "Grineer"
        },
        ["Exo Gokstad Pilot"] = { 
         	Image = "ExoGokstadPilot.png", 
         	Name = "Exo Gokstad Pilot", 
         	Section = "Grineer" 
        },
        ["Exo Gokstad Pilot Eximus"] = {
            Image = "ExoGokstadPilot.png",
            Name = "Exo Gokstad Pilot Eximus",
            Section = "Grineer"
        },
        ["Exo Outrider"] = { 
         	Image = "ExoOutrider.png", 
         	Name = "Exo Outrider", 
         	Section = "Grineer" 
        },
        ["Exo Outrider (2)"] = {
            Caption = "Uranus",
            Image = "ExoOutrider.png",
            Name = "Exo Outrider",
            Section = "Grineer"
        },
        ["Exo Raider"] = { 
         	Image = "ExoRaider.png", 
         	Name = "Exo Raider", 
         	Section = "Grineer" 
        },
        ["Exo Raider Carver"] = { 
         	Image = "ExoRaiderCarver.png", 
         	Name = "Exo Raider Carver", 
         	Section = "Grineer" 
        },
        ["Exo Raider Carver Eximus"] = {
            Image = "ExoRaiderCarver.png",
            Name = "Exo Raider Carver Eximus",
            Section = "Grineer"
        },
        ["Exo Raider Eviscerator"] = {
            Image = "ExoRaiderEviscerator.png",
            Name = "Exo Raider Eviscerator",
            Section = "Grineer" 
        },
        ["Exo Raider Eviscerator Eximus"] = {
            Image = "ExoRaiderEviscerator.png",
            Name = "Exo Raider Eviscerator Eximus",
            Section = "Grineer"
        },
        ["Exo Raider Eximus"] = {
            Image = "ExoRaider.png",
            Name = "Exo Raider Eximus",
            Section = "Grineer"
        },
        ["Exo Ramsled"] = { 
         	Image = "Ramsled.png", 
         	Name = "Exo Ramsled", 
         	Section = "Grineer" 
        },
        ["Exo Roller Sentry"] = { 
         	Image = "ExoRollerSentry.png", 
         	Name = "Exo Roller Sentry", 
         	Section = "Grineer" 
        },
        ["Exo Roller Sentry Eximus"] = {
            Image = "ExoRollerSentry.png",
            Name = "Exo Roller Sentry Eximus",
            Section = "Grineer"
        },
        ["Exo Supressor"] = { 
         	Image = "ExoSupressor.png", 
         	Name = "Exo Supressor", 
         	Section = "Grineer" 
        },
        ["Exo Supressor Eximus"] = {
            Image = "ExoSupressor.png",
            Name = "Exo Supressor Eximus",
            Section = "Grineer"
        },
        ["Exo Taktis"] = { 
         	Image = "ExoTaktis.png", 
         	Name = "Exo Taktis", 
         	Section = "Grineer" 
        },
        ["Exploiter Orb"] = { 
         	Image = "ExploiterOrb.png", 
         	Name = "Exploiter Orb", 
         	Section = "Corpus" 
        },
        ["Feral Diploid"] = { 
         	Image = "FeralDiploid.png", 
         	Name = "Feral Diploid", 
         	Section = "Infestation" 
        },
        ["Feral Diploid Eximus"] = {
            Image = "FeralDiploid.png",
            Name = "Feral Diploid Eximus",
            Section = "Infestation" 
        },
        ["Feral Diploid Rex"] = {
            Image = "FeralDiploidRex.png",
            Name = "Feral Diploid Rex",
            Section = "Infestation" 
        },
        ["Feyarch Specter"] = { 
         	Image = "FeyarchOberon.png", 
         	Name = "Feyarch Specter", 
         	Section = "Orokin" 
        },
        ["Fire-Veined Stover"] = {
            Image = "StoverRare.png",
            Link = "Conservation",
            Name = "Fire-Veined Stover",
            Section = "Unaffiliated" 
        },
        ["Flameblade"] = {
            Image = "BlowtorchSawmanAvatar.png",
            Name = "Flameblade",
            Section = "Grineer" 
        },
        ["Flossy Sawgaw"] = { 
         	Image = "SnowBirdCommon.png", 
         	Link = "Conservation",
         	Name = "Flossy Sawgaw", 
         	Section = "Unaffiliated" 
        },
        ["Fog Comba"] = { 
         	Image = "FogComba.png", 
         	Name = "Fog Comba", 
         	Section = "Corpus" 
        },
        ["Fog Scrambus"] = {
            Image = "FogScrambus.png",
            Name = "Fog Scrambus",
            Section = "Corpus" 
        },
        ["Fornax Vulchie"] = {
            Image = "FornaxVulchie.png",
            Name = "Fornax Vulchie",
            Section = "Fornax Drowners"
        },
        ["Fortress Scanner"] = { 
         	Image = "FortressScanner.png", 
         	Name = "Fortress Scanner", 
         	Section = "Grineer" 
        },
        ["Frigate"] = {
            Image = "CrpShipLaser.png",
            Name = "Frigate",
            Section = "Corpus" 
        },
        ["Frigate Eximus"] = {
            Image = "CrpShipLaser.png",
            Name = "Frigate Eximus",
            Section = "Corpus" 
        },
        ["Frogmouthed Sawgaw"] = {
            Image = "SnowBirdRare.png",
            Link = "Conservation",
            Name = "Frogmouthed Sawgaw",
            Section = "Unaffiliated" 
        },
        ["Frontier Bailiff"] = {
            Image = "FrontierBailiff.png",
            Name = "Frontier Bailiff",
            Section = "Grineer" 
        },
        ["Frontier Bailiff Eximus"] = {
            Image = "FrontierBailiff.png",
            Name = "Frontier Bailiff Eximus",
            Section = "Grineer" 
        },
        ["Frontier Butcher"] = { 
         	Image = "ForestButcher.png", 
         	Name = "Frontier Butcher", 
         	Section = "Grineer" 
        },
        ["Frontier Butcher Eximus"] = {
            Image = "ForestButcher.png",
            Name = "Frontier Butcher Eximus",
            Section = "Grineer" 
        },
        ["Frontier Eviscerator"] = {
            Image = "ForestEviscerator.png",
            Name = "Frontier Eviscerator",
            Section = "Grineer" 
        },
        ["Frontier Eviscerator Eximus"] = {
            Image = "ForestEviscerator.png",
            Name = "Frontier Eviscerator Eximus",
            Section = "Grineer" 
        },
        ["Frontier Heavy Gunner"] = {
            Image = "ForestHeavyGunner.png",
            Name = "Frontier Heavy Gunner",
            Section = "Grineer" 
        },
        ["Frontier Heavy Gunner Eximus"] = {
            Image = "ForestHeavyGunner.png",
            Name = "Frontier Heavy Gunner Eximus",
            Section = "Grineer" 
        },
        ["Frontier Hellion"] = { 
         	Image = "ForestHellion.png", 
         	Name = "Frontier Hellion", 
         	Section = "Grineer" 
        },
        ["Frontier Hellion Eximus"] = { 
         	Image = "ForestHellion.png", 
         	Name = "Frontier Hellion Eximus", 
         	Section = "Grineer" 
        },
        ["Frontier Lancer"] = { 
         	Image = "ForestLancer.png", 
         	Name = "Frontier Lancer", 
         	Section = "Grineer" 
        },
        ["Frontier Lancer Eximus"] = {
            Image = "ForestLancer.png",
            Name = "Frontier Lancer Eximus",
            Section = "Grineer" 
        },
        ["Frontier Regulator"] = {
            Image = "ForestRegulator.png",
            Name = "Frontier Regulator",
            Section = "Grineer" 
        },
        ["Frontier Seeker"] = { 
         	Image = "ForestSeeker.png", 
         	Name = "Frontier Seeker", 
         	Section = "Grineer" 
        },
        ["Frontier Seeker Eximus"] = {
            Image = "ForestSeeker.png",
            Name = "Frontier Seeker Eximus",
            Section = "Grineer" 
        },
        ["Frontier Trooper"] = {
            Image = "Frontier_Trooper.png",
            Name = "Frontier Trooper",
            Section = "Grineer" 
        },
        ["Frontier Trooper Eximus"] = {
            Image = "Frontier_Trooper.png",
            Name = "Frontier Trooper Eximus",
            Section = "Grineer" 
        },
        ["Frost Specter"] = { 
         	Image = "FrostHelmet.png", 
         	Name = "Frost Specter", 
         	Section = "Orokin" 
        },
        ["Frozen Infested Hive"] = {
            Image = "InfestedHiveA.png",
            Name = "Frozen Infested Hive",
            Section = "Infestation" 
        },
        ["Fuming Dax Stover"] = {
            Image = "StoverUncommon.png",
            Link = "Conservation",
            Name = "Fuming Dax Stover",
            Section = "Unaffiliated" 
        },
        ["Fusion MOA"] = {
            Image = "MoaFusion.png",
            Name = "Fusion MOA",
            Section = "Corpus" 
        },
        ["Fusion MOA Eximus"] = {
            Image = "MoaFusion.png",
            Name = "Fusion MOA Eximus",
            Section = "Corpus" 
        },
        ["Garv"] = { 
         	Image = "Garv.png", 
         	Name = "Garv", 
         	Section = "Grineer" 
        },
        ["Gas Infested Hive"] = {
            Image = "InfestedHiveB.png",
            Name = "Gas Infested Hive",
            Section = "Infestation" 
        },
        ["General Sargas Ruk"] = {
            Image = "SargasRukAvatarNew.png",
            Name = "General Sargas Ruk",
            Section = "Grineer" 
        },
        ["Ghost Kuaka"] = { 
         	Image = "KuakaCommon.png", 
         	Link = "Conservation",
         	Name = "Ghost Kuaka", 
         	Section = "Unaffiliated" 
        },
        ["Ghoul Auger"] = { 
         	Image = "GhoulDrillSergeant.png", 
         	Name = "Ghoul Auger", 
         	Section = "Grineer" 
        },
        ["Ghoul Auger Alpha"] = {
            Image = "GhoulDrillSergeantVip.png",
            Name = "Ghoul Auger Alpha",
            Section = "Grineer" 
        },
        ["Ghoul Devourer"] = { 
         	Image = "GhoulDevourer.png", 
         	Name = "Ghoul Devourer", 
         	Section = "Grineer" 
        },
        ["Ghoul Expired"] = {
            Image = "GhoulExpired.png",
            Name = "Ghoul Expired",
            Section = "Grineer" 
        },
        ["Ghoul Expired Deserter"] = {
            Image = "GhoulRescueTarget.png",
            Link = "Ghoul Expired",
            Name = "Ghoul Expired Deserter",
            Section = "Other" 
        },
        ["Ghoul Rictus"] = {
            Image = "GhoulSawman.png",
            Name = "Ghoul Rictus",
            Section = "Grineer" 
        },
        ["Ghoul Rictus Alpha"] = {
            Image = "GhoulSawmanVIP.png",
            Name = "Ghoul Rictus Alpha",
            Section = "Grineer" 
        },
        ["Ghoul Target"] = {
            Image = "GhoulSawmanVIP.png",
            Name = "Ghoul Target",
            Section = "Grineer" 
        },
        ["Glacik Commander"] = { 
         	Image = "GlacikCommander.png", 
         	Name = "Glacik Commander", 
         	Section = "Grineer" 
        },
        ["Gox"] = { 
         	Image = "CrpCombatPod.png", 
         	Name = "Gox", 
         	Section = "Corpus" 
        },
        ["Green Velocipod"] = {
            Image = "GreenVelocipod.png",
            Link = "Conservation",
            Name = "Green Velocipod",
            Section = "Unaffiliated" 
        },
        ["Grineer Manic"] = { 
         	Image = "GrineerManic.png", 
         	Name = "Grineer Manic", 
         	Section = "Grineer" 
        },
        ["Grineer Power Carrier"] = {
            Image = "PowercellLancer.png",
            Name = "Grineer Power Carrier",
            Section = "Grineer" 
        },
        ["Grineer Target"] = {
            Image = "GrineerCaptureTarget.png",
            Name = "Grineer Target",
            Section = "Grineer" 
        },
        ["Grineer Warden"] = { 
         	Image = "DEGrineerWarden.png", 
         	Name = "Grineer Warden", 
         	Section = "Grineer" 
        },
        ["Grineer Warden Eximus"] = {
            Image = "DEGrineerWarden.png",
            Name = "Grineer Warden Eximus",
            Section = "Grineer" 
        },
        ["Gruzzling"] = {
            Image = "Gruzzling.png",
            Name = "Gruzzling",
            Section = "The Murmur"
        },
        ["Gruzzling Eximus"] = {
            Image = "Gruzzling.png",
            Name = "Gruzzling Eximus",
            Section = "The Murmur"
        },
        ["Guardsman"] = { 
         	Image = "GrineerProsecutor.png", 
         	Name = "Guardsman", 
         	Section = "Grineer" 
        },
        ["Gyre Butcher"] = {
            Image = "GyreButcher.png",
            Name = "Gyre Butcher",
            Section = "Grineer" 
        },
        ["Gyre Butcher Eximus"] = {
            Image = "GyreButcher.png",
            Name = "Gyre Butcher Eximus",
            Section = "Grineer"
        },
        ["Gyre Cutter"] = { 
         	Image = "GyreCutter.png", 
         	Name = "Gyre Cutter", 
         	Section = "Grineer" 
        },
        ["Gyre Elite Lancer"] = {
            Image = "GyreEliteLancer.png",
            Name = "Gyre Elite Lancer",
            Section = "Grineer" 
        },
        ["Gyre Elite Lancer Eximus"] = {
            Image = "GyreEliteLancer.png",
            Name = "Gyre Elite Lancer Eximus",
            Section = "Grineer"
        },
        ["Gyre Eviscerator"] = { 
         	Image = "GyreEviscerator.png", 
         	Name = "Gyre Eviscerator", 
         	Section = "Grineer" 
        },
        ["Gyre Eviscerator Eximus"] = {
            Image = "GyreEviscerator.png",
            Name = "Gyre Eviscerator Eximus",
            Section = "Grineer"
        },
        ["Gyre Flak"] = { 
         	Image = "GyreFlak.png", 
         	Name = "Gyre Flak", 
         	Section = "Grineer" 
        },
        ["Gyre Gokstad Crewship"] = {
            Image = "GyreGokstadCrewship.png",
            Name = "Gyre Gokstad Crewship",
            Section = "Grineer" 
        },
        ["Gyre Gokstad Officer"] = {
            Image = "GyreGokstadOfficer.png",
            Name = "Gyre Gokstad Officer",
            Section = "Grineer" 
        },
        ["Gyre Gokstad Officer Eximus"] = {
            Image = "GyreGokstadOfficer.png",
            Name = "Gyre Gokstad Officer Eximus",
            Section = "Grineer"
        },
        ["Gyre Gokstad Pilot"] = {
            Image = "GyreGokstadPilot.png",
            Name = "Gyre Gokstad Pilot",
            Section = "Grineer" 
        },
        ["Gyre Gokstad Pilot Eximus"] = {
            Image = "GyreGokstadPilot.png",
            Name = "Gyre Gokstad Pilot Eximus",
            Section = "Grineer"
        },
        ["Gyre Hyena"] = {
            Image = "GyreHyena.png",
            Name = "Gyre Hyena",
            Section = "Corpus" 
        },
        ["Gyre Outrider"] = { 
         	Image = "GyreOutrider.png", 
         	Name = "Gyre Outrider", 
         	Section = "Grineer" 
        },
        ["Gyre Raider"] = { 
         	Image = "GyreRaider.png", 
         	Name = "Gyre Raider", 
         	Section = "Grineer" 
        },
        ["Gyre Raider Carver"] = {
            Image = "GyreRaiderCarver.png",
            Name = "Gyre Raider Carver",
            Section = "Grineer" 
        },
        ["Gyre Raider Carver Eximus"] = {
            Image = "GyreRaiderCarver.png",
            Name = "Gyre Raider Carver Eximus",
            Section = "Grineer"
        },
        ["Gyre Raider Eviscerator"] = {
            Image = "GyreRaiderEviscerator.png",
            Name = "Gyre Raider Eviscerator",
            Section = "Grineer" 
        },
        ["Gyre Raider Eviscerator (2)"] = {
            Caption = "Saturn",
            Image = "GyreRaiderEviscerator.png",
            Name = "Gyre Raider Eviscerator",
            Section = "Grineer"
        },
        ["Gyre Raider Eviscerator Eximus"] = {
            Image = "GyreRaiderEviscerator.png",
            Name = "Gyre Raider Eviscerator Eximus",
            Section = "Grineer"
        },
        ["Gyre Raider Eximus"] = {
            Image = "GyreRaider.png",
            Name = "Gyre Raider Eximus",
            Section = "Grineer"
        },
        ["Gyre Ramsled"] = { 
          	Image = "Ramsled.png", 
          	Name = "Gyre Ramsled", 
          	Section = "Grineer" 
        },
        ["Gyre Roller Sentry"] = { 
            Image = "GyreRollerSentry.png", 
            Name = "Gyre Roller Sentry", 
            Section = "Grineer" 
        },
        ["Gyre Roller Sentry Eximus"] = {
            Image = "GyreRollerSentry.png",
            Name = "Gyre Roller Sentry Eximus",
            Section = "Grineer"
        },
        ["Gyre Supressor"] = { 
         	Image = "GyreSupressor.png", 
         	Name = "Gyre Supressor", 
         	Section = "Grineer" 
        },
        ["Gyre Supressor Eximus"] = {
            Image = "GyreSupressor.png",
            Name = "Gyre Supressor Eximus",
            Section = "Grineer"
        },
        ["Gyre Taktis"] = { 
         	Image = "GyreTaktis.png", 
         	Name = "Gyre Taktis", 
         	Section = "Grineer" 
        },
        ["Gyrix"] = { 
         	Image = "Gyrix.png", 
         	Name = "Gyrix", 
         	Section = "Sentient" 
        },
        ["Hacked Drone"] = { 
         	Image = "EidolonHackableDrone.png", 
         	Name = "Hacked Drone", 
         	Section = "Other" 
        },
        ["Heavy Gunner"] = {
            Image = "HeavyFemaleGrineerAvatar.png",
            Name = "Heavy Gunner",
            Section = "Grineer" 
        },
        ["Heavy Gunner Eximus"] = {
            Image = "HeavyFemaleGrineerAvatar.png",
            Name = "Heavy Gunner Eximus",
            Section = "Grineer" 
        },
        ["Hellion"] = {
            Image = "HellionDE.png",
            Name = "Hellion",
            Section = "Grineer" 
        },
        ["Hellion Dargyn"] = { 
         	Image = "GrnSkiffMissile.png", 
         	Name = "Hellion Dargyn", 
         	Section = "Grineer" 
        },
        ["Hellion Dargyn (2)"] = {
            Caption = "Kuva Wytch",
            Image = "GrnSkiffMissile.png",
            Name = "Hellion Dargyn",
            Section = "Grineer"
        },
        ["Hellion Dargyn Eximus"] = {
            Image = "GrnSkiffMissile.png",
            Name = "Hellion Dargyn Eximus",
            Section = "Grineer" 
        },
        ["Hellion Dargyn Eximus (2)"] = {
            Caption = "Kuva Wytch",
            Image = "GrnSkiffMissile.png",
            Name = "Hellion Dargyn Eximus",
            Section = "Grineer"
        },
        ["Hellion Power Carrier"] = {
            Image = "HellionDE.png",
            Name = "Hellion Power Carrier",
            Section = "Grineer" 
        },
        ["Hemocyte"] = { 
          	Image = "EidolonLephantis.png", 
          	Name = "Hemocyte", 
          	Section = "Infestation" 
        },
        ["Hokra-Ruuv"] = {
            Image = "HokraRuuv.png",
            Name = "Hokra-Ruuv",
            Section = "Fornax Drowners"
        },
        ["Hokra-Skoth"] = {
            Image = "HokraSkoth.png",
            Name = "Hokra-Skoth",
            Section = "Fornax Drowners"
        },
        ["Hokra-Sten"] = {
            Image = "HokraSten.png",
            Name = "Hokra-Sten",
            Section = "Fornax Drowners"
        },
        ["Hokra-Vekk"] = {
            Image = "HokraVekk.png",
            Name = "Hokra-Vekk",
            Section = "Fornax Drowners"
        },
        ["Hokra-Zef"] = {
            Image = "HokraZef.png",
            Name = "Hokra-Zef",
            Section = "Fornax Drowners"
        },
--        ["Hollow Thrax Centurion"] = {
--            Image = "EclipseThraxCenturion.png",
--            Name = "Hollow Thrax Centurion",
--            Section = "Unaffiliated" 
--        },
        ["Horrasque Stormer"] = {
            Image = "HorrasqueRare.png",
            Link = "Conservation",
            Name = "Horrasque Stormer",
            Section = "Unaffiliated" 
        },
--        ["Hostage"] = {
--            Image = "NokkoBaseCitizenRescueTarget.png",
--            Name = "Hostage",
--            Section = "Other" 
--        },
        ["Howler Undazoa"] = { 
         	Image = "HowlerUndazoa.png", 
         	Link = "Conservation",
         	Name = "Howler Undazoa", 
         	Section = "Unaffiliated" 
        },
        ["Hyekka"] = { 
         	Image = "CombatCatbrow.png", 
         	Name = "Hyekka", 
         	Section = "Grineer" 
        },
        ["Hurling Fragment"] = {
            Image = "HurlingFragment.png",
            Name = "Hurling Fragment",
            Section = "The Murmur" 
        },
        ["Hyekka Master"] = {
            Image = "CatMaster.png",
            Name = "Hyekka Master",
            Section = "Grineer" 
        },
        ["Hyena LN2"] = { 
         	Image = "DEHyenaLN2.png", 
         	Name = "Hyena LN2", 
         	Section = "Corpus" 
        },
        ["Hyena NG"] = { 
         	Image = "DEHyenaNg.png", 
         	Name = "Hyena NG", 
         	Section = "Corpus" 
        },
        ["Hyena PB"] = {
            Image = "DEHyenaPb.png",
            Name = "Hyena PB",
            Section = "Corpus" 
        },
        ["Hyena TH"] = {
            Image = "DEHyenaTh.png",
            Name = "Hyena TH",
            Section = "Corpus" 
        },
        ["Icemire Hyena"] = {
            Image = "IcemireHyena.png",
            Name = "Icemire Hyena",
            Section = "Corpus" 
        },
        ["Icemire Hyena (2)"] = {
            Caption = "Deepmines",
            Image = "IcemireHyena.png",
            Name = "Icemire Hyena",
            Section = "Corpus" 
        },
        ["Infested Mesa"] = { 
         	Image = "RogueGunslinger.png", 
         	Name = "Infested Mesa", 
         	Section = "Infestation" 
        },
        ["Infested Oni"] = { 
         	Image = "AshenBigAvatar.png", 
         	Name = "Infested Oni", 
         	Section = "Infestation" 
        },
        ["Infested Ramsled"] = {
            Image = "CorpusRamsled.png",
            Name = "Infested Ramsled",
            Section = "Other"
        },
        ["Ionyx"] = { 
         	Image = "Ionyx.png", 
         	Name = "Ionyx", 
         	Section = "Sentient" 
        },
        ["Isolator Bursa"] = { 
         	Image = "RiotMoaDispersion.png", 
         	Name = "Isolator Bursa", 
         	Section = "Corpus" 
        },
        ["J3 Jordas Golem"] = { 
         	Image = "J3GolemRaid.png", 
         	Name = "J3 Jordas Golem", 
         	Section = "Infestation" 
        },
        ["Jackal"] = { 
         	Image = "QuadJackal.png", 
         	Name = "Jackal", 
         	Section = "Corpus" 
        },
        ["Jackal Eximus"] = {
            Caption = "Terra",
            Image = "CodexAccurateJackalTerraEximus.png",
            Link = "Terra Jackal",
            Name = "Jackal Eximus",
            Section = "Corpus" 
        },
        ["Jad Teran"] = { 
         	Image = "CCTeamBDisruptorAgent.png", 
         	Name = "Jad Teran", 
         	Section = "Corpus" 
        },
        ["Jeldrin"] = {
            Image = "Jeldrin.png",
            Name = "Jeldrin",
            Section = "Fornax Drowners"
        },
        ["Jeldrin & Zoff"] = {
            Image = "Jeldrin&Zoff.png",
            Name = "Jeldrin & Zoff",
            Section = "Fornax Drowners"
        },
        ["Jen Dro"] = { 
          	Image = "CCTeamCDeceptionAgent.png", 
          	Name = "Jen Dro", 
          	Section = "Corpus" 
        },
        ["Jordas Golem"] = {
            Image = "J3Golem.png",
            Name = "Jordas Golem",
            Section = "Infestation" 
        },
        ["Juggernaut"] = { 
         	Image = "Juggernaut.png", 
         	Name = "Juggernaut", 
         	Section = "Infestation" 
        },
        ["Juggernaut Behemoth"] = {
            Image = "JuggernautBoss.png",
            Name = "Juggernaut Behemoth",
            Section = "Infestation" 
        },
        ["Juno Crewman"] = { 
         	Image = "JunoCrewman.png", 
         	Name = "Juno Crewman", 
         	Section = "Corpus" 
        },
        ["Juno Crewman Eximus"] = { 
         	Image = "JunoCrewman.png", 
         	Name = "Juno Crewman Eximus", 
         	Section = "Corpus" 
        },
        ["Juno Dera MOA"] = { 
         	Image = "JunoDeraMOA.png", 
         	Name = "Juno Dera MOA", 
         	Section = "Corpus" 
        },
        ["Juno Dera MOA Eximus"] = { 
         	Image = "JunoDeraMOA.png", 
         	Name = "Juno Dera MOA Eximus", 
         	Section = "Corpus" 
        },
        ["Juno Disc MOA"] = { 
          	Image = "JunoDiscMOA.png", 
          	Name = "Juno Disc MOA", 
          	Section = "Corpus" 
        },
        ["Juno Disc MOA Eximus"] = { 
         	Image = "JunoDiscMOA.png", 
         	Name = "Juno Disc MOA Eximus", 
         	Section = "Corpus" 
        },
        ["Juno Elite Crewman"] = {
            Image = "JunoEliteCrewman.png",
            Name = "Juno Elite Crewman",
            Section = "Corpus" 
        },
        ["Juno Elite Crewman Eximus"] = {
            Image = "JunoEliteCrewman.png",
            Name = "Juno Elite Crewman Eximus",
            Section = "Corpus" 
        },
        ["Juno Fog Comba"] = { 
         	Image = "JunoFogComba.png", 
         	Name = "Juno Fog Comba", 
         	Section = "Corpus" 
        },
        ["Juno Fog Comba Eximus"] = { 
         	Image = "JunoFogComba.png", 
         	Name = "Juno Fog Comba Eximus", 
         	Section = "Corpus" 
        },
        ["Juno Geminex MOA"] = { 
         	Image = "JunoGeminexMOA.png", 
         	Name = "Juno Geminex MOA", 
         	Section = "Corpus" 
        },
--        ["Juno Geminex MOA (2)"] = {
--            Image = "JunoGeminexMOA.png",
--            Caption = "Duplicate entry",
--            Name = "Juno Geminex MOA",
--            Section = "Corpus" 
--        },
        ["Juno Geminex MOA Eximus"] = {
            Image = "JunoGeminexMOA.png",
            Name = "Juno Geminex MOA Eximus",
            Section = "Corpus" 
        },
        ["Juno Glaxion MOA"] = { 
         	Image = "JunoGlaxionMOA.png", 
         	Name = "Juno Glaxion MOA", 
         	Section = "Corpus" 
        },
        ["Juno Glaxion MOA Eximus"] = {
            Image = "JunoGlaxionMOA.png",
            Name = "Juno Glaxion MOA Eximus",
            Section = "Corpus" 
        },
        ["Juno Jactus Osprey"] = {
            Image = "JunoJactusOsprey.png",
            Name = "Juno Jactus Osprey",
            Section = "Corpus" 
        },
        ["Juno Jactus Osprey Eximus"] = {
            Image = "JunoJactusOsprey.png",
            Name = "Juno Jactus Osprey Eximus",
            Section = "Corpus" 
        },
        ["Juno Malleus Machinist"] = {
            Image = "JunoMalleusMachinist.png",
            Name = "Juno Malleus Machinist",
            Section = "Corpus" 
        },
        ["Juno Malleus Machinist Eximus"] = {
            Image = "JunoMalleusMachinist.png",
            Name = "Juno Malleus Machinist Eximus",
            Section = "Corpus" 
        },
        ["Juno Nul Comba"] = { 
         	Image = "JunoNulComba.png", 
         	Name = "Juno Nul Comba", 
         	Section = "Corpus" 
        },
        ["Juno Nul Comba Eximus"] = { 
         	Image = "JunoNulComba.png", 
         	Name = "Juno Nul Comba Eximus", 
         	Section = "Corpus" 
        },
        ["Juno Nullifier Crewman"] = {
            Image = "JunoNullifierCrewman.png",
            Name = "Juno Nullifier Crewman",
            Section = "Corpus" 
        },
        ["Juno Nullifier Crewman Eximus"] = {
            Image = "JunoNullifierCrewman.png",
            Name = "Juno Nullifier Crewman Eximus",
            Section = "Corpus" 
        },
        ["Juno Oxium Osprey"] = { 
            Image = "JunoOxiumOsprey.png", 
            Name = "Juno Oxium Osprey", 
            Section = "Corpus"
        },
        ["Juno Sap Comba"] = { 
            Image = "JunoSapComba.png", 
            Name = "Juno Sap Comba", 
            Section = "Corpus"
        },
        ["Juno Sap Comba Eximus"] = { 
            Image = "JunoSapComba.png", 
            Name = "Juno Sap Comba Eximus", 
            Section = "Corpus"
        },
        ["Juno Sapper MOA"] = { 
            Image = "JunoSapperMOA.png", 
            Name = "Juno Sapper MOA", 
            Section = "Corpus"
        },
        ["Juno Shield Osprey"] = {
            Image = "JunoShieldOsprey.png",
            Name = "Juno Shield Osprey",
            Section = "Corpus" 
        },
        ["Juno Shield Osprey Eximus"] = {
            Image = "JunoShieldOsprey.png",
            Name = "Juno Shield Osprey Eximus",
            Section = "Corpus" 
        },
        ["Juno Slo Comba"] = { 
            Image = "JunoSloComba.png", 
            Name = "Juno Slo Comba", 
            Section = "Corpus"
        },
        ["Juno Slo Comba Eximus"] = { 
            Image = "JunoSloComba.png", 
            Name = "Juno Slo Comba Eximus", 
            Section = "Corpus"
        },
        ["Juno Sniper Crewman"] = {
            Image = "JunoSniperCrewman.png",
            Name = "Juno Sniper Crewman",
            Section = "Corpus" 
        },
        ["Juno Sniper Crewman Eximus"] = {
            Image = "JunoSniperCrewman.png",
            Name = "Juno Sniper Crewman Eximus",
            Section = "Corpus" 
        },
        ["Juno Tech"] = { 
         	Image = "JunoTech.png", 
         	Name = "Juno Tech", 
         	Section = "Corpus" 
        },
        ["Juno Tech Eximus"] = { 
         	Image = "JunoTech.png", 
         	Name = "Juno Tech Eximus", 
         	Section = "Corpus" 
        },
        ["Kavat"] = {
            Image = "FeralCatbrow.png",
            Link = "Feral Kavat",
            Name = "Kavat",
            Section = "Unaffiliated" 
        },
        ["Kavor Defector 1"] = {
            Image = "CodexKavorDefector1.png",
            Name = "Kavor Defector",
            Section = "Grineer" 
        },
        ["Kavor Defector 2"] = {
            Image = "CodexKavorDefector2.png",
            Name = "Kavor Defector",
            Section = "Grineer" 
        },
        ["Kavor Defector 3"] = {
            Image = "CodexKavorDefector3.png",
            Name = "Kavor Defector",
            Section = "Grineer" 
        },
        ["Kavor Defector 4"] = {
            Image = "CodexKavorDefector4.png",
            Name = "Kavor Defector",
            Section = "Grineer" 
        },
        ["Kela De Thaym"] = { 
         	Image = "KelaDeThaym.png", 
         	Name = "Kela De Thaym", 
         	Section = "Grineer" 
        },
        ["Knave Specter"] = {
            Image = "LokiKnave.png",
            Name = "Knave Specter",
            Section = "Orokin" 
        },
        ["Kosma Butcher"] = {
            Image = "KosmaButcher.png",
            Name = "Kosma Butcher",
            Section = "Grineer" 
        },
        ["Kosma Butcher Eximus"] = {
            Image = "KosmaButcher.png",
            Name = "Kosma Butcher Eximus",
            Section = "Grineer"
        },
        ["Kosma Cutter"] = { 
         	Image = "KosmaCutter.png",
         	Name = "Kosma Cutter", 
         	Section = "Grineer" 
         	
        },
        ["Kosma Elite Lancer"] = {
            Image = "KosmaEliteLancer.png",
            Name = "Kosma Elite Lancer",
            Section = "Grineer" 
        },
        ["Kosma Elite Lancer Eximus"] = {
            Image = "KosmaEliteLancer.png",
            Name = "Kosma Elite Lancer Eximus",
            Section = "Grineer"
        },
        ["Kosma Eviscerator"] = {
            Image = "KosmaEviscerator.png",
            Name = "Kosma Eviscerator",
            Section = "Grineer" 
        },
        ["Kosma Eviscerator Eximus"] = {
            Image = "KosmaEviscerator.png",
            Name = "Kosma Eviscerator Eximus",
            Section = "Grineer"
        },
        ["Kosma Flak"] = { 
         	Image = "KosmaFlak.png", 
         	Name = "Kosma Flak", 
         	Section = "Grineer" 
        },
        ["Kosma Gokstad Crewship"] = {
            Image = "KosmaGokstadCrewship.png",
            Name = "Kosma Gokstad Crewship",
            Section = "Grineer" 
        },
        ["Kosma Gokstad Crewship (2)"] = {
            Caption = "Uranus",
            Image = "KosmaGokstadCrewship.png",
            Name = "Kosma Gokstad Crewship",
            Section = "Grineer"
        },
        ["Kosma Gokstad Officer"] = {
            Image = "KosmaGokstadOfficer.png",
            Name = "Kosma Gokstad Officer",
            Section = "Grineer" 
        },
        ["Kosma Gokstad Officer Eximus"] = {
            Image = "KosmaGokstadOfficer.png",
            Name = "Kosma Gokstad Officer Eximus",
            Section = "Grineer"
        },
        ["Kosma Gokstad Pilot"] = {
            Image = "KosmaGokstadPilot.png",
            Name = "Kosma Gokstad Pilot",
            Section = "Grineer" 
        },
        ["Kosma Gokstad Pilot Eximus"] = {
            Image = "KosmaGokstadPilot.png",
            Name = "Kosma Gokstad Pilot Eximus",
            Section = "Grineer"
        },
        ["Kosma Outrider"] = { 
         	Image = "KosmaOutrider.png", 
         	Name = "Kosma Outrider", 
         	Section = "Grineer" 
        },
        ["Kosma Raider"] = { 
         	Image = "KosmaRaider.png", 
         	Name = "Kosma Raider", 
         	Section = "Grineer" 
        },
        ["Kosma Raider Carver"] = {
            Image = "KosmaRaiderCarver.png",
            Name = "Kosma Raider Carver",
            Section = "Grineer" 
        },
        ["Kosma Raider Carver Eximus"] = {
            Image = "KosmaRaiderCarver.png",
            Name = "Kosma Raider Carver Eximus",
            Section = "Grineer"
        },
        ["Kosma Raider Eviscerator"] = {
            Image = "KosmaRaiderEviscerator.png",
            Name = "Kosma Raider Eviscerator",
            Section = "Grineer" 
        },
        ["Kosma Raider Eviscerator Eximus"] = {
            Image = "KosmaRaiderEviscerator.png",
            Name = "Kosma Raider Eviscerator Eximus",
            Section = "Grineer"
        },
        ["Kosma Raider Eximus"] = {
            Image = "KosmaRaider.png",
            Name = "Kosma Raider Eximus",
            Section = "Grineer"
        },
        ["Kosma Ramsled"] = { 
         	Image = "Ramsled.png", 
         	Name = "Kosma Ramsled", 
         	Section = "Grineer" 
        },
        ["Kosma Ramsled (2)"] = {
            Caption = "Uranus",
            Image = "Ramsled.png",
            Name = "Kosma Ramsled",
            Section = "Grineer"
        },
        ["Kosma Roller Sentry"] = { 
         	Image = "KosmaRoller.png", 
         	Name = "Kosma Roller Sentry", 
         	Section = "Grineer" 
        },
        ["Kosma Roller Sentry Eximus"] = {
            Image = "KosmaRoller.png",
            Name = "Kosma Roller Sentry Eximus",
            Section = "Grineer"
        },
        ["Kosma Supressor"] = { 
         	Image = "KosmaSupressor.png", 
         	Name = "Kosma Supressor", 
         	Section = "Grineer" 
        },
        ["Kosma Supressor Eximus"] = {
            Image = "KosmaSupressor.png",
            Name = "Kosma Supressor Eximus",
            Section = "Grineer"
        },
        ["Kosma Taktis"] = { 
         	Image = "KosmaTaktis.png", 
         	Name = "Kosma Taktis", 
         	Section = "Grineer" 
        },
        ["Kubrodon Incarnadine"] = {
            Image = "KubrodonRare.png",
            Link = "Conservation",
            Name = "Kubrodon Incarnadine",
            Section = "Unaffiliated" 
        },
        ["Kubrow"] = {
            Image = "DEKubrow.png",
            Link = "Feral Kubrow",
            Name = "Kubrow",
            Section = "Unaffiliated" 
        },
        ["Kuva"] = { 
            Image = "KuvaGhost.png", 
            Name = "Kuva", 
            Section = "Grineer"
        },
        ["Kuva Bailiff"] = {
            Image = "KuvaBailiff.png",
            Name = "Kuva Bailiff",
            Section = "Grineer" 
        },
        ["Kuva Bailiff Eximus"] = {
            Image = "KuvaBailiff.png",
            Name = "Kuva Bailiff Eximus",
            Section = "Grineer" 
        },
        ["Kuva Ballista"] = {
            Image = "FortressGrineerFemale.png",
            Name = "Kuva Ballista",
            Section = "Grineer" 
        },
        ["Kuva Ballista Eximus"] = {
            Image = "FortressGrineerFemale.png",
            Name = "Kuva Ballista Eximus",
            Section = "Grineer" 
        },
        ["Kuva Bombard"] = {
            Image = "FortressRocketBombard.png",
            Name = "Kuva Bombard",
            Section = "Grineer" 
        },
        ["Kuva Bombard Eximus"] = {
            Image = "FortressRocketBombard.png",
            Name = "Kuva Bombard Eximus",
            Section = "Grineer" 
        },
        ["Kuva Butcher"] = { 
            Image = "FortressBladeSawman.png", 
            Name = "Kuva Butcher", 
            Section = "Grineer" 
        },
        ["Kuva Butcher Eximus"] = { 
            Image = "FortressBladeSawman.png", 
            Name = "Kuva Butcher Eximus", 
            Section = "Grineer" 
        },
        ["Kuva Dargyn"] = { 
            Image = "GrnSkiffMissile.png", 
            Name = "Kuva Dargyn", 
            Section = "Grineer"
        },
        ["Kuva Drahk"] = { 
            Image = "GrnArmoredKubrow.png", 
            Name = "Kuva Drahk", 
            Section = "Grineer"
        },
        ["Kuva Drahk Master"] = {
            Image = "FortressBeastMaster.png",
            Name = "Kuva Drahk Master",
            Section = "Grineer" 
        },
        ["Kuva Elite Lancer"] = {
            Image = "FortressEliteRifleLancer.png",
            Name = "Kuva Elite Lancer",
            Section = "Grineer" 
        },
        ["Kuva Elite Lancer Eximus"] = {
            Image = "FortressEliteRifleLancer.png",
            Name = "Kuva Elite Lancer Eximus",
            Section = "Grineer" 
        },
        ["Kuva Eviscerator"] = {
            Image = "FortressEviseratorLancer.png",
            Name = "Kuva Eviscerator",
            Section = "Grineer" 
        },
        ["Kuva Eviscerator Eximus"] = {
            Image = "FortressEviseratorLancer.png",
            Name = "Kuva Eviscerator Eximus",
            Section = "Grineer" 
        },
        ["Kuva Flameblade"] = {
            Image = "FortressBlowtorchSawman.png",
            Name = "Kuva Flameblade",
            Section = "Grineer" 
        },
        ["Kuva Flameblade Eximus"] = {
            Image = "FortressBlowtorchSawman.png",
            Name = "Kuva Flameblade Eximus",
            Section = "Grineer" 
        },
        ["Kuva Guardian"] = { 
            Image = "RoyalGuard.png", 
            Name = "Kuva Guardian", 
            Section = "Grineer"
        },
        ["Kuva Heavy Gunner"] = {
            Image = "FortressMinigunBombard.png",
            Name = "Kuva Heavy Gunner",
            Section = "Grineer" 
        },
        ["Kuva Heavy Gunner Eximus"] = {
            Image = "FortressMinigunBombard.png",
            Name = "Kuva Heavy Gunner Eximus",
            Section = "Grineer" 
        },
        ["Kuva Hellion"] = {
            Image = "FortressJetpackMarine.png",
            Name = "Kuva Hellion",
            Section = "Grineer" 
        },
        ["Kuva Hellion Eximus"] = {
            Image = "FortressJetpackMarine.png",
            Name = "Kuva Hellion Eximus",
            Section = "Grineer" 
        },
        ["Kuva Hyekka"] = { 
            Image = "KuvaHyekka.png", 
            Name = "Kuva Hyekka", 
            Section = "Grineer"
        },
        ["Kuva Hyekka Master"] = {
            Image = "FortressCatMaster.png",
            Name = "Kuva Hyekka Master",
            Section = "Grineer" 
        },
        ["Kuva Injector"] = {
            Image = "KuvaDefenseAvatar.png",
            Link = "Defense",
            Name = "Kuva Injector",
            Section = "Other" 
        },
        ["Kuva Jester"] = { 
            Image = "Jester.png", 
            Name = "Kuva Jester", 
            Section = "Grineer"
        },
        ["Kuva Lancer"] = { 
            Image = "FortressRifleLancer.png", 
            Name = "Kuva Lancer", 
            Section = "Grineer"
        },
        ["Kuva Lancer Eximus"] = { 
            Image = "FortressRifleLancer.png", 
            Name = "Kuva Lancer Eximus", 
            Section = "Grineer"
        },
        ["Kuva Napalm"] = {
            Image = "FortressIncendiaryBombard.png",
            Name = "Kuva Napalm",
            Section = "Grineer" 
        },
        ["Kuva Napalm Eximus"] = {
            Image = "FortressIncendiaryBombard.png",
            Name = "Kuva Napalm Eximus",
            Section = "Grineer" 
        },
        ["Kuva Powerclaw"] = {
            Image = "FortressPistonSawman.png",
            Name = "Kuva Powerclaw",
            Section = "Grineer" 
        },
        ["Kuva Powerclaw Eximus"] = {
            Image = "FortressPistonSawman.png",
            Name = "Kuva Powerclaw Eximus",
            Section = "Grineer" 
        },
        ["Kuva Roller"] = { 
            Image = "RollingDroneAvatar.png", 
            Name = "Kuva Roller", 
            Section = "Grineer"
        },
        ["Kuva Roller Eximus"] = { 
            Image = "RollingDroneAvatar.png", 
            Name = "Kuva Roller Eximus", 
            Section = "Grineer"
        },
        ["Kuva Scorch"] = {
            Image = "FortressFlameLancer.png",
            Name = "Kuva Scorch",
            Section = "Grineer" 
        },
        ["Kuva Scorch Eximus"] = {
            Image = "FortressFlameLancer.png",
            Name = "Kuva Scorch Eximus",
            Section = "Grineer" 
        },
        ["Kuva Scorpion"] = {
            Image = "FortressMacheteWoman.png",
            Name = "Kuva Scorpion",
            Section = "Grineer" 
        },
        ["Kuva Scorpion Eximus"] = {
            Image = "FortressMacheteWoman.png",
            Name = "Kuva Scorpion Eximus",
            Section = "Grineer" 
        },
        ["Kuva Seeker"] = {
            Image = "FortressGrineerMarinePistol.png",
            Name = "Kuva Seeker",
            Section = "Grineer" 
        },
        ["Kuva Seeker Eximus"] = {
            Image = "FortressGrineerMarinePistol.png",
            Name = "Kuva Seeker Eximus",
            Section = "Grineer" 
        },
        ["Kuva Shield Lancer"] = {
            Image = "FortressShieldLancer.png",
            Name = "Kuva Shield Lancer",
            Section = "Grineer" 
        },
        ["Kuva Shield Lancer Eximus"] = {
            Image = "FortressShieldLancer.png",
            Name = "Kuva Shield Lancer Eximus",
            Section = "Grineer" 
        },
        ["Kuva Siphon"] = { 
            Image = "KuvaSiphon.png", 
            Name = "Kuva Siphon", 
            Section = "Grineer"
        },
        ["Kuva Trooper"] = {
            Image = "FortressShotgunLancer.png",
            Name = "Kuva Trooper",
            Section = "Grineer" 
        },
        ["Kuva Trooper Eximus"] = {
            Image = "FortressShotgunLancer.png",
            Name = "Kuva Trooper Eximus",
            Section = "Grineer" 
        },
        ["Kuva Trokarian"] = {
            Image = "KuvaTrokarian.png",
            Name = "Kuva Trokarian",
            Section = "Grineer" 
        },
        ["Kyta Raknoid"] = {
            Image = "KytaRaknoid.png",
            Name = "Kyta Raknoid",
            Section = "Corpus" 
        },
        ["Lancer"] = {
            Image = "LancerDE.png",
            Name = "Lancer",
            Section = "Grineer" 
        },
        ["Lancer Dreg"] = { 
         	Image = "GrnLaserDrone.png", 
         	Name = "Lancer Dreg", 
         	Section = "Grineer" 
        },
        ["Lancer Dreg Eximus"] = { 
         	Image = "GrnLaserDrone.png", 
         	Name = "Lancer Dreg Eximus", 
         	Section = "Grineer" 
        },
        ["Lancer Eximus"] = {
            Image = "LancerDE.png",
            Name = "Lancer Eximus",
            Section = "Grineer" 
        },
        ["Lancer Survivor"] = {
            Image = "LancerDE.png",
            Name = "Lancer Survivor",
            Section = "Grineer" 
        },
        ["Lancing Infested Hive"] = {
            Image = "InfestedHiveD.png",
            Name = "Lancing Infested Hive",
            Section = "Infestation" 
        },
        ["Latcher"] = { 
         	Image = "Latcher.png", 
         	Name = "Latcher", 
         	Section = "Grineer" 
        },
        ["Latrox Une"] = { 
         	Image = "CrewmanTech.png", 
         	Name = "Latrox Une", 
         	Section = "Corpus" 
        },
        ["Latrox Une (2)"] = {
            Caption = "Uranus",
            Image = "CrewmanTech.png",
            Name = "Latrox Une",
            Section = "Corpus"
        },
        ["Leaper"] = { 
         	Image = "LeapingRunnerAvatar.png", 
         	Name = "Leaper", 
         	Section = "Infestation" 
        },
        ["Leaper Eximus"] = {
            Image = "LeapingRunnerAvatar.png",
            Name = "Leaper Eximus",
            Section = "Infestation" 
        },
        ["Leaping Thrasher"] = {
            Image = "LeapingThrasher.png",
            Name = "Leaping Thrasher",
            Section = "Infestation" 
        },
        ["Leech Osprey"] = { 
         	Image = "OspreyLeech.png", 
         	Name = "Leech Osprey", 
         	Section = "Corpus" 
        },
        ["Leech Osprey Eximus"] = { 
         	Image = "OspreyLeech.png", 
         	Name = "Leech Osprey Eximus", 
         	Section = "Corpus" 
        },
        ["Leekter"] = { 
         	Image = "DeathSquadBrown.png", 
         	Name = "Leekter", 
         	Section = "Grineer" 
        },
        ["Lektro Commander"] = { 
         	Image = "LektroCommander.png", 
         	Name = "Lektro Commander", 
         	Section = "Grineer" 
        },
        ["Lephantis"] = { 
         	Image = "GolemFullAvatar.png", 
         	Name = "Lephantis", 
         	Section = "Infestation" 
        },
        ["Lobber Crawler"] = { 
         	Image = "GrenadeAvatar.png", 
         	Name = "Lobber Crawler", 
         	Section = "Infestation" 
        },
        ["Lobber Crawler Eximus"] = {
            Image = "GrenadeAvatar.png",
            Name = "Lobber Crawler Eximus",
            Section = "Infestation" 
        },
        ["Lockjaw & Sol"] = { 
         	Image = "CCTeamAZanukaAgent.png", 
         	Name = "Lockjaw & Sol", 
         	Section = "Corpus" 
        },
        ["Locust Drone"] = { 
         	Image = "CrpSwarmDrone.png", 
         	Name = "Locust Drone", 
         	Section = "Corpus" 
        },
        ["Loki Specter"] = { 
         	Image = "LokiHelmet.png", 
         	Name = "Loki Specter", 
         	Section = "Orokin" 
        },
        ["Ltenant Lech Kril"] = {
            Image = "BossLechKrilAvatar.png",
            Link = "Lieutenant Lech Kril",
            Name = "LT Lech Kril",
            Section = "Grineer" 
        },
        ["Lumbering Fragment"] = {
            Image = "LumberingFragment.png",
            Name = "Lumbering Fragment",
            Section = "The Murmur" 
        },
        ["Lynx"] = { 
         	Image = "CrpMiniJackal.png", 
         	Name = "Lynx", 
         	Section = "Corpus" 
        },
        ["Lynx Osprey"] = { 
         	Image = "CrpMiniJackalOsprey.png", 
         	Name = "Lynx Osprey", 
         	Section = "Corpus" 
        },
        ["Lynx Turret"] = { 
         	Image = "CrpMiniJackalTurret.png", 
         	Name = "Lynx Turret", 
         	Section = "Corpus" 
        },
        ["M-W.A.M."] = { 
         	Image = "CCTeamCMoaAgent.png", 
         	Name = "M-W.A.M.", 
         	Section = "Corpus" 
        },
        ["Machinist"] = { 
         	Image = "CorpusMachinist.png", 
         	Name = "Machinist", 
         	Section = "Corpus" 
        },
        ["Mag Specter"] = { 
         	Image = "MagHelmet.png", 
         	Name = "Mag Specter", 
         	Section = "Orokin" 
        },
        ["Maggot"] = { 
         	Image = "DEMaggot.png", 
         	Name = "Maggot", 
         	Section = "Infestation" 
        },
        ["Malice"] = {
            Image = "HeavyAcolyte.png",
            Name = "Malice",
            Section = "Stalker" 
        },
        ["Mania"] = { 
         	Image = "RogueAcolyte.png", 
         	Name = "Mania", 
         	Section = "Stalker" 
        },
        ["Manic Bombard"] = { 
         	Image = "GrineerManicBombard.png", 
         	Name = "Manic Bombard", 
         	Section = "Grineer" 
        },
        ["Manic Bombard Eximus"] = {
            Image = "GrineerManicBombard.png",
            Name = "Manic Bombard Eximus",
            Section = "Grineer" 
        },
        ["Mawbound Director"] = {
            Image = "MawboundDirector.png",
            Name = "Mawbound Director",
            Section = "Orokin"
        },
        ["Medjay Predasite"] = {
            Image = "InfestedPredatorA.png",
            Link = "Conservation",
            Name = "Medjay Predasite",
            Section = "Unaffiliated" 
        },
        ["Mesa Specter"] = { 
         	Image = "MesaHelmet.png", 
         	Name = "Mesa Specter", 
         	Section = "Anarchs" 
        },
        ["Mimic"] = { 
         	Image = "MimicSentient.png", 
         	Name = "Mimic", 
         	Section = "Sentient" 
        },
        ["Mine Osprey"] = {
            Image = "MineOspreyDE.png",
            Name = "Mine Osprey",
            Section = "Corpus" 
        },
        ["Mine Osprey Eximus"] = {
            Image = "MineOspreyDE.png",
            Name = "Mine Osprey Eximus",
            Section = "Corpus" 
        },
        ["Minima MOA"] = {
         	Image = "MinimaMOA.png", 
         	Name = "Minima MOA", 
         	Section = "Corpus" 
        },
        ["Misery"] = { 
            Image = "AreaCasterAcolyte.png", 
            Name = "Misery", 
            Section = "Stalker" 
        },
        ["Mitosid"] = { 
         	Image = "Mitosid.png", 
         	Name = "Mitosid", 
         	Section = "Infestation" 
        },
        ["Mitosid Eximus"] = { 
         	Image = "Mitosid.png", 
         	Name = "Mitosid Eximus", 
         	Section = "Infestation" 
        },
        ["Mitosid Rex"] = { 
         	Image = "MitosidRex.png", 
         	Name = "Mitosid Rex", 
         	Section = "Infestation" 
        },
        ["Mitosidus MOA"] = { 
         	Image = "MOADE.png", 
         	Link = "MOA",
         	Name = "MOA", 
         	Section = "Corpus" 
        },
        ["Mitosidus MOA Eximus"] = {
            Image = "MOADE.png",
         	Link = "MOA",
            Name = "MOA Eximus",
            Section = "Corpus" 
        },
        ["Mocking Whisper"] = {
            Image = "DoppelgangerAvatar.png",
            Name = "Mocking Whisper",
            Section = "The Murmur" 
        },
        ["Mordda Turret"] = {
            Image = "EidolonAutoMortarTurret.png",
            Name = "Mordda Turret",
            Section = "Grineer" 
        },
        ["Mutalist Alad V"] = { 
         	Image = "InfestedAladV.png", 
         	Name = "Mutalist Alad V", 
         	Section = "Infestation" 
        },
        ["Mutalist Lightning Carrier"] = {
            Image = "MutalistLightningCarrier.png",
            Name = "Mutalist Lightning Carrier",
            Section = "Infestation"
        },
        ["Mutalist Osprey"] = {
            Image = "InfestedOsprey.png",
            Name = "Mutalist Osprey",
            Section = "Infestation" 
        },
        ["Mutalist Osprey Carrier"] = {
            Image = "InfestedOsprey.png",
            Name = "Mutalist Osprey Carrier",
            Section = "Infestation" 
        },
        ["Mutalist Toxic Carrier"] = {
            Image = "MutalistToxicCarrier.png",
            Name = "Mutalist Toxic Carrier",
            Section = "Infestation"
        },
        ["Mutalist Toxic Carrier (2)"] = {
            Caption = "Duplicate entry",
            Image = "MutalistToxicCarrier.png",
            Name = "Mutalist Toxic Carrier",
            Section = "Infestation"
        },
        ["Nako Xol"] = { 
         	Image = "CCTeamARifleAgent.png", 
         	Name = "Nako Xol", 
         	Section = "Corpus" 
        },
        ["Napalm"] = {
            Image = "IncendiaryBombardAvatar.png",
            Name = "Napalm",
            Section = "Grineer" 
        },
        ["Napalm Eximus"] = {
            Image = "IncendiaryBombardAvatar.png",
            Name = "Napalm Eximus",
            Section = "Grineer" 
        },
        ["Narmer Ballista"] = {
            Image = "NarmerGrineerFemale.png",
            Name = "Narmer Ballista",
            Section = "Narmer" 
        },
        ["Narmer Bombard"] = {
            Image = "NarmerBombard.png",
            Name = "Narmer Bombard",
            Section = "Narmer" 
        },
        ["Narmer Buzzard Dropship"] = {
            Image = "NarmerVenusSmallDropship.png",
            Name = "Narmer Buzzard Dropship",
            Section = "Narmer"
        },
        ["Narmer Commander"] = {
            Image = "NarmerBossLancer.png",
            Name = "Narmer Commander",
            Section = "Narmer" 
        },
        ["Narmer Condor Dropship"] = {
            Image = "NarmerVenusDropship.png",
            Name = "Narmer Condor Dropship",
            Section = "Narmer" 
        },
        ["Narmer Corpus Tech"] = {
            Image = "NarmerCorpusTech.png",
            Name = "Narmer Corpus Tech",
            Section = "Narmer" 
        },
        ["Narmer Crewman"] = {
            Image = "NarmerCorpusRifle.png",
            Name = "Narmer Crewman",
            Section = "Narmer" 
        },
        ["Narmer Dera MOA"] = {
            Image = "NarmerCorpusDeraMoa.png",
            Name = "Narmer Dera MOA",
            Section = "Narmer" 
        },
        ["Narmer Detron Crewman"] = {
            Image = "NarmerCorpusShotgun.png",
            Name = "Narmer Detron Crewman",
            Section = "Narmer" 
        },  
        ["Narmer Disc MOA"] = {
            Image = "NarmerCorpusDiscMoa.png",
            Name = "Narmer Disc MOA",
            Section = "Narmer" 
        },
        ["Narmer Flameblade"] = {
            Image = "NarmerBlowtorchSawman.png",
            Name = "Narmer Flameblade",
            Section = "Narmer" 
        },
        ["Narmer Geminex MOA"] = {
            Image = "NarmerCorpusDualCannonDrone.png",
            Name = "Narmer Geminex MOA",
            Section = "Narmer" 
        },
        ["Narmer Glaxion MOA"] = {
            Image = "NarmerCorpusGlaxionMoa.png",
            Name = "Narmer Glaxion MOA",
            Section = "Narmer" 
        },
        ["Narmer Geminex MOA"] = {
            Image = "NarmerCorpusDualCannonDrone.png",
            Name = "Narmer Geminex MOA",
            Section = "Narmer" 
        },
        ["Narmer Heavy Gunner"] = {
            Image = "NarmerMinigunBombard.png",
            Name = "Narmer Heavy Gunner",
            Section = "Narmer" 
        },
        ["Narmer Hellion"] = {
            Image = "NarmerJetpackMarine.png",
            Name = "Narmer Hellion",
            Section = "Narmer" 
        },  
        ["Narmer Jailer"] = {
            Image = "NarmerCorpusGuard.png",
            Name = "Narmer Jailer",
            Section = "Narmer" 
        },
        ["Narmer Lancer"] = {
            Image = "NarmerRifleLancer.png",
            Name = "Narmer Lancer",
            Section = "Narmer" 
        },
        ["Narmer Leech Osprey"] = {
            Image = "NarmerCorpusLeechDrone.png",
            Name = "Narmer Leech Osprey",
            Section = "Narmer" 
        },
--        ["Narmer Militant"] = {
--            Image = "NarmerOstronMilitant.png",
--            Name = "Narmer Militant",
--            Section = "Narmer" 
--       },
        ["Narmer Mine Osprey"] = {
            Image = "NarmerCorpusMineDrone.png",
            Name = "Narmer Mine Osprey",
            Section = "Narmer" 
        },
        ["Narmer Napalm"] = {
            Image = "NarmerIncendiaryBombard.png",
            Name = "Narmer Napalm",
            Section = "Narmer" 
        },
        ["Narmer Nullifier Crewman"] = {
            Image = "NarmerCorpusNullifier.png",
            Name = "Narmer Nullifier Crewman",
            Section = "Narmer" 
        },
        ["Narmer Powerfist"] = {
            Image = "NarmerPistonSawman.png",
            Name = "Narmer Powerfist",
            Section = "Narmer" 
        },
        ["Narmer Prod Crewman"] = {
            Image = "NarmerCorpusMelee.png",
            Name = "Narmer Prod Crewman",
            Section = "Narmer" 
        },
        ["Narmer Raknoid"] = {
            Image = "NarmerBossArachnoid.png",
            Name = "Narmer Raknoid",
            Section = "Narmer" 
        },
        ["Narmer Sapping Osprey"] = {
            Image = "NarmerCorpusDiscDrone.png",
            Name = "Narmer Sapping Osprey",
            Section = "Narmer" 
        },
        ["Narmer Scorch"] = {
            Image = "NarmerFlameLancer.png",
            Name = "Narmer Scorch",
            Section = "Narmer" 
        },
        ["Narmer Scorpion"] = {
            Image = "NarmerMacheteWoman.png",
            Name = "Narmer Scorpion",
            Section = "Narmer" 
        },
        ["Narmer Shield Lancer"] = {
            Image = "NarmerShieldLancer.png",
            Name = "Narmer Shield Lancer",
            Section = "Narmer" 
        },
        ["Narmer Shield Osprey"] = {
            Image = "NarmerCorpusShieldDrone.png",
            Name = "Narmer Shield Osprey",
            Section = "Narmer" 
        },
        ["Narmer Sniper Crewman"] = {
            Image = "NarmerCorpusSniper.png",
            Name = "Narmer Sniper Crewman",
            Section = "Narmer" 
        },
        ["Narmer Thumper Doma"] = {
            Image = "TuskThumperDoma.png",
            Name = "Narmer Thumper Doma",
            Section = "Narmer" 
        },
        ["Narmer Trooper"] = {
            Image = "NarmerShotgunLancer.png",
            Name = "Narmer Trooper",
            Section = "Narmer" 
        },
        ["Nauseous Crawler"] = {
            Image = "GraspingCrawlerAvatar.png",
            Name = "Nauseous Crawler",
            Section = "Infestation" 
        },
        ["Nauseous Crawler (2)"] = {
            Caption = "Uranus",
            Image = "GraspingCrawlerAvatar.png",
            Name = "Nauseous Crawler",
            Section = "Infestation"
        },
        ["Nauseous Crawler Eximus"] = {
            Image = "GraspingCrawlerAvatar.png",
            Name = "Nauseous Crawler Eximus",
            Section = "Infestation" 
        },
        ["Nemes"] = { 
         	Image = "Nemes.png", 
         	Name = "Nemes", 
         	Section = "Corpus" 
        },
        ["Nemes Ranger"] = { 
         	Image = "Nemes.png", 
         	Name = "Nemes Ranger", 
         	Section = "Corpus" 
        },
        ["Nemes RangerT"] = { 
        	Image = "RaptorDrone.png", 
        	Link = "Nemes",
        	Name = "Nemes RT", 
        	Section = "Corpus" 
        },
        ["Nemes Scout"] = { 
         	Image = "Nemes.png", 
         	Name = "Nemes Scout", 
         	Section = "Corpus" 
        },
        ["Nephil Vasca Kavat"] = {
            Image = "VascaKavatRare.png",
            Link = "Conservation",
            Name = "Nephil Vasca Kavat",
            Section = "Unaffiliated" 
        },
        ["Nightwatch Bailiff"] = {
            Image = "NightwatchCharger.png",
            Name = "Nightwatch Bailiff",
            Section = "Grineer" 
        },
        ["Nightwatch Brunt Lancer"] = {
            Image = "NightwatchBruntLancer.png",
            Name = "Nightwatch Brunt Lancer",
            Section = "Grineer" 
        },
        ["Nightwatch Carrier"] = {
            Image = "NightwatchCarrierLancer.png",
            Name = "Nightwatch Carrier",
            Section = "Grineer" 
        },
        ["Nightwatch Flameblade"] = {
            Image = "NightwatchFlameblade.png",
            Name = "Nightwatch Flameblade",
            Section = "Grineer" 
        },
        ["Nightwatch Gunner"] = {
            Image = "NightwatchBombard.png",
            Link = "Bombard",
            Name = "Nightwatch Gunner",
            Section = "Grineer" 
        },
        ["Nightwatch Hyekka Master"] = {
            Image = "NightwatchCatMaster.png",
            Name = "Nightwatch Hyekka Master",
            Section = "Grineer" 
        },
        ["Nightwatch Lancer"] = {
            Image = "NightwatchLancer.png",
            Name = "Nightwatch Lancer",
            Section = "Grineer" 
        },
        ["Nightwatch Manic"] = { 
         	Image = "NightwatchManic.png", 
         	Name = "Nightwatch Manic", 
         	Section = "Grineer" 
        },
        ["Nightwatch Powerclaw"] = {
            Image = "NightwatchPowerclaw.png",
            Name = "Nightwatch Powerclaw",
            Section = "Grineer" 
        },
        ["Nightwatch Reaver"] = {
            Image = "NightwatchReaver.png",
            Name = "Nightwatch Reaver",
            Section = "Grineer" 
        },
        ["Nightwatch Seeker"] = {
            Image = "NightwatchSeeker.png",
            Name = "Nightwatch Seeker",
            Section = "Grineer" 
        },
        ["Nova Specter"] = { 
         	Image = "NovaHelmet.png", 
         	Name = "Nova Specter", 
         	Faction = "Orokin",
        },
        ["Nox"] = { 
         	Image = "Nox.png", 
         	Name = "Nox", 
         	Section = "Grineer" 
        },
        ["Nox Eximus"] = { 
         	Image = "Nox.png", 
         	Name = "Nox Eximus", 
         	Section = "Grineer" 
        },
        ["Nul Comba"] = { 
         	Image = "NulComba.png", 
         	Name = "Nul Comba", 
         	Section = "Corpus" 
        },
        ["Nul Scrambus"] = {
            Image = "NulScrambus.png",
            Name = "Nul Scrambus",
            Section = "Corpus" 
        },
        ["Nullifier Crewman"] = { 
         	Image = "CrpNullRanger.png", 
         	Name = "Nullifier Crewman", 
         	Section = "Corpus" 
        },
        ["Nullifier Crewman Eximus"] = {
            Image = "CrpNullRanger.png",
            Name = "Nullifier Crewman Eximus",
            Section = "Corpus" 
        },
        ["Nullifier Target"] = {
            Image = "CorpusCaptureTarget.png",
            Name = "Nullifier Target",
            Section = "Corpus" 
        },
        ["Oculyst"] = { 
         	Image = "Scout.png", 
         	Name = "Oculyst", 
         	Section = "Sentient" 
        },
        ["Ogma"] = { 
         	Image = "GrnCombatPod.png", 
         	Name = "Ogma", 
         	Section = "Grineer" 
        },
        ["Optio"] = { 
         	Image = "Optio.png", 
         	Name = "Optio", 
         	Section = "Corpus" 
        },
        ["Optio Eximus"] = {
            Image = "Optio.png",
            Name = "Optio Eximus",
            Section = "Corpus"
        },
        ["Orbital Strike Drone"] = {
            Image = "VayHekStrikeDrone.png",
            Name = "Orbital Strike Drone",
            Section = "Grineer" 
        },
        ["Orm Basilisk"] = { 
         	Image = "OrmBasilisk.png", 
         	Name = "Orm Basilisk", 
         	Section = "Corpus" 
        },
        ["Orm Basilisk (2)"] = {
            Caption = "Uranus",
            Image = "OrmBasilisk.png",
            Name = "Orm Basilisk",
            Section = "Corpus"
        },
        ["Orm Crewman"] = { 
         	Image = "OrmCrewman.png", 
         	Name = "Orm Crewman", 
         	Section = "Corpus" 
        },
        ["Orm Crewman Eximus"] = {
            Image = "OrmCrewman.png",
            Name = "Orm Crewman Eximus",
            Section = "Corpus"
        },
        ["Orm Crewship"] = { 
          	Image = "OrmCrewship.png", 
          	Name = "Orm Crewship", 
          	Section = "Corpus" 
        },
        ["Orm Detron Crewman"] = {
            Image = "OrmDetronCrewman.png",
            Name = "Orm Detron Crewman",
            Section = "Corpus" 
        },
        ["Orm Detron Crewman Eximus"] = {
            Image = "OrmDetronCrewman.png",
            Name = "Orm Detron Crewman Eximus",
            Section = "Corpus"
        },
        ["Orm Disc MOA"] = { 
         	Image = "OrmDiscMOA.png", 
         	Name = "Orm Disc MOA", 
         	Section = "Corpus" 
        },
        ["Orm Disc MOA Eximus"] = {
            Image = "OrmDiscMOA.png",
            Name = "Orm Disc MOA Eximus",
            Section = "Corpus"
        },
        ["Orm Elite Crewman"] = { 
         	Image = "OrmEliteCrewman.png", 
         	Name = "Orm Elite Crewman", 
         	Section = "Corpus" 
        },
        ["Orm Elite Crewman Eximus"] = {
            Image = "OrmEliteCrewman.png",
            Name = "Orm Elite Crewman Eximus",
            Section = "Corpus"
        },
        ["Orm Engineer"] = { 
         	Image = "OrmEngineer.png", 
         	Name = "Orm Engineer", 
         	Section = "Corpus" 
        },
        ["Orm Engineer Eximus"] = {
            Image = "OrmEngineer.png",
            Name = "Orm Engineer Eximus",
            Section = "Corpus"
        },
        ["Orm Gox"] = { 
         	Image = "OrmGox.png", 
         	Name = "Orm Gox", 
         	Section = "Corpus" 
        },
        ["Orm Harpi"] = { 
         	Image = "OrmHarpi.png", 
         	Name = "Orm Harpi", 
         	Section = "Corpus" 
        },
        ["Orm Harpi (2)"] = {
            Caption = "Uranus",
            Image = "OrmHarpi.png",
            Name = "Orm Harpi",
            Section = "Corpus"
        },
        ["Orm MOA"] = { 
          	Image = "OrmMOA.png", 
          	Name = "Orm MOA", 
          	Section = "Corpus" 
        },
        ["Orm MOA Eximus"] = {
            Image = "OrmMOA.png",
            Name = "Orm MOA Eximus",
            Section = "Corpus"
        },
        ["Orm Nemes"] = {
            Image = "OrmNemes.png",
            Name = "Orm Nemes",
            Section = "Corpus"
        },
        ["Orm Nullifier Crewman"] = {
            Image = "OrmNullifierCrewman.png",
            Name = "Orm Nullifier Crewman",
            Section = "Corpus" 
        },
        ["Orm Nullifier Crewman (2)"] = {
            Caption = "Uranus",
            Image = "OrmNullifierCrewman.png",
            Name = "Orm Nullifier Crewman",
            Section = "Corpus"
        },
        ["Orm Nullifier Crewman Eximus"] = {
            Image = "OrmNullifierCrewman.png",
            Name = "Orm Nullifier Crewman Eximus",
            Section = "Corpus"
        },
        ["Orm Numon"] = { 
         	Image = "OrmNumon.png", 
         	Name = "Orm Numon", 
         	Section = "Corpus" 
        },
        ["Orm Numon Eximus"] = {
            Image = "OrmNumon.png",
            Name = "Orm Numon Eximus",
            Section = "Corpus"
        },
        ["Orm Pilot"] = { 
         	Image = "OrmPilot.png", 
         	Name = "Orm Pilot", 
         	Section = "Corpus" 
        },
        ["Orm Pilot Eximus"] = {
            Image = "OrmPilot.png",
            Name = "Orm Pilot Eximus",
            Section = "Corpus"
        },
        ["Orm Railgun MOA"] = { 
         	Image = "OrmRailgunMOA.png", 
         	Name = "Orm Railgun MOA", 
         	Section = "Corpus" 
        },
        ["Orm Railgun MOA Eximus"] = {
            Image = "OrmRailgunMOA.png",
            Name = "Orm Railgun MOA Eximus",
            Section = "Corpus"
        },
        ["Orm Ranger"] = {
            Image = "OrmRanger.png",
            Name = "Orm Ranger",
            Section = "Corpus"
        },
        ["Orm Ranger Crewman"] = {
            Image = "OrmRangerCrewman.png",
            Name = "Orm Ranger Crewman",
            Section = "Corpus" 
        },
        ["Orm Ranger Crewman Eximus"] = {
            Image = "OrmRangerCrewman.png",
            Name = "Orm Ranger Crewman Eximus",
            Section = "Corpus"
        },
        ["Orm Shield Osprey"] = { 
         	Image = "OrmShieldOsprey.png", 
         	Name = "Orm Shield Osprey", 
         	Section = "Corpus" 
        },
        ["Orm Shield Osprey Eximus"] = {
            Image = "OrmShieldOsprey.png",
            Name = "Orm Shield Osprey Eximus",
            Section = "Corpus"
        },
        ["Orm Shockwave MOA"] = { 
         	Image = "OrmShockwaveMOA.png", 
         	Name = "Orm Shockwave MOA", 
         	Section = "Corpus" 
        },
        ["Orm Shockwave MOA Eximus"] = {
            Image = "OrmShockwaveMOA.png",
            Name = "Orm Shockwave MOA Eximus",
            Section = "Corpus"
        },
        ["Orm Stropha Crewman"] = {
            Image = "OrmStrophaCrewman.png",
            Name = "Orm Stropha Crewman",
            Section = "Corpus" 
        },
        ["Orm Stropha Crewman Eximus"] = {
            Image = "OrmStrophaCrewman.png",
            Name = "Orm Stropha Crewman Eximus",
            Section = "Corpus"
        },
        ["Orm Tech"] = { 
         	Image = "OrmTech.png", 
         	Name = "Orm Tech", 
         	Section = "Corpus" 
        },
        ["Orm Tech Eximus"] = {
            Image = "OrmTech.png",
            Name = "Orm Tech Eximus",
            Section = "Corpus"
        },
        ["Orm Vambac"] = { 
          	Image = "OrmVambac.png", 
          	Name = "Orm Vambac", 
          	Section = "Corpus" 
        },
        ["Orm Vambac Eximus"] = {
            Image = "OrmVambac.png",
            Name = "Orm Vambac Eximus",
            Section = "Corpus"
        },
        ["Orm Weaver"] = { 
         	Image = "OrmWeaver.png", 
         	Name = "Orm Weaver", 
         	Section = "Corpus" 
        },
        ["Orm Weaver (2)"] = {
            Caption = "Uranus",
            Image = "OrmWeaver.png",
            Name = "Orm Weaver",
            Section = "Corpus"
        },
        ["Orm Weaver (3)"] = {
            Caption = "Uranus duplicate",
            Image = "OrmWeaver.png",
            Name = "Orm Weaver",
            Section = "Corpus"
        },
        ["Orm Zerca"] = { 
         	Image = "OrmZerca.png", 
         	Name = "Orm Zerca", 
         	Section = "Corpus" 
        },
        ["Orm Zerca Eximus"] = {
            Image = "OrmZerca.png",
            Name = "Orm Zerca Eximus",
            Section = "Corpus"
        },
        ["Orokin Drone"] = {
            Image = "OrokinShieldDroneAvatar.png",
            Name = "Orokin Drone",
            Section = "Orokin" 
        },
        ["Orokin Drone Eximus"] = {
            Image = "OrokinShieldDroneAvatar.png",
            Name = "Orokin Drone Eximus",
            Section = "Orokin" 
        },
        ["Orokin Sentry"] = { 
         	Image = "OrokinSentry.png", 
         	Name = "Orokin Sentry", 
         	Section = "Orokin" 
        },
        ["Orokin Spectator"] = {
            Image = "OrokinShieldDroneAvatar.png",
            Name = "Orokin Spectator",
            Section = "Orokin" 
        },
        ["Orokin Spectator Eximus"] = {
            Image = "OrokinShieldDroneAvatar.png",
            Name = "Orokin Spectator Eximus",
            Section = "Orokin" 
        },
        ["Orphid Specter"] = { 
         	Image = "OrphidSaryn.png", 
         	Name = "Orphid Specter", 
         	Section = "Orokin" 
        },
        ["Orphix"] = {
            Image = "Condrix.png",
            Name = "Orphix",
            Section = "Sentient"
        },
        ["Ortholyst"] = { 
         	Image = "Ortholyst.png", 
         	Name = "Ortholyst", 
         	Section = "Sentient" 
        },
        ["Ostia Vasca Kavat"] = {
            Image = "VascaKavatCommon.png",
            Link = "Conservation",
            Name = "Ostia Vasca Kavat",
            Section = "Unaffiliated" 
        },
        ["Oxium Osprey"] = { 
         	Image = "OspreySuicide.png", 
         	Name = "Oxium Osprey", 
         	Section = "Corpus" 
        },
        ["Panzer Vulpaphyla"] = {
            Image = "InfestedCritterC.png",
            Link = "Conservation",
            Name = "Panzer Vulpaphyla",
            Section = "Unaffiliated" 
        },
        ["Pelna Cade"] = { 
         	Image = "CCTeamASkateAgent.png", 
         	Name = "Pelna Cade", 
         	Section = "Corpus" 
        },
        ["Penta Ranger"] = {
            Image = "JetpackCrewmanPenta.png",
            Name = "Penta Ranger",
            Section = "Corpus" 
        },
        ["Penta Ranger Eximus"] = {
            Image = "JetpackCrewmanPenta.png",
            Name = "Penta Ranger Eximus",
            Section = "Corpus" 
        },
        ["Pharaoh Predasite"] = {
            Image = "InfestedPredatorB.png",
            Link = "Conservation",
            Name = "Pharaoh Predasite",
            Section = "Unaffiliated" 
        },
        ["Phorid"] = { 
         	Image = "QuadrupedVIPAvatar.png", 
         	Name = "Phorid", 
         	Section = "Infestation" 
        },
        ["Plains Commander"] = {
            Image = "EidolonVipGrunt.png",
            Name = "Plains Commander",
            Section = "Grineer" 
        },
        ["Plains Kuaka"] = { 
         	Image = "KuakaCommon.png", 
         	Link = "Conservation",
         	Name = "Plains Kuaka", 
         	Section = "Unaffiliated" 
        },
        ["Polyp-Hog Juggernaut"] = {
            Image = "JuggernautMicroPlanetAvatar.png",
            Name = "Polyp-Hog Juggernaut",
            Section = "Infestation" 
        },
        ["Powerfist"] = { 
         	Image = "PistonSawmanAvatar.png", 
         	Name = "Powerfist", 
         	Section = "Grineer" 
        },
        ["Powerfist Eximus"] = {
            Image = "PistonSawmanAvatar.png",
            Name = "Powerfist Eximus",
            Section = "Grineer" 
        },
        ["Prod Crewman"] = {
            Image = "CrewmanProd.png",
            Name = "Prod Crewman",
            Section = "Corpus" 
        },
        ["Prod Crewman Eximus"] = {
            Image = "CrewmanProd.png",
            Name = "Prod Crewman Eximus",
            Section = "Corpus" 
        },
        ["Profit-Taker Orb"] = { 
         	Image = "ProfitTakerOrb.png", 
         	Name = "Profit-Taker Orb", 
         	Section = "Corpus" 
        },
        ["Propaganda Drone"] = {
            Image = "VayHekPropagandaDrone.png",
            Name = "Propaganda Drone",
            Section = "Grineer" 
        },
        ["Prosecutor"] = { 
          	Image = "GrineerProsecutor.png", 
          	Name = "Prosecutor", 
          	Section = "Grineer" 
        },
        ["Protector Stalker"] = {
            Image = "ProtectorStalker.png", 
            Name = "Protector Stalker", 
            Section = "Stalker" 
        },
        ["Protea Specter"] = { 
         	Image = "Protea_Thumb.png", 
         	Name = "Protea Specter", 
         	Section = "Corpus" 
        },
        ["Pulsing Infested Hive"] = {
            Image = "InfestedHiveC.png",
            Name = "Pulsing Infested Hive",
            Section = "Infestation" 
        },
        ["Purple Velocipod"] = {
            Image = "PurpleVelocipod.png",
            Link = "Conservation",
            Name = "Purple Velocipod",
            Section = "Unaffiliated" 
        },
        ["Pyr Captain"] = { 
         	Image = "PyrCaptain.png", 
         	Name = "Pyr Captain", 
         	Section = "Grineer" 
        },
        ["Quanta Ranger"] = { 
         	Image = "JetpackCrewmamQuanta.png", 
         	Name = "Quanta Ranger", 
         	Section = "Corpus" 
        },
        ["Quanta Ranger Eximus"] = {
            Image = "JetpackCrewmamQuanta.png",
            Name = "Quanta Ranger Eximus",
            Section = "Corpus" 
        },
        ["Rabbleback Hyena"] = { 
         	Image = "RabblebackHyena.png", 
         	Name = "Rabbleback Hyena", 
         	Section = "Corpus" 
        },
        ["Rabbleback Hyena (2)"] = {
         	Caption = "Deepmines",
         	Image = "RabblebackHyena.png",
         	Name = "Rabbleback Hyena",
         	Section = "Corpus"
        },
        ["Railgun MOA"] = { 
         	Image = "MoaRailgun.png", 
         	Name = "Railgun MOA", 
         	Section = "Corpus" 
        },
        ["Railgun MOA Eximus"] = { 
         	Image = "MoaRailgun.png", 
         	Name = "Railgun MOA Eximus", 
         	Section = "Corpus" 
        },
        ["Rana Del"] = { 
         	Image = "RanaDel.png", 
         	Name = "Rana Del", 
         	Section = "Corpus" 
        },
        ["Ranger"] = { 
         	Image = "JetpackCrewmanDera.png", 
         	Name = "Ranger", 
         	Section = "Corpus" 
        },
        ["Ranger Eximus"] = { 
         	Image = "JetpackCrewmanDera.png", 
         	Name = "Ranger Eximus", 
         	Section = "Corpus" 
        },
        ["Raptor MT"] = { 
         	Image = "RaptorTwoCarrier.png", 
         	Name = "Raptor MT", 
         	Section = "Corpus" 
        },
        ["Raptor NS"] = { 
         	Image = "RaptorTwoMortar.png", 
         	Name = "Raptor NS", 
         	Section = "Corpus" 
        },
        ["Raptor RV"] = { 
         	Image = "RaptorTwoLaser.png", 
         	Name = "Raptor RV", 
         	Section = "Corpus" 
        },
        ["Raptor RX"] = { 
         	Image = "CCTeamBRaptorAgent.png", 
         	Name = "Raptor RX", 
         	Section = "Corpus" 
        },
        ["Ratel"] = { 
         	Image = "CodexRatel.png", 
         	Name = "Ratel", 
         	Section = "Corpus" 
        },
        ["Ratel (2)"] = {
            Caption = "Uranus",
            Image = "CodexRatel.png",
            Name = "Ratel",
            Section = "Corpus"
        },
        ["Ravenous Golden Maw"] = {
            Image = "RavenousGoldenMaw.png",
            Name = "Ravenous Golden Maw",
            Section = "Orokin"
        },
        ["Razorback"] = { 
         	Image = "ArmoredJackal.png", 
         	Name = "Razorback", 
         	Section = "Corpus" 
        },
        ["Recon Commander"] = {
            Image = "EidolonVipSniper.png",
            Name = "Recon Commander",
            Section = "Grineer" 
        },
        ["Red-Crested Virmink"] = {
            Image = "VirminkRare.png",
            Link = "Conservation",
            Name = "Red-Crested Virmink",
            Section = "Unaffiliated" 
        },
        ["Regulator"] = { 
         	Image = "RegulatorDE.png", 
         	Name = "Regulator", 
         	Section = "Grineer" 
        },
        ["Remech Osprey"] = {
            Image = "CodexRemechOsprey.png",
            Name = "Remech Osprey",
            Section = "Corpus" 
        },
        ["Rhino Specter"] = { 
         	Image = "RhinoHelmet.png", 
         	Name = "Rhino Specter", 
         	Section = "Orokin" 
        },
        ["Rogue Arcocanid"] = {
            Image = "RogueArcocanid.png",
            Name = "Rogue Arcocanid",
            Section = "The Murmur" 
        },
        ["Rogue Arcocanid Eximus"] = {
            Image = "RogueArcocanid.png",
            Name = "Rogue Arcocanid Eximus",
            Section = "The Murmur" 
        },
        ["Rogue Bonewidow"] = {
            Image = "Bonewidow.png",
            Name = "Rogue Bonewidow",
            Section = "The Murmur"
        },      
        ["Rogue Bonewidow Eximus"] = {
            Image = "Bonewidow.png",
            Name = "Rogue Bonewidow Eximus",
            Section = "The Murmur"
        },   
        ["Rogue Culverin"] = {
            Image = "RogueCulverin.png",
            Name = "Rogue Culverin",
            Section = "The Murmur" 
        },
        ["Rogue Culverin Eximus"] = {
            Image = "RogueCulverin.png",
            Name = "Rogue Culverin Eximus",
            Section = "The Murmur" 
        },
        ["Rogue Condroc"] = {
            Image = "CondrocUncommon.png",
            Link = "Conservation",
            Name = "Rogue Condroc",
            Section = "Unaffiliated" 
        },
        ["Rogue Voidrig"] = {
            Image = "Voidrig.png",
            Name = "Rogue Voidrig",
            Section = "The Murmur" 
        },
        ["Rogue Voidrig (2)"] = {
            Caption = "Isolation Vault",
            Image = "Voidrig.png",
            Name = "Rogue Voidrig",
            Section = "The Murmur" 
        },
        ["Rogue Voidrig Eximus"] = {
            Image = "Voidrig.png",
            Name = "Rogue Voidrig Eximus",
            Section = "The Murmur" 
        },
        ["Roller"] = { 
         	Image = "RollingDroneAvatar.png", 
         	Name = "Roller", 
         	Section = "Grineer" 
        },
        ["Roller Eximus"] = { 
         	Image = "RollingDroneAvatar.png", 
         	Name = "Roller Eximus", 
         	Section = "Grineer" 
        },
        ["Roller Sentry"] = { 
         	Image = "RollerTurret.png", 
         	Name = "Roller Sentry", 
         	Section = "Grineer" 
        },
        ["Ropalolyst"] = { 
         	Image = "Ropalolyst.png", 
         	Name = "Ropalolyst", 
         	Section = "Sentient" 
        },
        ["Runner"] = { 
         	Image = "InfestedRunner.png", 
         	Name = "Runner", 
         	Section = "Infestation" 
        },
        ["Rupturing Fragment"] = {
            Image = "RupturingFragment.png",
            Name = "Rupturing Fragment",
            Section = "The Murmur" 
        },
		["Salvaged Bolkor"] = {
			Image = "SalvagedBolkor.png",
			Name = "Salvaged Bolkor",
			Section = "Sump Dazannah" 
		},
        ["Sap Comba"] = {
            Image = "SapComba.png",
            Name = "Sap Comba",
            Section = "Corpus" 
        },
        ["Sap Scrambus"] = { 
         	Image = "SapScrambus.png", 
         	Name = "Sap Scrambus", 
         	Section = "Corpus" 
        },
        ["Sapping Osprey"] = { 
         	Image = "DiscOsprey.png", 
         	Name = "Sapping Osprey", 
         	Section = "Corpus" 
        },
        ["Sapping Osprey Eximus"] = { 
         	Image = "DiscOsprey.png", 
         	Name = "Sapping Osprey Eximus", 
         	Section = "Corpus" 
        },
        ["Saryn Specter"] = { 
         	Image = "SarynHelmet.png", 
         	Name = "Saryn Specter", 
         	Section = "Orokin" 
        },
        ["Saturn Six Fugitive"] = {
            Image = "WolfGangster.png",
            Name = "Saturn Six Fugitive",
            Section = "Unaffiliated" 
        },
        ["Scaldra Harbinger"] = {
            Image = "LasrianDrone.png",
            Name = "Scaldra Harbinger",
            Section = "Scaldra" 
        },
        ["Scaldra Flayer"] = {
            Image = "LasrianButcher.png",
            Name = "Scaldra Flayer",
            Section = "Scaldra" 
        },
        ["Scaldra Jaeger"] = {
            Image = "LasrianLancer.png",
            Name = "Scaldra Jaeger",
            Section = "Scaldra" 
        },
        ["Scaldra Barbican"] = {
            Image = "LasrianShieldLancer.png",
            Name = "Scaldra Barbican",
            Section = "Scaldra" 
        },
        ["Scaldra Eradicator"] = {
            Image = "LasrianGoonadier.png",
            Name = "Scaldra Eradicator",
            Section = "Scaldra" 
        },
        ["Scaldra Dedicant"] = {
            Image = "LasrianNox.png",
            Name = "Scaldra Dedicant",
            Section = "Scaldra" 
        },
        ["Scaldra Harbinger Eximus"] = {
            Image = "LasrianDrone.png",
            Name = "Scaldra Harbinger Eximus",
            Section = "Scaldra" 
        },
        ["Scaldra TI-92"] = {
            Image = "LasrianAPC.png",
            Name = "Scaldra TI-92",
            Section = "Scaldra" 
        },
        ["H-09 Efervon Tank"] = {
            Image = "LasrianTank.png",
            Name = "H-09 Efervon Tank",
            Section = "Scaldra" 
        },
        ["Scaldra Flayer Eximus"] = {
            Image = "LasrianButcher.png",
            Name = "Scaldra Flayer Eximus",
            Section = "Scaldra" 
        },
        ["Scaldra Jaeger Eximus"] = {
            Image = "LasrianLancer.png",
            Name = "Scaldra Jaeger Eximus",
            Section = "Scaldra" 
        },
        ["Scaldra Barbican Eximus"] = {
            Image = "LasrianShieldLancer.png",
            Name = "Scaldra Barbican Eximus",
            Section = "Scaldra" 
        },
        ["Scaldra Dedicant Eximus"] = {
            Image = "LasrianNox.png",
            Name = "Scaldra Dedicant Eximus",
            Section = "Scaldra" 
        },
        ["Scaldra Eradicator Eximus"] = {
            Image = "LasrianGoonadier.png",
            Name = "Scaldra Eradicator Eximus",
            Section = "Scaldra" 
        },
        ["Scaldra Screamer"] = {
            Image = "ScaldraScreamer.png",
            Name = "Scaldra Screamer",
            Section = "Scaldra" 
        },
        ["Scarlet Nexifera"] = {
            Image = "ScarletNexifera.png",
            Link = "Conservation",
            Name = "Scarlet Nexifera",
            Section = "Unaffiliated" 
        },
        ["Scathing Whisper"] = {
            Image = "DoppelgangerAvatar.png",
            Name = "Scathing Whisper",
            Section = "The Murmur" 
        },
        ["Scavenger Drone"] = { 
         	Image = "OspreyScavenger.png", 
         	Name = "Scavenger Drone", 
         	Section = "Corpus" 
        },
        ["Scavenger Drone Eximus"] = {
            Image = "OspreyScavenger.png",
            Name = "Scavenger Drone Eximus",
            Section = "Corpus" 
        },
        ["Scorch"] = { 
         	Image = "FlameLancerAvatar.png", 
         	Name = "Scorch", 
         	Section = "Grineer" 
        },
        ["Scorch Eximus"] = { 
         	Image = "FlameLancerAvatar.png", 
         	Name = "Scorch Eximus", 
         	Section = "Grineer" 
        },
        ["Scorpion"] = {
            Image = "ScorpionDE.png",
            Name = "Scorpion",
            Section = "Grineer" 
        },
        ["Scorpion Eximus"] = {
            Image = "ScorpionDE.png",
            Name = "Scorpion Eximus",
            Section = "Grineer" 
        },
        ["Scrofa Armaments Director"] = {
            Image = "NokkoBaseCorpusVIP.png",
            Name = "Scrofa Armaments Director",
            Section = "Corpus" 
        },
        ["Scrofa Attack Drone"] = {
            Image = "NokkoFlyingAttack.png",
            Name = "Scrofa Attack Drone",
            Section = "Corpus" 
        },
        ["Scrofa Attack Drone Eximus"] = {
            Image = "NokkoFlyingAttack.png",
            Name = "Scrofa Attack Drone Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Crewman"] = {
            Image = "NokkoEliteSpaceman.png",
            Name = "Scrofa Crewman",
            Section = "Corpus" 
        },
        ["Scrofa Crewman Eximus"] = {
            Image = "NokkoEliteSpaceman.png",
            Name = "Scrofa Crewman Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Decoy MOA"] = {
            Image = "NokkoSuicideBiped.png",
            Name = "Scrofa Decoy MOA",
            Section = "Corpus" 
        },
        ["Scrofa Demolition Director"] = {
            Image = "NokkoColonyVIPAvatarA.png",
            Name = "Scrofa Demolition Director",
            Section = "Corpus" 
        },
--        ["Scrofa Drone"] = {
--            Image = "NokkoDroneDefenseTarget.png",
--            Name = "Scrofa Drone",
--            Section = "Corpus" 
--        },
        ["Scrofa Drover Bursa"] = {
            Image = "NokkoBaseHeavyBiped.png",
            Name = "Scrofa Drover Bursa",
            Section = "Corpus" 
        },
        ["Scrofa Drover Bursa Eximus"] = {
            Image = "NokkoBaseHeavyBiped.png",
            Name = "Scrofa Drover Bursa Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Elite Crewman"] = {
            Image = "NokkoHeavyEliteSpaceman.png",
            Name = "Scrofa Elite Crewman",
            Section = "Corpus" 
        },
        ["Scrofa Elite Crewman Eximus"] = {
            Image = "NokkoHeavyEliteSpaceman.png",
            Name = "Scrofa Elite Crewman Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Energy Chief"] = {
            Image = "NokkoTrappedChestVIP.png",
            Name = "Scrofa Energy Chief",
            Section = "Corpus" 
        },
        ["Scrofa Grenadier Crewman"] = {
            Image = "NokkoRangedHeavy.png",
            Name = "Scrofa Grenadier Crewman",
            Section = "Corpus" 
        },
        ["Scrofa Grenadier Crewman Eximus"] = {
            Image = "NokkoRangedHeavy.png",
            Name = "Scrofa Grenadier Crewman Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Heavy Trencher"] = {
            Image = "NokkoMeleeHeavy.png",
            Name = "Scrofa Heavy Trencher",
            Section = "Corpus" 
        },
        ["Scrofa Heavy Trencher Eximus"] = {
            Image = "NokkoMeleeHeavy.png",
            Name = "Scrofa Heavy Trencher Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Joro Raknoid"] = {
            Image = "NokkoBaseRaknoidVIP.png",
            Name = "Scrofa Joro raknoid",
            Section = "Corpus" 
        },
        ["Scrofa Laser Moa"] = {
            Image = "NokkoLaserCannonBiped.png",
            Name = "Scrofa Laser Moa",
            Section = "Corpus" 
        },
        ["Scrofa Laser Moa Eximus"] = {
            Image = "NokkoLaserCannonBiped.png",
            Name = "Scrofa Laser Moa Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Latro Raknoid"] = {
            Image = "NokkoPlantVIP.png",
            Name = "Scrofa Latro Raknoid",
            Section = "Corpus" 
        },
        ["Scrofa Legionary"] = {
            Image = "NokkoLabMeleeHeavy.png",
            Name = "Scrofa Legionary",
            Section = "Corpus" 
        },
        ["Scrofa Legionary Eximus"] = {
            Image = "NokkoLabMeleeHeavy.png",
            Name = "Scrofa Legionary Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Light Trencher"] = {
            Image = "NokkoMeleeLight.png",
            Name = "Scrofa Light Trencher",
            Section = "Corpus" 
        },
        ["Scrofa Light Trencher Eximus"] = {
            Image = "NokkoMeleeLight.png",
            Name = "Scrofa Light Trencher Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Lythrum Raknoid"] = {
            Image = "NokkoArachnoidHunger.png",
            Name = "Scrofa Lythrum Raknoid",
            Section = "Corpus" 
        },
        ["Scrofa Mine Osprey"] = {
            Image = "NokkoMineDrone.png",
            Name = "Scrofa Mine Osprey",
            Section = "Corpus" 
        },
        ["Scrofa Mine Osprey Eximus"] = {
            Image = "NokkoMineDrone.png",
            Name = "Scrofa Mine Osprey Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Mite Raknoid"] = {
            Image = "NokkoArachnoidMicro.png",
            Name = "Scrofa Mite Raknoid",
            Section = "Corpus" 
        },
        ["Scrofa Obviator"] = {
            Image = "NokkoFlyingNullify.png",
            Name = "Scrofa Obviator",
            Section = "Corpus" 
        },
--        ["Scrofa Obviator Eximus"] = {
--            Image = "NokkoFlyingNullify.png",
--            Name = "Scrofa Obviator Eximus",
--            Section = "Corpus" 
--        },
        ["Scrofa Plasmor Crewman"] = {
            Image = "NokkoShotgunSpaceman.png",
            Name = "Scrofa Plasmor Crewman",
            Section = "Corpus" 
        },
        ["Scrofa Plasmor Crewman Eximus"] = {
            Image = "NokkoShotgunSpaceman.png",
            Name = "Scrofa Plasmor Crewman Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Provisor"] = {
            Image = "ScrofaProvisor.png",
            Name = "Scrofa Provisor",
            Section = "Corpus"
        },
        ["Scrofa Provisor Eximus"] = {
            Image = "ScrofaProvisor.png",
            Name = "Scrofa Provisor Eximus",
            Section = "Corpus"
        },
        ["Scrofa Railgun Moa"] = {
            Image = "NokkoRailgunBiped.png",
            Name = "Scrofa Railgun Moa",
            Section = "Corpus" 
        },
        ["Scrofa Railgun Moa Eximus"] = {
            Image = "NokkoRailgunBiped.png",
            Name = "Scrofa Railgun Moa Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Research Chief"] = {
            Image = "NokkoLabVIPAvatar.png",
            Name = "Scrofa Research Chief",
            Section = "Corpus" 
        },
        ["Scrofa Shield Osprey"] = {
            Image = "NokkoFlyingSupport.png",
            Name = "Scrofa Shield Osprey",
            Section = "Corpus" 
        },
        ["Scrofa Shield Osprey Eximus"] = {
            Image = "NokkoFlyingSupport.png",
            Name = "Scrofa Shield Osprey Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Shockwave Moa"] = {
            Image = "NokkoShockwaveBiped.png",
            Name = "Scrofa Shockwave Moa",
            Section = "Corpus" 
        },
        ["Scrofa Shockwave Moa Eximus"] = {
            Image = "NokkoShockwaveBiped.png",
            Name = "Scrofa Shockwave Moa Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Sniper Ranger"] = {
            Image = "NokkoSniper.png",
            Name = "Scrofa Sniper Ranger",
            Section = "Corpus" 
        },
        ["Scrofa Sniper Ranger Eximus"] = {
            Image = "NokkoSniper.png",
            Name = "Scrofa Sniper Ranger Eximus",
            Section = "Corpus" 
        },
        ["Scrofa Strike Director"] = {
            Image = "NokkoColonyVIPAvatarB.png",
            Name = "Scrofa Strike Director",
            Section = "Corpus" 
        },
        ["Scyto Raknoid"] = {
            Image = "ScytoRaknoid.png",
            Name = "Scyto Raknoid",
            Section = "Corpus" 
        },
        ["Security Camera"] = {
            Image = "CodexObjSecurityCamera.png",
            Name = "Security Camera",
            Section = "Corpus" 
        },
        ["Security Infested Hive"] = {
            Image = "InfestedHiveF.png",
            Name = "Security Infested Hive",
            Section = "Infestation" 
        },
        ["Seeker"] = { 
         	Image = "GrineerMarinePistolAvatar.png", 
         	Name = "Seeker", 
         	Section = "Grineer" 
        },
        ["Seeker Eximus"] = {
            Image = "GrineerMarinePistolAvatar.png",
            Name = "Seeker Eximus",
            Section = "Grineer" 
        },
        ["Sensor Regulator"] = { 
         	Image = "RegulatorDE.png", 
         	Name = "Sensor Regulator", 
         	Section = "Grineer" 
        },
        ["Sensor Regulator Eximus"] = {
            Image = "RegulatorDE.png",
            Name = "Sensor Regulator Eximus",
            Section = "Grineer" 
        },
        ["Senta Turret A"] = {
            Image = "FortressAutoTurret.png",
            Link = "Turret#Senta Turret",
            Name = "Senta Turret",
            Section = "Corpus" 
        },
        ["Senta Turret B"] = {
            Image = "CorpusTurret.png",
            Link = "Turret#Senta Turret",
            Name = "Senta Turret",
            Section = "Corpus" 
        },
        ["Senta Turret C"] = {
            Caption = "Orb Vallis",
            Image = "CodexObjTurret.png",
            Link = "Turret#Senta Turret (Orb Vallis)",
            Name = "Senta Turret",
            Section = "Corpus" 
        },
        ["Sentient Research Director"] = {
            Image = "SentientResearchDirector.png",
            Name = "Sentient Research Director",
            Section = "Corpus" 
        },
        ["Sentinel Stover"] = {
            Image = "StoverCommon.png",
            Link = "Conservation",
            Name = "Sentinel Stover",
            Section = "Unaffiliated" 
        },
        ["Septic Cryptilex"] = {
            Image = "SepticCryptilex.png",
            Link = "Conservation",
            Name = "Septic Cryptilex",
            Section = "Unaffiliated" 
        },
        ["Shadow Stalker"] = { 
         	Image = "SentientStalker.png", 
         	Name = "Shadow Stalker", 
         	Section = "Stalker" 
        },
        ["Shield Dargyn"] = { 
         	Image = "GrnSkiffShield.png", 
         	Name = "Shield Dargyn", 
         	Section = "Grineer" 
        },
        ["Shield Dargyn Eximus"] = {
            Image = "GrnSkiffShield.png",
            Name = "Shield Dargyn Eximus",
            Section = "Grineer" 
        },
        ["Shield Lancer"] = { 
         	Image = "ShieldLancerAvatar.png", 
         	Name = "Shield Lancer", 
         	Section = "Grineer" 
        },
        ["Shield Lancer Eximus"] = {
            Image = "ShieldLancerAvatar.png",
            Name = "Shield Lancer Eximus",
            Section = "Grineer" 
        },
        ["Shield Osprey"] = {
            Caption = "Venus Proxima",
            Image = "OspreyShield.png",
            Name = "Shield Osprey",
            Section = "Corpus" 
        },
        ["Shield Osprey Eximus"] = {
            Image = "OspreyShield.png",
            Name = "Shield Osprey Eximus",
            Section = "Corpus" 
        },
        ["Shield-Hellion Dargyn"] = {
            Image = "GrnSkiffMissileShield.png",
            Name = "Shield-Hellion Dargyn",
            Section = "Grineer" 
        },
        ["Shield-Hellion Dargyn Eximus"] = {
            Image = "GrnSkiffMissileShield.png",
            Name = "Shield-Hellion Dargyn Eximus",
            Section = "Grineer" 
        },
        ["Shik Tal"] = { 
         	Image = "DeathSquadBlue.png", 
         	Name = "Shik Tal", 
         	Section = "Grineer" 
        },
        ["Shock Draga"] = { 
         	Image = "EelFrogLancer.png", 
         	Name = "Shock Draga", 
         	Section = "Grineer" 
        },
        ["Shockwave MOA"] = { 
         	Image = "MoaShockwave.png", 
         	Name = "Shockwave MOA", 
         	Section = "Corpus" 
        },
        ["Shockwave MOA Eximus"] = { 
         	Image = "MoaShockwave.png", 
         	Name = "Shockwave MOA Eximus", 
         	Section = "Corpus" 
        },
        ["Sikula"] = { 
         	Image = "WaterMineDrone.png", 
         	Name = "Sikula", 
         	Section = "Grineer" 
        },
        ["Shuffling Fragment"] = {
            Image = "ShufflingFragment.png",
            Name = "Shuffling Fragment",
            Section = "The Murmur" 
        },
        ["Shuffling Fragment Eximus"] = {
            Image = "ShufflingFragment.png",
            Name = "Shuffling Fragment Eximus",
            Section = "The Murmur" 
        },
        ["Slo Comba"] = { 
         	Image = "SloComba.png", 
         	Name = "Slo Comba", 
         	Section = "Corpus" 
        },
        ["Slo Scrambus"] = { 
         	Image = "SloScrambus.png", 
         	Name = "Slo Scrambus", 
         	Section = "Corpus" 
        },
        ["Sly Vulpaphyla"] = {
            Image = "InfestedCritterA.png",
            Link = "Conservation",
            Name = "Sly Vulpaphyla",
            Section = "Unaffiliated" 
        },
        ["Sniper Crewman"] = { 
         	Image = "CrewmanSniper.png", 
         	Name = "Sniper Crewman", 
         	Section = "Corpus" 
        },
        ["Sniper Crewman Eximus"] = {
            Image = "CrewmanSniper.png",
            Name = "Sniper Crewman Eximus",
            Section = "Corpus" 
        },
        ["Specter Particles"] = { 
         	Image = "SpecterParticles.png", 
         	Name = "Specter Particles", 
         	Section = "Corpus" 
        },
        ["Splendid Mergoo"] = { 
         	Image = "MergooRare.png", 
         	Link = "Conservation",
         	Name = "Splendid Mergoo", 
         	Section = "Unaffiliated" 
        },
        ["Sporule Avichaea"] = {
            Image = "SporuleAvichaea.png",
            Link = "Conservation",
            Name = "Sporule Avichaea",
            Section = "Unaffiliated" 
        },
        ["Spotted Bolarola"] = {
            Image = "BolarolaCommon.png",
            Link = "Conservation",
            Name = "Spotted Bolarola",
            Section = "Unaffiliated" 
        },
        ["Sprag"] = { 
         	Image = "Sprag.png", 
         	Name = "Sprag", 
         	Section = "Grineer" 
        },
        ["Stabilization Infested Hive"] = {
            Image = "InfestedHiveE.png",
            Name = "Stabilization Infested Hive",
            Section = "Infestation" 
        },
        ["Stalker"] = {
            Image = "Stalker_d.png", 
            Name = "Stalker", 
            Section = "Stalker" 
        },
        ["Subterranean Pobber"] = {
            Image = "PobberRare.png",
            Link = "Conservation",
            Name = "Subterranean Pobber",
            Section = "Unaffiliated" 
        },
        ["Summulyst"] = { 
         	Image = "Summulyst.png", 
         	Name = "Summulyst", 
         	Section = "Sentient" 
        },
		["Sump Arcus"] = {
			Image = "SumpArcus.png",
			Name = "Sump Arcus",
			Section = "Sump Dazannah" 
		},
		["Sump Arcus Eximus"] = {
			Image = "SumpArcus.png",
			Name = "Sump Arcus Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Bushi"] = {
			Image = "SumpBushi.png",
			Name = "Sump Bushi",
			Section = "Sump Dazannah" 
		},
		["Sump Bushi Eximus"] = {
			Image = "SumpBushi.png",
			Name = "Sump Bushi Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Breachgunner"] = {
			Image = "SumpBreachgunner.png",
			Name = "Sump Breachgunner",
			Section = "Sump Dazannah" 
		},
		["Sump Breachgunner Eximus"] = {
			Image = "SumpBreachgunner.png",
			Name = "Sump Breachgunner Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Captor"] = {
			Image = "SumpCaptor.png",
			Name = "Sump Captor",
			Section = "Sump Dazannah" 
		},
		["Sump Cataphract Eximus A"] = {
			Image = "SumpCataphract.png",
			Name = "Sump Cataphract Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Cataphract Eximus B"] = {
			Image = "SumpCataphract.png",
			Name = "Sump Cataphract Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Cataphract Eximus C"] = {
			Image = "SumpCataphract.png",
			Name = "Sump Cataphract Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Feldsher"] = {
			Image = "SumpFeldsher.png",
			Name = "Sump Feldsher",
			Section = "Sump Dazannah" 
		},
		["Sump Feldsher Eximus"] = {
			Image = "SumpFeldsher.png",
			Name = "Sump Feldsher Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Fusilier"] = {
			Image = "SumpFusilier.png",
			Name = "Sump Fusilier",
			Section = "Sump Dazannah" 
		},
		["Sump Fusilier Eximus"] = {
			Image = "SumpFusilier.png",
			Name = "Sump Fusilier Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Grenadier A"] = {
			Image = "SumpGrenadier.png",
			Name = "Sump Grenadier",
			Section = "Sump Dazannah" 
		},
		["Sump Grenadier B"] = {
			Image = "SumpGrenadier.png",
			Name = "Sump Grenadier",
			Section = "Sump Dazannah" 
		},
		["Sump Sandstalker"] = {
			Image = "SumpSandstalker.png",
			Name = "Sump Sandstalker",
			Section = "Sump Dazannah" 
		},
		["Sump Sandstalker Eximus"] = {
			Image = "SumpSandstalker.png",
			Name = "Sump Sandstalker Eximus",
			Section = "Sump Dazannah" 
		},
		["Sump Marauder"] = {
			Image = "SumpMarauder.png",
			Name = "Sump Marauder",
			Section = "Sump Dazannah" 
		},
		["Sump Marauder Eximus"] = {
			Image = "SumpMarauder.png",
			Name = "Sump Marauder Eximus",
			Section = "Sump Dazannah" 
		},
        ["Sunny Pobber"] = {
            Image = "PobberCommon.png",
            Link = "Conservation",
            Name = "Sunny Pobber",
            Section = "Unaffiliated" 
        },
		["Support Drone"] = {
			Image = "SupportDrone.png",
			Name = "Support Drone",
			Section = "Sump Dazannah" 
		},
        ["Swarm Mutalist MOA"] = {
            Image = "NaniteInfestedMoa.png",
            Name = "Swarm Mutalist MOA",
            Section = "Infestation" 
        },
        ["Swarm Mutalist MOA (2)"] = {
            Caption = "Duplicate entry",
            Image = "NaniteInfestedMoa.png",
            Name = "Swarm Mutalist MOA",
            Section = "Infestation"
        },
        ["Swarm Mutalist MOA Eximus"] = {
            Image = "NaniteInfestedMoa.png",
            Name = "Swarm Mutalist MOA Eximus",
            Section = "Infestation" 
        },
        ["Swimmer Horrasque"] = {
            Image = "HorrasqueUncommon.png",
            Link = "Conservation",
            Name = "Swimmer Horrasque",
            Section = "Unaffiliated" 
        },
        ["Symbilyst"] = { 
         	Image = "Symbilyst.png", 
         	Name = "Symbilyst", 
         	Section = "Sentient" 
        },
        ["Syzygy Attack Drone"] = {
            Image = "NokkoInfFlyingAttack.png",
            Name = "Syzygy Attack Drone",
            Section = "Other" 
        },
        ["Syzygy Denial Bursa"] = {
            Image = "NokkoInfRiotBipedControl.png",
            Name = "Syzygy Denial Bursa",
            Section = "Other" 
        },
        ["Syzygy Light Trencher"] = {
            Image = "NokkoInfMeleeHeavy.png",
            Name = "Syzygy Light Trencher",
            Section = "Other" 
        },
        ["Syzygy Light Trencher Eximus"] = {
            Image = "NokkoInfMeleeHeavy.png",
            Name = "Syzygy Light Trencher Eximus",
            Section = "Other" 
        },
        ["Syzygy Mite Raknoid"] = {
            Image = "NokkoInfMini.png",
            Name = "Syzygy Mite Raknoid",
            Section = "Other" 
        },
        ["Syzygy Prod Crewman"] = {
            Image = "NokkoInfSpaceman.png",
            Name = "Syzygy Prod Crewman",
            Section = "Other" 
        },
        ["Syzygy Prod Crewman Eximus"] = {
            Image = "NokkoInfSpaceman.png",
            Name = "Syzygy Prod Crewman Eximus",
            Section = "Other" 
        },
        ["Syzygy Shockwave Moa"] = {
           Image = "NokkoInfRangedLight.png",
            Name = "Syzygy Shockwave Moa",
            Section = "Other" 
        },
        ["Syzygy Shockwave Moa Eximus"] = {
           Image = "NokkoInfRangedLight.png",
            Name = "Syzygy Shockwave Moa Eximus",
            Section = "Other" 
        },
        ["Syzygy Sniper Ranger"] = {
            Image = "NokkoInfSniper.png",
            Name = "Syzygy Sniper Ranger",
            Section = "Other" 
        },
        ["Syzygy Sniper Ranger Eximus"] = {
            Image = "NokkoInfSniper.png",
            Name = "Syzygy Sniper Ranger Eximus",
            Section = "Other" 
        },
        ["Tar Mutalist MOA"] = {
            Image = "SlowInfestedMoa.png",
            Name = "Tar Mutalist MOA",
            Section = "Infestation" 
        },
        ["Tar Mutalist MOA Eximus"] = {
            Image = "SlowInfestedMoa.png",
            Name = "Tar Mutalist MOA Eximus",
            Section = "Infestation" 
        },
        ["Tarask Bursa"] = { 
         	Image = "TaraskBursa.png", 
         	Name = "Tarask Bursa", 
         	Section = "Corpus" 
        },
        ["Tarask Bursa Eximus"] = {
            Image = "TaraskBursa.png",
            Name = "Tarask Bursa Eximus",
            Section = "Corpus"
        },
        ["Taro Basilisk"] = {
         	Image = "TaroBasilisk.png", 
         	Name = "Taro Basilisk", 
         	Section = "Corpus" 
        },
        ["Taro Crewman"] = { 
         	Image = "TaroCrewman.png", 
         	Name = "Taro Crewman", 
         	Section = "Corpus" 
        },
        ["Taro Crewman Eximus"] = {
            Image = "TaroCrewman.png",
            Name = "Taro Crewman Eximus",
            Section = "Corpus"
        },
        ["Taro Crewship"] = { 
         	Image = "TaroCrewship.png", 
         	Name = "Taro Crewship", 
         	Section = "Corpus" 
        },
        ["Taro Detron Crewman"] = {
            Image = "TaroDetronCrewman.png",
            Name = "Taro Detron Crewman",
            Section = "Corpus" 
        },
        ["Taro Detron Crewman Eximus"] = {
            Image = "TaroDetronCrewman.png",
            Name = "Taro Detron Crewman Eximus",
            Section = "Corpus"
        },
        ["Taro Disc MOA"] = { 
         	Image = "TaroDiscMOA.png", 
         	Name = "Taro Disc MOA", 
         	Section = "Corpus" 
        },
        ["Taro Disc MOA Eximus"] = {
            Image = "TaroDiscMOA.png",
            Name = "Taro Disc MOA Eximus",
            Section = "Corpus"
        },
        ["Taro Elite Crewman"] = {
            Image = "TaroEliteCrewman.png",
            Name = "Taro Elite Crewman",
            Section = "Corpus" 
        },
        ["Taro Elite Crewman Eximus"] = {
            Image = "TaroEliteCrewman.png",
            Name = "Taro Elite Crewman Eximus",
            Section = "Corpus"
        },
        ["Taro Engineer"] = { 
         	Image = "TaroEngineer.png", 
         	Name = "Taro Engineer", 
         	Section = "Corpus" 
        },
        ["Taro Engineer Eximus"] = {
            Image = "TaroEngineer.png",
            Name = "Taro Engineer Eximus",
            Section = "Corpus"
        },
        ["Taro Gox"] = { 
         	Image = "TaroGox.png", 
         	Name = "Taro Gox", 
         	Section = "Corpus" 
        },
        ["Taro Harpi"] = { 
          	Image = "TaroHarpi.png", 
          	Name = "Taro Harpi", 
          	Section = "Corpus" 
        },
        ["Taro MOA"] = { 
         	Image = "TaroMOA.png", 
         	Name = "Taro MOA", 
         	Section = "Corpus" 
        },
        ["Taro MOA Eximus"] = {
            Image = "TaroMOA.png",
            Name = "Taro MOA Eximus",
            Section = "Corpus"
        },
        ["Taro Nullifier Crewman"] = {
            Image = "TaroNullifierCrewman.png",
            Name = "Taro Nullifier Crewman",
            Section = "Corpus" 
        },
        ["Taro Nullifier Crewman Eximus"] = {
            Image = "TaroNullifierCrewman.png",
            Name = "Taro Nullifier Crewman Eximus",
            Section = "Corpus"
        },
        ["Taro Numon"] = { 
         	Image = "TaroNumon.png", 
         	Name = "Taro Numon", 
         	Section = "Corpus" 
        },
        ["Taro Numon Eximus"] = {
            Image = "TaroNumon.png",
            Name = "Taro Numon Eximus",
            Section = "Corpus"
        },
        ["Taro Pilot"] = { 
         	Image = "TaroPilot.png", 
         	Name = "Taro Pilot", 
         	Section = "Corpus" 
        },
        ["Taro Pilot Eximus"] = {
            Image = "TaroPilot.png",
            Name = "Taro Pilot Eximus",
            Section = "Corpus"
        },
        ["Taro Railgun MOA"] = { 
         	Image = "TaroRailgunMOA.png", 
         	Name = "Taro Railgun MOA", 
         	Section = "Corpus" 
        },
        ["Taro Ranger Crewman"] = {
            Image = "TaroRangerCrewman.png",
            Name = "Taro Ranger Crewman",
            Section = "Corpus" 
        },
        ["Taro Ranger Crewman Eximus"] = {
            Image = "TaroRangerCrewman.png",
            Name = "Taro Ranger Crewman Eximus",
            Section = "Corpus"
        },
        ["Taro Secura Osprey"] = {
            Image = "TaroSecuraOsprey.png",
            Name = "Taro Secura Osprey",
            Section = "Corpus" 
        },
        ["Taro Shield Osprey"] = {
            Image = "TaroSecuraOsprey.png",
            Name = "Taro Shield Osprey",
            Section = "Corpus" 
        },
        ["Taro Shield Osprey Eximus"] = {
            Image = "TaroSecuraOsprey.png",
            Name = "Taro Shield Osprey Eximus",
            Section = "Corpus"
        },
        ["Taro Shockwave MOA"] = {
            Image = "TaroShockwaveMOA.png",
            Name = "Taro Shockwave MOA",
            Section = "Corpus" 
        },
        ["Taro Shockwave MOA Eximus"] = {
            Image = "TaroShockwaveMOA.png",
            Name = "Taro Shockwave MOA Eximus",
            Section = "Corpus"
        },
        ["Taro Stropha Crewman"] = {
            Image = "TaroStrophaCrewman.png",
            Name = "Taro Stropha Crewman",
            Section = "Corpus" 
        },
        ["Taro Stropha Crewman Eximus"] = {
            Image = "TaroStrophaCrewman.png",
            Name = "Taro Stropha Crewman Eximus",
            Section = "Corpus"
        },
        ["Taro Tech"] = { 
         	Image = "TaroTech.png", 
         	Name = "Taro Tech", 
         	Section = "Corpus" 
        },
        ["Taro Tech Eximus"] = {
            Image = "TaroTech.png",
            Name = "Taro Tech Eximus",
            Section = "Corpus"
        },
        ["Taro Vambac"] = { 
         	Image = "TaroVambac.png", 
         	Name = "Taro Vambac", 
         	Section = "Corpus" 
        },
        ["Taro Vambac Eximus"] = {
            Image = "TaroVambac.png",
            Name = "Taro Vambac Eximus",
            Section = "Corpus"
        },
        ["Taro Weaver"] = {
            Image = "TaroWeaverElite.png",
            Name = "Taro Weaver",
            Section = "Corpus" 
        },
        ["Taro Zerca"] = { 
         	Image = "TaroZerca.png", 
         	Name = "Taro Zerca", 
         	Section = "Corpus" 
        },
        ["Taro Zerca Eximus"] = {
            Image = "TaroZerca.png",
            Name = "Taro Zerca Eximus",
            Section = "Corpus"
        },
        ["Temporal Dreg"] = { 
         	Image = "GrnStasisDrone.png", 
         	Name = "Temporal Dreg", 
         	Section = "Grineer" 
        },
        ["Techrot Babau"] = {
            Image = "InfestedBabau.png",
            Name = "Techrot Babau",
            Section = "Techrot" 
        },
        ["Techrot Babau Eximus"] = {
            Image = "InfestedBabau.png",
            Name = "Techrot Babau Eximus",
            Section = "Techrot" 
        },
        ["Techrot Galliflex"] = {
            Image = "TechrotRunner.png",
            Name = "Techrot Galliflex",
            Section = "Techrot" 
        },
        ["Techrot Galliflex Eximus"] = {
            Image = "TechrotRunner.png",
            Name = "Techrot Galliflex Eximus",
            Section = "Techrot" 
        },
        ["Techrot Matmas"] = {
            Image = "InfestedUnadoza.png",
            Name = "Techrot Matmas",
            Section = "Techrot" 
        },
        ["Techrot Matmas Eximus"] = {
            Image = "InfestedUnadoza.png",
            Name = "Techrot Matmas Eximus",
            Section = "Techrot" 
        },
        ["Techrot Miasmite"] = {
            Image = "InfestedMaggot.png",
            Name = "Techrot Miasmite",
            Section = "Techrot" 
        },
        ["Techrot Obsolyte"] = {
            Image = "InfestedAncient.png",
            Name = "Techrot Obsolyte",
            Section = "Techrot" 
        },
        ["Techrot Obsolyte Eximus"] = {
            Image = "InfestedAncient.png",
            Name = "Techrot Obsolyte Eximus",
            Section = "Techrot" 
        },
        ["Techrot Skuzzi"] = {
            Image = "InfestedMutalist.png",
            Name = "Techrot Skuzzi",
            Section = "Techrot" 
        },
        ["Techrot Skuzzi Eximus"] = {
            Image = "InfestedMutalist.png",
            Name = "Techrot Skuzzi Eximus",
            Section = "Techrot" 
        },
        ["Techrot Volatile Galliflex"] = {
            Image = "InfestedVolatileRunner.png",
            Name = "Techrot Volatile Galliflex",
            Section = "Techrot" 
        },
        ["Terra Ambulas"] = {
            Image = "TerraAmbulas.png",
            Name = "Terra Ambulas",
            Section = "Corpus" 
        },
        ["Terra Attack Drone"] = {
            Image = "TerraAttackDrones.png",
            Name = "Terra Attack Drone",
            Section = "Corpus" 
        },
        ["Terra Attack Drone Eximus"] = {
            Image = "TerraAttackDrones.png",
            Name = "Terra Attack Drone Eximus",
            Section = "Corpus" 
        },
        ["Terra Crewman"] = {
            Image = "TerraCrewman.png",
            Name = "Terra Crewman",
            Section = "Corpus" 
        },
        ["Terra Crewman Eximus A"] = {
            Image = "TerraCrewman.png",
            Name = "Terra Crewman Eximus",
            Section = "Corpus" 
        },
        ["Terra Crewman Eximus B"] = {
            Caption = "Deepmines",
            Image = "TerraCrewmandeepmines.png",
            Name = "Terra Crewman Eximus",
            Section = "Corpus"
        },
        ["Terra Elite Crewman"] = {
            Image = "TerraEliteCrewman.png",
            Name = "Terra Elite Crewman",
            Section = "Corpus" 
        },
        ["Terra Elite Crewman Eximus"] = {
            Image = "TerraEliteCrewman.png",
            Name = "Terra Elite Crewman Eximus",
            Section = "Corpus" 
        },
        ["Terra Elite Embattor MOA"] = {
            Image = "TerraEliteEmbattorMOA.png",
            Name = "Terra Elite Embattor MOA",
            Section = "Corpus" 
        },
        ["Terra Elite Embattor MOA Eximus"] = {
            Image = "TerraEliteEmbattorMOA.png",
            Name = "Terra Elite Embattor MOA Eximus",
            Section = "Corpus" 
        },
        ["Terra Elite Overtaker"] = {
            Image = "TerraEliteOvertaker.png",
            Name = "Terra Elite Overtaker",
            Section = "Corpus" 
        },
        ["Terra Elite Overtaker Eximus"] = {
            Image = "TerraEliteOvertaker.png",
            Name = "Terra Elite Overtaker Eximus",
            Section = "Corpus" 
        },
        ["Terra Elite Provisor"] = {
            Image = "TerraEliteProvisor.png",
            Name = "Terra Elite Provisor",
            Section = "Corpus" 
        },
        ["Terra Elite Provisor Eximus"] = {
            Image = "TerraEliteProvisor.png",
            Name = "Terra Elite Provisor Eximus",
            Section = "Corpus" 
        },
        ["Terra Elite Raptor SX"] = {
            Image = "TerraEliteRaptorSX.png",
            Name = "Terra Elite Raptor SX",
            Section = "Corpus" 
        },
        ["Terra Elite Trencher"] = {
            Image = "TerraEliteTrencher.png",
            Name = "Terra Elite Trencher",
            Section = "Corpus" 
        },
        ["Terra Elite Trencher Eximus"] = {
            Image = "TerraEliteTrencher.png",
            Name = "Terra Elite Trencher Eximus",
            Section = "Corpus" 
        },
        ["Terra Embattor MOA"] = {
            Image = "TerraEmbattorMOA.png",
            Name = "Terra Embattor MOA",
            Section = "Corpus" 
        },
        ["Terra Embattor MOA Eximus"] = {
            Image = "TerraEmbattorMOA.png",
            Name = "Terra Embattor MOA Eximus",
            Section = "Corpus" 
        },
        ["Terra Jackal"] = { 
         	Image = "TerraJackal.png", 
         	Name = "Terra Jackal", 
         	Section = "Corpus" 
        },
        ["Terra Jailer"] = { 
         	Image = "TerraJailer.png", 
         	Name = "Terra Jailer", 
         	Section = "Corpus" 
        },
        ["Terra Manker"] = { 
         	Image = "TerraManker.png", 
         	Name = "Terra Manker", 
         	Section = "Corpus" 
        },
        ["Terra Manker Eximus"] = { 
         	Image = "TerraManker.png", 
         	Name = "Terra Manker Eximus", 
         	Section = "Corpus" 
        },
        ["Terra Manker MOA"] = { 
         	Image = "TerraMOA.png", 
         	Name = "Terra MOA", 
         	Section = "Corpus" 
        },
        ["Terra Manker MOA Eximus"] = { 
         	Image = "TerraMOA.png", 
         	Name = "Terra MOA Eximus", 
         	Section = "Corpus" 
        },
        ["Terra Overtaker"] = { 
         	Image = "TerraOvertaker.png", 
         	Name = "Terra Overtaker", 
         	Section = "Corpus" 
        },
        ["Terra Overtaker Eximus"] = {
            Image = "TerraOvertaker.png",
            Name = "Terra Overtaker Eximus",
            Section = "Corpus" 
        },
        ["Terra Plasmor Crewman"] = {
            Image = "TerraPlasmorCrewman.png",
            Name = "Terra Plasmor Crewman",
            Section = "Corpus" 
        },
        ["Terra Plasmor Crewman Eximus"] = {
            Image = "TerraPlasmorCrewman.png",
            Name = "Terra Plasmor Crewman Eximus",
            Section = "Corpus" 
        },
        ["Terra Provisor"] = { 
         	Image = "TerraProvisor.png", 
         	Name = "Terra Provisor", 
         	Section = "Corpus" 
        },
        ["Terra Provisor Eximus"] = {
            Image = "TerraProvisor.png",
            Name = "Terra Provisor Eximus",
            Section = "Corpus" 
        },
        ["Terra Raptor SX"] = { 
         	Image = "TerraRaptorSX.png", 
         	Name = "Terra Raptor SX", 
         	Section = "Corpus" 
        },
        ["Terra Shield Osprey"] = {
            Image = "TerraShieldOsprey.png",
            Name = "Terra Shield Osprey",
            Section = "Corpus" 
        },
        ["Terra Shield Osprey Eximus"] = {
            Image = "TerraShieldOsprey.png",
            Name = "Terra Shield Osprey Eximus",
            Section = "Corpus" 
        },
        ["Terra Shockwave MOA"] = {
            Image = "TerraShockwaveMOA.png",
            Name = "Terra Shockwave MOA",
            Section = "Corpus" 
        },
        ["Terra Shockwave MOA Eximus"] = {
            Image = "TerraShockwaveMOA.png",
            Name = "Terra Shockwave MOA Eximus",
            Section = "Corpus" 
        },
        ["Terra Sniper Crewman"] = {
            Image = "TerraSniperCrewman.png",
            Name = "Terra Sniper Crewman",
            Section = "Corpus" 
        },
        ["Terra Sniper Crewman Eximus"] = {
            Image = "TerraSniperCrewman.png",
            Name = "Terra Sniper Crewman Eximus",
            Section = "Corpus" 
        },
        ["Terra Trencher"] = { 
         	Image = "TerraTrencher.png", 
         	Name = "Terra Trencher", 
         	Section = "Corpus" 
        },
        ["Terra Trencher Eximus"] = {
            Image = "TerraTrencher.png",
            Name = "Terra Trencher Eximus",
            Section = "Corpus" 
        },
        ["The Anatomizer"] = {
            Image = "TheAnatomizer.png",
            Name = "The Anatomizer",
            Section = "The Murmur" 
        },
        ["The Anatomizer Eximus"] = {
            Image = "TheAnatomizer.png",
            Name = "The Anatomizer Eximus",
            Section = "The Murmur" 
        },
        ["The Fragmented Suzerain"] = {
            Image = "TheFragmentedSuzerain.png",
            Name = "The Fragmented Suzerain",
            Section = "The Murmur" 
        },
        ["The Hollow Vein"] = {
            Image = "TheHollowVein.png",
            Name = "The Hollow Vein",
            Section = "The Murmur" 
        },
        ["The Hollow Vein Eximus"] = {
            Image = "TheHollowVein.png",
            Name = "The Hollow Vein Eximus",
            Section = "The Murmur" 
        },
        ["The Severed Warden"] = {
            Image = "TheSeveredWarden.png",
            Name = "The Severed Warden",
            Section = "The Murmur" 
        },
        ["The Severed Warden Eximus"] = {
            Image = "TheSeveredWarden.png",
            Name = "The Severed Warden Eximus",
            Section = "The Murmur" 
        },
        ["The Raptor"] = { 
         	Image = "RaptorTwoLaser.png", 
         	Name = "The Raptor", 
         	Section = "Corpus" 
        },
        ["The Sergeant"] = { 
         	Image = "BossNefAnyo.png", 
         	Name = "The Sergeant", 
         	Section = "Corpus" 
        },
        ["The Unseeing Herald"] = {
            Image = "TheUnseeingHerald.png",
            Name = "The Unseeing Herald",
            Section = "The Murmur" 
        },
        ["Thorny Bolarola"] = {
            Image = "BolarolaRare.png",
            Link = "Conservation",
            Name = "Thorny Bolarola",
            Section = "Unaffiliated" 
        },
        ["Thrax Centurion"] = {
            Image = "ThraxCenturion.png",
            Name = "Thrax Centurion",
            Section = "Unaffiliated" 
        },
        ["Thrax Legatus"] = {
            Image = "ThraxLegatus.png",
            Name = "Thrax Legatus",
            Section = "Unaffiliated" 
        },
        ["Tia Mayn"] = { 
         	Image = "CCTeamCStealthAgent.png", 
         	Name = "Tia Mayn", 
         	Section = "Corpus" 
        },
        ["Tomb Guardian"] = { 
         	Image = "HostileRockman.png", 
         	Name = "Tomb Guardian", 
         	Section = "Unaffiliated" 
        },
        ["Tomb Protector"] = { 
         	Image = "SandmanBoss.png", 
         	Name = "Tomb Protector", 
         	Section = "Unaffiliated" 
        },
        ["Tomb Protector Effigy"] = {
            Image = "InarosGolem.png",
            Name = "Tomb Protector Effigy",
            Section = "Unaffiliated" 
        },
        ["Torment"] = {
            Image = "ControlAcolyte.png",
            Name = "Torment",
            Section = "Stalker" 
        },
        ["Toxic Ancient"] = {
            Image = "ToxicAncientAvatar.png",
            Name = "Toxic Ancient",
            Section = "Infestation" 
        },
        ["Toxic Ancient Eximus"] = {
            Image = "ToxicAncientAvatar.png",
            Name = "Toxic Ancient Eximus",
            Section = "Infestation" 
        },
        ["Toxic Crawler"] = {
            Image = "ToxicCrawlerDE.png",
            Name = "Toxic Crawler",
            Section = "Infestation" 
        },
        ["Toxic Crawler Eximus"] = {
            Image = "ToxicCrawlerDE.png",
            Name = "Toxic Crawler Eximus",
            Section = "Infestation" 
        },
--        ["Trapper Drone"] = {
--            Image = "TrapperDrone.png",
--            Name = "Trapper Drone",
--            Section = "Anarch" 
--        },
--        ["Trapper Drone Eximus"] = {
--            Image = "TrapperDrone.png",
--            Name = "Trapper Drone Eximus",
--            Section = "Anarch" 
--        },
        ["Treasurer"] = { 
         	Image = "Treasurer.png", 
         	Name = "Treasurer", 
         	Section = "Corpus" 
        },
        ["Trinity Specter"] = { 
         	Image = "TrinityHelmet.png", 
         	Name = "Trinity Specter", 
         	Section = "Orokin" 
        },
        ["Trooper"] = { 
         	Image = "ShotgunLancerAvatar.png", 
         	Name = "Trooper", 
         	Section = "Grineer" 
        },
        ["Trooper Eximus"] = {
            Image = "ShotgunLancerAvatar.png",
            Name = "Trooper Eximus",
            Section = "Grineer" 
        },
        ["Trooper Survivor"] = {
            Image = "ShotgunLancerAvatar.png",
            Name = "Trooper Survivor",
            Section = "Grineer" 
        },
        ["Tusk Ballista"] = {
            Image = "EidolonGrineerFemale.png",
            Name = "Tusk Ballista",
            Section = "Grineer" 
        },
        ["Tusk Ballista Eximus"] = {
            Image = "EidolonGrineerFemale.png",
            Name = "Tusk Ballista Eximus",
            Section = "Grineer" 
        },
        ["Tusk Bolkor"] = { 
         	Image = "BigDripShip.png", 
         	Name = "Tusk Bolkor", 
         	Section = "Grineer" 
        },
        ["Tusk Bombard"] = { 
         	Image = "EidolonRocketBombard.png", 
         	Name = "Tusk Bombard", 
         	Section = "Grineer" 
        },
        ["Tusk Bombard Eximus"] = {
            Image = "EidolonRocketBombard.png",
            Name = "Tusk Bombard Eximus",
            Section = "Grineer" 
        },
        ["Tusk Butcher"] = { 
         	Image = "EidolonBladeSawman.png", 
         	Name = "Tusk Butcher", 
         	Section = "Grineer" 
        },
        ["Tusk Butcher Eximus"] = {
            Image = "EidolonBladeSawman.png",
            Name = "Tusk Butcher Eximus",
            Section = "Grineer" 
        },
        ["Tusk Carabus"] = { 
         	Image = "EidolonVipGruntDrone.png", 
         	Name = "Tusk Carabus", 
         	Section = "Grineer" 
        },
        ["Tusk Command Dargyn"] = {
            Image = "EidolonVipSkiff.png",
            Name = "Tusk Command Dargyn",
            Section = "Grineer" 
        },
        ["Tusk Dargyn"] = {
            Image = "GrnSkiff.png",
            Name = "Tusk Dargyn",
            Section = "Grineer" 
        },
        ["Tusk Elite Lancer"] = {
            Image = "EidolonEliteRifleLancer.png",
            Name = "Tusk Elite Lancer",
            Section = "Grineer" 
        },
        ["Tusk Elite Lancer Eximus"] = {
            Image = "EidolonEliteRifleLancer.png",
            Name = "Tusk Elite Lancer Eximus",
            Section = "Grineer" 
        },
        ["Tusk Eviscerator"] = {
            Image = "EidolonEvisceratorLancer.png",
            Name = "Tusk Eviscerator",
            Section = "Grineer" 
        },
        ["Tusk Eviscerator Eximus"] = {
            Image = "EidolonEvisceratorLancer.png",
            Name = "Tusk Eviscerator Eximus",
            Section = "Grineer" 
        },
        ["Tusk Firbolg"] = { 
         	Image = "GrineerDropShip.png", 
         	Name = "Tusk Firbolg", 
         	Section = "Grineer" 
        },
        ["Tusk Flameblade"] = {
            Image = "EidolonBlowtorchSawman.png",
            Name = "Tusk Flameblade",
            Section = "Grineer" 
        },
        ["Tusk Flameblade Eximus"] = {
            Image = "EidolonBlowtorchSawman.png",
            Name = "Tusk Flameblade Eximus",
            Section = "Grineer" 
        },
        ["Tusk Heavy Gunner"] = {
            Image = "EidolonMinigunBombard.png",
            Name = "Tusk Heavy Gunner",
            Section = "Grineer" 
        },
        ["Tusk Heavy Gunner Eximus"] = {
            Image = "EidolonMinigunBombard.png",
            Name = "Tusk Heavy Gunner Eximus",
            Section = "Grineer" 
        },
        ["Tusk Hellion"] = { 
         	Image = "EidolonJetpackMarine.png", 
         	Name = "Tusk Hellion", 
         	Section = "Grineer" 
        },
        ["Tusk Hellion Eximus"] = {
            Image = "EidolonJetpackMarine.png",
            Name = "Tusk Hellion Eximus",
            Section = "Grineer" 
        },
        ["Tusk Lancer"] = {
            Image = "EidolonRifleLancer.png",
            Name = "Tusk Lancer",
            Section = "Grineer" 
        },
        ["Tusk Lancer Eximus"] = {
            Image = "EidolonRifleLancer.png",
            Name = "Tusk Lancer Eximus",
            Section = "Grineer" 
        },
        ["Tusk Mortar Bombard"] = {
            Image = "EidolonMortarBombard.png",
            Name = "Tusk Mortar Bombard",
            Section = "Grineer" 
        },
        ["Tusk Napalm"] = {
            Image = "EidolonIncendiaryBombard.png",
            Name = "Tusk Napalm",
            Section = "Grineer" 
        },
        ["Tusk Napalm Eximus"] = {
            Image = "EidolonIncendiaryBombard.png",
            Name = "Tusk Napalm Eximus",
            Section = "Grineer" 
        },
        ["Tusk Ogma"] = { 
         	Image = "EidolonBomber.png", 
         	Name = "Tusk Ogma", 
         	Section = "Grineer" 
        },
        ["Tusk Predator"] = { 
            Image = "EidolonPredator.png", 
            Name = "Tusk Predator", 
            Section = "Grineer"
        },
        ["Tusk Predator Eximus"] = { 
            Image = "EidolonPredator.png", 
            Name = "Tusk Predator Eximus", 
            Section = "Grineer"
        },
        ["Tusk Reaver"] = { 
            Image = "EidolonJetpackMelee.png", 
            Name = "Tusk Reaver", 
            Section = "Grineer"
        },
        ["Tusk Roller"] = { 
            Image = "EidolonRollingDrone.png", 
            Name = "Tusk Roller", 
            Section = "Grineer" 
        },
        ["Tusk Roller Eximus"] = { 
            Image = "EidolonRollingDrone.png", 
            Name = "Tusk Roller Eximus", 
            Section = "Grineer" 
        },
        ["Tusk Seeker"] = {
            Image = "EidolonGrineerMarinePistol.png",
            Name = "Tusk Seeker",
            Section = "Grineer" 
        },
        ["Tusk Seeker Drone"] = {
            Image = "EidolonAlarmDrone.png",
            Name = "Tusk Seeker Drone",
            Section = "Grineer" 
        },
        ["Tusk Seeker Eximus"] = {
            Image = "EidolonGrineerMarinePistol.png",
            Name = "Tusk Seeker Eximus",
            Section = "Grineer" 
        },
        ["Tusk Shield Dargyn"] = {
            Image = "GrnSkiff.png",
            Name = "Tusk Shield Dargyn",
            Section = "Grineer" 
        },
        ["Tusk Shield Lancer"] = {
            Image = "EidolonShieldLancer.png",
            Name = "Tusk Shield Lancer",
            Section = "Grineer" 
        },
        ["Tusk Shield Lancer Eximus"] = {
            Image = "EidolonShieldLancer.png",
            Name = "Tusk Shield Lancer Eximus",
            Section = "Grineer" 
        },
        ["Tusk Target"] = { 
         	Image = "EidolonCaptureTarget.png", 
         	Name = "Tusk Target", 
         	Section = "Grineer" 
        },
        ["Tusk Thumper"] = { 
         	Image = "TuskThumper.png", 
         	Name = "Tusk Thumper", 
         	Section = "Grineer" 
        },
        ["Tusk Thumper Bull"] = { 
         	Image = "TuskThumperBull.png", 
         	Name = "Tusk Thumper Bull", 
         	Section = "Grineer" 
        },
        ["Tusk Thumper Doma"] = { 
         	Image = "TuskThumperDoma.png", 
         	Name = "Tusk Thumper Doma", 
         	Section = "Grineer" 
        },
        ["Tusk Trooper"] = {
            Image = "EidolonShotgunLancer.png",
            Name = "Tusk Trooper",
            Section = "Grineer" 
        },
        ["Tusk Trooper Eximus"] = {
            Image = "EidolonShotgunLancer.png",
            Name = "Tusk Trooper Eximus",
            Section = "Grineer" 
        },
        ["Tyl Regor"] = { 
         	Image = "TylRegor.png", 
         	Name = "Tyl Regor", 
         	Section = "Grineer" 
        },
        ["Tyro Battalyst"] = {
            Image = "TyroBattalyst.png",
            Name = "Tyro Battalyst",
            Section = "Sentient" 
        },
        ["Umber Undazoa"] = { 
         	Image = "UmberUndazoa.png", 
         	Link = "Conservation",
         	Name = "Umber Undazoa", 
         	Section = "Unaffiliated" 
        },
        ["Undying Flyer"] = { 
         	Image = "UndyingFlyer.png", 
         	Name = "Undying Flyer", 
         	Section = "Infestation" 
        },
        ["Valkyr Specter"] = { 
         	Image = "ValkyrHelmet.png", 
         	Name = "Valkyr Specter", 
         	Section = "Orokin" 
        },
        ["Vallis Kubrodon"] = {
            Image = "KubrodonUncommon.png",
            Link = "Conservation",
            Name = "Vallis Kubrodon",
            Section = "Unaffiliated" 
        },
        ["Vallis Surveillance Drone"] = { 
            Image = "VallisSurveillanceDrone.png", 
            Name = "Vallis Surveillance Drone", 
            Section = "Corpus" },
        ["Vaporous Undazoa"] = {
            Image = "VaporousUndazoa.png",
            Link = "Conservation",
            Name = "Vaporous Undazoa",
            Section = "Unaffiliated" 
        },
        ["Vapos Anti MOA"] = {
            Image = "VaposAntiMoa.png",
            Name = "Vapos Anti MOA",
            Section = "Corpus" 
        },
        ["Vapos Anti MOA Eximus"] = {
            Image = "VaposAntiMoa.png",
            Name = "Vapos Anti MOA Eximus",
            Section = "Corpus" 
        },
        ["Vapos Aquila"] = {
            Image = "VaposAquila.png",
            Name = "Vapos Aquila",
            Section = "Corpus" 
        },
        ["Vapos Condor Dropship"] = {
            Image = "VaposCondorDropship.png",
            Name = "Vapos Condor Dropship",
            Section = "Corpus" 
        },
        ["Vapos Condor Elite Dropship"] = {
            Image = "DropshipHunterElite.png",
            Name = "Vapos Condor Elite Dropship",
            Section = "Corpus" 
        },
        ["Vapos Crewman"] = { 
         	Image = "VaposCrewman.png", 
         	Name = "Vapos Crewman", 
         	Section = "Corpus" 
        },
        ["Vapos Crewman Eximus"] = { 
         	Image = "VaposCrewman.png", 
         	Name = "Vapos Crewman Eximus", 
         	Section = "Corpus" 
        },
        ["Vapos Detron Crewman"] = {
            Image = "VaposDetronCrewman.png",
            Name = "Vapos Detron Crewman",
            Section = "Corpus" 
        },
        ["Vapos Detron Crewman Eximus"] = {
            Image = "VaposDetronCrewman.png",
            Name = "Vapos Detron Crewman Eximus",
            Section = "Corpus" 
        },
        ["Vapos Detron Ranger"] = {
            Image = "VaposDetronRanger.png",
            Name = "Vapos Detron Ranger",
            Section = "Corpus" 
        },
        ["Vapos Detron Ranger Eximus"] = {
            Image = "VaposDetronRanger.png",
            Name = "Vapos Detron Ranger Eximus",
            Section = "Corpus" 
        },
        ["Vapos Elite Crewman"] = {
            Image = "VaposEliteCrewman.png",
            Name = "Vapos Elite Crewman",
            Section = "Corpus" 
        },
        ["Vapos Elite Crewman Eximus"] = {
            Image = "VaposEliteCrewman.png",
            Name = "Vapos Elite Crewman Eximus",
            Section = "Corpus" 
        },
        ["Vapos Elite Ranger"] = {
            Image = "VaposEliteRanger.png",
            Name = "Vapos Elite Ranger",
            Section = "Corpus" 
        },
        ["Vapos Elite Ranger Eximus"] = {
            Image = "VaposEliteRanger.png",
            Name = "Vapos Elite Ranger Eximus",
            Section = "Corpus" 
        },
        ["Vapos Fusion MOA"] = { 
            Image = "VaposFusionMoa.png", 
            Name = "Vapos Fusion MOA", 
            Section = "Corpus"
        },
        ["Vapos Fusion MOA Eximus"] = {
            Image = "VaposFusionMoa.png",
            Name = "Vapos Fusion MOA Eximus",
            Section = "Corpus" 
        },
        ["Vapos MOA"] = {
            Image = "VaposMoa.png",
            Name = "Vapos MOA",
            Section = "Corpus" 
        },
        ["Vapos MOA Eximus"] = {
            Image = "VaposMoa.png",
            Name = "Vapos MOA Eximus",
            Section = "Corpus" 
        },
        ["Vapos Nullifier"] = {
            Image = "GasNullifySpaceman.png",
            Name = "Vapos Nullifier",
            Section = "Corpus" 
        },
        ["Vapos Nullifier Eximus"] = {
            Image = "GasNullifySpaceman.png",
            Name = "Vapos Nullifier Eximus",
            Section = "Corpus" 
        },
        ["Vapos Nullifier Ranger"] = {
            Image = "VaposNullifierRanger.png",
            Name = "Vapos Nullifier Ranger",
            Section = "Corpus" 
        },
        ["Vapos Nullifier Ranger Eximus"] = {
            Image = "VaposNullifierRanger.png",
            Name = "Vapos Nullifier Ranger Eximus",
            Section = "Corpus" 
        },
        ["Vapos Oxium Osprey"] = {
            Image = "VaposOxiumOsprey.png",
            Name = "Vapos Oxium Osprey",
            Section = "Corpus" 
        },
        ["Vapos Prod Crewman"] = {
            Image = "VaposProdCrewman.png",
            Name = "Vapos Prod Crewman",
            Section = "Corpus" 
        },
        ["Vapos Prod Crewman Eximus"] = {
            Image = "VaposProdCrewman.png",
            Name = "Vapos Prod Crewman Eximus",
            Section = "Corpus" 
        },
        ["Vapos Railgun MOA"] = { 
         	Image = "VaposRailgunMOA.png", 
         	Name = "Vapos Railgun MOA", 
         	Section = "Corpus" 
        },
        ["Vapos Railgun MOA Eximus"] = {
            Image = "VaposRailgunMOA.png",
            Name = "Vapos Railgun MOA Eximus",
            Section = "Corpus" 
        },
        ["Vapos Sapping Osprey"] = {
            Image = "VaposSappingOsprey.png",
            Name = "Vapos Sapping Osprey",
            Section = "Corpus" 
        },
        ["Vapos Sapping Osprey Eximus"] = {
            Image = "VaposSappingOsprey.png",
            Name = "Vapos Sapping Osprey Eximus",
            Section = "Corpus" 
        },
        ["Vapos Shield Osprey"] = {
            Image = "VaposShieldOsprey.png",
            Name = "Vapos Shield Osprey",
            Section = "Corpus" 
        },
        ["Vapos Shield Osprey Eximus"] = {
            Image = "VaposShieldOsprey.png",
            Name = "Vapos Shield Osprey Eximus",
            Section = "Corpus" 
        },
        ["Vapos Shockwave MOA"] = {
            Image = "VaposShockwaveMoa.png",
            Name = "Vapos Shockwave MOA",
            Section = "Corpus" 
        },
        ["Vapos Shockwave MOA Eximus"] = {
            Image = "VaposShockwaveMoa.png",
            Name = "Vapos Shockwave MOA Eximus",
            Section = "Corpus" 
        },
        ["Vapos Sniper Crewman"] = {
            Image = "VaposSniperCrewman.png",
            Name = "Vapos Sniper Crewman",
            Section = "Corpus" 
        },
        ["Vapos Sniper Crewman Eximus"] = {
            Image = "VaposSniperCrewman.png",
            Name = "Vapos Sniper Crewman Eximus",
            Section = "Corpus" 
        },
        ["Vapos Sniper Ranger"] = {
            Image = "VaposSniperRanger.png",
            Name = "Vapos Sniper Ranger",
            Section = "Corpus" 
        },
        ["Vapos Sniper Ranger Eximus"] = {
            Image = "VaposSniperRanger.png",
            Name = "Vapos Sniper Ranger Eximus",
            Section = "Corpus" 
        },
        ["Vapos Tech"] = { 
         	Image = "VaposTech.png", 
         	Name = "Vapos Tech", 
         	Section = "Corpus" 
        },
        ["Vapos Tech Eximus"] = { 
         	Image = "VaposTech.png", 
         	Name = "Vapos Tech Eximus", 
         	Section = "Corpus" 
        },
        ["Vapos Tech Ranger"] = { 
         	Image = "VaposTechRanger.png", 
         	Name = "Vapos Tech Ranger", 
         	Section = "Corpus" 
        },
        ["Vapos Tech Ranger Eximus"] = {
            Image = "VaposTechRanger.png",
            Name = "Vapos Tech Ranger Eximus",
            Section = "Corpus" 
        },
        ["Vay Hek Terra Frame"] = {
            Image = "VayHek.png",
            Name = "Vay Hek Terra Frame",
            Section = "Grineer" 
        },
        ["Ved Xol"] = {
            Image = "CCTeamAHeavyAgent.png",
            Name = "Ved Xol",
            Section = "Corpus" 
        },
        ["Vem Tabook"] = {
            Image = "DETabook.png",
            Name = "Vem Tabook",
            Section = "Grineer" 
        },
        ["Ven'kra Tel"] = {
            Image = "Venkra.png",
            Name = "Ven'kra Tel",
            Section = "Grineer" 
        },
        ["Venin Mutalist"] = {
            Image = "CodexVeninMutalist.png",
            Name = "Venin Mutalist",
            Section = "Infestation" 
        },
        ["Violence"] = { 
            Image = "DuellistAcolyte.png", 
            Name = "Violence", 
            Section = "Stalker"
        },
        ["Viridian Nexifera"] = {
            Image = "ViridianNexifera.png",
            Link = "Conservation",
            Name = "Viridian Nexifera",
            Section = "Unaffiliated" 
        },
        ["Viscid Avichaea"] = {
            Image = "ViscidAvichaea.png",
            Link = "Conservation",
            Name = "Viscid Avichaea",
            Section = "Unaffiliated" 
        },
        ["Vitriol Necramite"] = {
            Image = "VitriolNecramite.png",
            Name = "Vitriol Necramite",
            Section = "Unaffiliated"
        },
        ["Vivisect Director"] = { 
         	Image = "VivisectDirector.png", 
         	Name = "Vivisect Director", 
         	Section = "Corpus" 
        },
        ["Vizier Predasite"] = {
            Image = "InfestedPredatorC.png",
            Link = "Conservation",
            Name = "Vizier Predasite",
            Section = "Unaffiliated" 
        },
        ["Void Angel"] = {
            Image = "VoidAngel.png",
            Name = "Void Angel",
            Section = "Unaffiliated" 
        },
        ["Volatile Runner"] = {
            Image = "SuicideRunnerAvatar.png",
            Name = "Volatile Runner",
            Section = "Infestation" 
        },
        ["Volt Specter"] = { 
         	Image = "VoltHelmet.png", 
         	Name = "Volt Specter", 
         	Section = "Anarchs" 
        },
        ["Vorac Basilisk"] = { 
         	Image = "VoracBasilisk.png", 
         	Name = "Vorac Basilisk", 
         	Section = "Corpus" 
        },
        ["Vorac Crewman"] = { 
         	Image = "VoracCrewman.png", 
         	Name = "Vorac Crewman", 
         	Section = "Corpus" 
        },
        ["Vorac Crewman Eximus"] = {
            Image = "VoracCrewman.png",
            Name = "Vorac Crewman Eximus",
            Section = "Corpus"
        },
        ["Vorac Crewship"] = { 
         	Image = "VoracCrewship.png", 
         	Name = "Vorac Crewship", 
         	Section = "Corpus" 
        },
        ["Vorac Detron Crewman"] = {
            Image = "VoracDetronCrewman.png",
            Name = "Vorac Detron Crewman",
            Section = "Corpus" 
        },
        ["Vorac Detron Crewman Eximus"] = {
            Image = "VoracDetronCrewman.png",
            Name = "Vorac Detron Crewman Eximus",
            Section = "Corpus"
        },
        ["Vorac Disc MOA"] = { 
          	Image = "VoracDiscMOA.png", 
          	Name = "Vorac Disc MOA", 
          	Section = "Corpus" 
        },
        ["Vorac Disc MOA Eximus"] = {
            Image = "VoracDiscMOA.png",
            Name = "Vorac Disc MOA Eximus",
            Section = "Corpus"
        },
        ["Vorac Elite Crewman"] = {
            Image = "VoracEliteCrewman.png",
            Name = "Vorac Elite Crewman",
            Section = "Corpus" 
        },
        ["Vorac Elite Crewman Eximus"] = {
            Image = "VoracEliteCrewman.png",
            Name = "Vorac Elite Crewman Eximus",
            Section = "Corpus"
        },
        ["Vorac Engineer"] = { 
         	Image = "VoracEngineer.png", 
         	Name = "Vorac Engineer", 
         	Section = "Corpus" 
        },
        ["Vorac Engineer Eximus"] = {
            Image = "VoracEngineer.png",
            Name = "Vorac Engineer Eximus",
            Section = "Corpus"
        },
        ["Vorac Gox"] = { 
         	Image = "VoracGox.png", 
         	Name = "Vorac Gox", 
         	Section = "Corpus" 
        },
        ["Vorac Harpi"] = {
            Image = "VoracHarpi.png", 
            Name = "Vorac Harpi", 
            Section = "Corpus" },
        ["Vorac Harpi (2)"] = {
            Caption = "The New War",
            Image = "VoracHarpi.png",
            Name = "Vorac Harpi", 
            Section = "Other" 
        },
        ["Vorac MOA"] = { 
         	Image = "VoracMOA.png", 
         	Name = "Vorac MOA", 
         	Section = "Corpus" 
        },
        ["Vorac MOA Eximus"] = {
            Image = "VoracMOA.png",
            Name = "Vorac MOA Eximus",
            Section = "Corpus"
        },
        ["Vorac Nullifier Crewman"] = {
            Image = "VoracNullifierCrewman.png",
            Name = "Vorac Nullifier Crewman",
            Section = "Corpus" 
        },
        ["Vorac Nullifier Crewman Eximus"] = {
            Image = "VoracNullifierCrewman.png",
            Name = "Vorac Nullifier Crewman Eximus",
            Section = "Corpus"
        },
        ["Vorac Numon"] = { 
         	Image = "VoracNumon.png", 
         	Name = "Vorac Numon", 
         	Section = "Corpus" 
        },
        ["Vorac Numon Eximus"] = {
            Image = "VoracNumon.png",
            Name = "Vorac Numon Eximus",
            Section = "Corpus"
        },
        ["Vorac Pilot"] = { 
         	Image = "VoracPilot.png", 
         	Name = "Vorac Pilot", 
         	Section = "Corpus" 
        },
        ["Vorac Pilot Eximus"] = {
            Image = "VoracPilot.png",
            Name = "Vorac Pilot Eximus",
            Section = "Corpus"
        },
        ["Vorac Railgun MOA"] = { 
         	Image = "VoracRailgunMOA.png", 
         	Name = "Vorac Railgun MOA", 
         	Section = "Corpus" 
        },
        ["Vorac Ranger Crewman"] = {
            Image = "VoracRangerCrewman.png",
            Name = "Vorac Ranger Crewman",
            Section = "Corpus" 
        },
        ["Vorac Ranger Crewman Eximus"] = {
            Image = "VoracRangerCrewman.png",
            Name = "Vorac Ranger Crewman Eximus",
            Section = "Corpus"
        },
        ["Vorac Shield Osprey"] = {
            Image = "VoracShieldOsprey.png",
            Name = "Vorac Shield Osprey",
            Section = "Corpus" 
        },
        ["Vorac Shield Osprey Eximus"] = {
            Image = "VoracShieldOsprey.png",
            Name = "Vorac Shield Osprey Eximus",
            Section = "Corpus"
        },
        ["Vorac Shockwave MOA"] = {
            Image = "VoracShockwaveMOA.png",
            Name = "Vorac Shockwave MOA",
            Section = "Corpus" 
        },
        ["Vorac Shockwave MOA Eximus"] = {
            Image = "VoracShockwaveMOA.png",
            Name = "Vorac Shockwave MOA Eximus",
            Section = "Corpus"
        },
        ["Vorac Stropha Crewman"] = {
            Image = "VoracStrophaCrewman.png",
            Name = "Vorac Stropha Crewman",
            Section = "Corpus" 
        },
        ["Vorac Stropha Crewman Eximus"] = {
            Image = "VoracStrophaCrewman.png",
            Name = "Vorac Stropha Crewman Eximus",
            Section = "Corpus"
        },
        ["Vorac Tech"] = { 
         	Image = "VoracTech.png", 
         	Name = "Vorac Tech", 
         	Section = "Corpus" 
        },
        ["Vorac Tech Eximus"] = {
            Image = "VoracTech.png",
            Name = "Vorac Tech Eximus",
            Section = "Corpus"
        },
        ["Vorac Vambac"] = { 
         	Image = "VoracVambac.png", 
         	Name = "Vorac Vambac", 
         	Section = "Corpus" 
        },
        ["Vorac Vambac Eximus"] = {
            Image = "VoracVambac.png",
            Name = "Vorac Vambac Eximus",
            Section = "Corpus"
        },
        ["Vorac Weaver"] = {
            Image = "VoracWeaver.png",
            Name = "Vorac Weaver",
            Section = "Corpus" 
        },
        ["Vorac Zerca"] = { 
         	Image = "VoracZerca.png", 
         	Name = "Vorac Zerca", 
         	Section = "Corpus" 
        },
        ["Vorac Zerca Eximus"] = {
            Image = "VoracZerca.png",
            Name = "Vorac Zerca Eximus",
            Section = "Corpus"
        },
        ["Vruush Turret"] = {
            Image = "EidolonAutoRocketTurret.png",
            Name = "Vruush Turret",
            Section = "Grineer" 
        },
        ["White Velocipod"] = {
            Image = "WhiteVelocipod.png",
            Link = "Conservation",
            Name = "White Velocipod",
            Section = "Unaffiliated" 
        },
        ["White-Breasted Virmink"] = {
            Image = "VirminkCommon.png",
            Link = "Conservation",
            Name = "White-Breasted Virmink",
            Section = "Unaffiliated" 
        },
        ["Wolf of Saturn Six"] = {
            Image = "WolfStalker.png",
            Name = "Wolf of Saturn Six",
            Section = "Unaffiliated" 
        },
        ["Woodland Mergoo"] = {
            Image = "MergooUncommon.png",
            Link = "Conservation",
            Name = "Woodland Mergoo",
            Section = "Unaffiliated" 
        },
        ["Zanuka"] = { 
         	Image = "ZukanaCodex.png", 
         	Name = "Zanuka", 
         	Section = "Corpus" 
        },
        ["Zanuka Hunter"] = { 
         	Image = "CorpusHarvester.png", 
         	Name = "Zanuka Hunter", 
         	Section = "Corpus" 
        },
        ["Zealoid Bastion"] = {
            Image = "ZealoidPrelate.png",
            Name = "Zealoid Bastion",
            Section = "Infestation" 
        },
        ["Zealoid Prelate"] = {
            Image = "ZealoidPrelate.png",
            Name = "Zealoid Prelate",
            Section = "Infestation" 
        },
        ["Zealot Baptizer"] = {
            Image = "ZealotBaptizer.png",
            Name = "Zealot Baptizer",
            Section = "Infestation" 
        },
        ["Zealot Herald"] = {
            Image = "ZealotHerald.png",
            Name = "Zealot Herald",
            Section = "Infestation" 
        },
        ["Zealot Proselytizer"] = {
            Image = "ZealotProselytizer.png",
            Name = "Zealot Proselytizer",
            Section = "Infestation" 
        },
        ["Zeplen"] = {
            Image = "GrnMissilePlatform.png",
            Name = "Zeplen", 
            Section = "Grineer"
        },
        ["Zeplen (2)"] = {
            Caption = "Duplicate entry",
            Image = "GrnMissilePlatform.png",
            Name = "Zeplen",
            Section = "Grineer"
        },
        ["Zoff"] = {
            Image = "Zoff.png",
            Name = "Zoff",
            Section = "Fornax Drowners"
        },
    },
    Object = {
        ["Abandoned Storage Container"] = {
            Image = "CodexAbandonedStorageContainer.png",
            Link = "Storage Container",
            Name = "Abandoned Storage Container",
            Section = "Miscellaneous" 
        },
        ["Abundant Prime Grineer Munitions Box"] = {
            Image = "AbundantPrimeGrineerMunitionsBox.png",
            Link = "Storage_Container#Reinforced_Storage_Containers",
            Name = "Abundant Prime Grineer Munitions Box",
            Section = "Miscellaneous" 
        },
        ["Alloy Drum"] = {
            Image = "AlloyPlateContainer.png",
            Link = "Alloy Plate",
            Name = "Alloy Drum",
            Section = "Resources" 
        },
        ["Amniophysi"] = { 
         	Image = "Amniophysi.png", 
         	Link = "Fishing",
         	Name = "Amniophysi",
         	Section = "Miscellaneous" 
        },
        ["Anarch Turret"] = {
            Image = "AnarchTurret.png",
            Name = "Anarch Turret",
            Section = "Miscellaneous" 
        },
        ["Ancient Molted Cask"] = {
            Image = "ZarLootCrateUltraRare.png",
            Link = "Storage Container",
            Name = "Ancient Molted Cask",
            Section = "Miscellaneous" 
        },
        ["Aquapulmo"] = { 
            Image = "Aquapulmo.png", 
            Name = "Aquapulmo",
            Link = "Fishing",
            Section = "Miscellaneous" 
        },
        ["Arc Trap"] = { 
          	Image = "CodexArcTrap.png", 
          	Name = "Arc Trap", 
          	Section = "Miscellaneous" 
        },
        ["Arcane Machine"] = {
            Image = "ArcaneMachine.png",
            Name = "Arcane Machine",
            Section = "Miscellaneous" 
        },
        ["Argon Pegmatite"] = {
            Image = "CodexArgonCrystalContainer.png",
            Link = "Argon Crystal",
            Name = "Argon Pegmatite",
            Section = "Resources" 
        },
        ["Arid Blunt"] = { 
         	Image = "AridBlunt.png", 
         	Name = "Arid Blunt", 
         	Section = "Miscellaneous" 
        },
        ["Auroron Entrati Casket"] = {
            Image = "AuroronEntratiCasket.png",
            Link = "Storage Container",
            Name = "Auroron Entrati Casket",
            Section = "Miscellaneous" 
        },
        ["Ayatan Amber Star"] = {
            Image = "AyatanAmberStar.png",
            Link = "Ayatan Star",
            Name = "Ayatan Amber Star",
            Section = "Ayatan Treasure" 
        },
        ["Ayatan Anasa Sculpture"] = {
            Image = "AyatanAnasaSculpture.png",
            Link = "Ayatan Sculpture",
            Name = "Ayatan Anasa Sculpture",
            Section = "Ayatan Treasure" 
        },
        ["Ayatan Ayr Sculpture"] = {
            Image = "AyatanAyrSculpture.png",
            Link = "Ayatan Sculpture",
            Name = "Ayatan Ayr Sculpture",
            Section = "Ayatan Treasure" 
        },
        ["Ayatan Cyan Star"] = {
            Image = "AyatanCyanStar.png",
            Link = "Ayatan Star",
            Name = "Ayatan Cyan Star",
            Section = "Ayatan Treasure" 
        },
        ["Ayatan Orta Sculpture"] = {
            Image = "AyatanOrtaSculpture.png",
            Link = "Ayatan Sculpture",
            Name = "Ayatan Orta Sculpture",
            Section = "Ayatan Treasure" 
        },
        ["Ayatan Piv Sculpture"] = {
            Image = "AyatanPivSculpture.png",
            Link = "Ayatan Sculpture",
            Name = "Ayatan Piv Sculpture",
            Section = "Ayatan Treasure" 
        },
        ["Ayatan Sah Sculpture"] = {
            Image = "AyatanSahSculpture.png",
            Link = "Ayatan Sculpture",
            Name = "Ayatan Sah Sculpture",
            Section = "Ayatan Treasure" 
        },
        ["Ayatan Vaya Sculpture"] = {
            Image = "AyatanVayaSculpture.png",
            Link = "Ayatan Sculpture",
            Name = "Ayatan Vaya Sculpture",
            Section = "Ayatan Treasure" 
        },
        ["Bait Station"] = {
            Image = "BaitStation.png",
            Link = "Isolation Vault#Stage 1",
            Name = "Bait Station",
            Section = "Miscellaneous" 
        },
        ["Barbisteo"] = { 
         	Image = "Barbisteo.png", 
         	Link = "Fishing",
         	Name = "Barbisteo", 
         	Section = "Miscellaneous" 
        },
        ["Belric's Crystal"] = {
            Image = "Belric'sCrystal.png",
            Link = "Belric & Rania",
            Name = "Belric's Crystal",
            Section = "Miscellaneous" 
        },
        ["Biogas Barrel"] = {
            Image = "BiogasBarrel.png",
            Link = "Explosive Barrel",
            Name = "Biogas Barrel",
            Section = "Miscellaneous" 
        },
		["Bloom Kastellan"] = { 
         	Image = "BloomKastellan.png", 
         	Name = "Bloom Kastellan", 
         	Section = "Miscellaneous" 
        },
        ["Blunt"] = { 
         	Image = "CodexBlunt.png", 
         	Name = "Blunt", 
         	Section = "Miscellaneous" 
        },
        ["Brickie"] = { 
         	Image = "CodexCorpusFishBrickie.png",
         	Link = "Fishing",
         	Name = "Brickie", 
         	Section = "Miscellaneous" 
        },
        ["Cable"] = {
            Image = "Cable.png",
            Link = "Corpus Gas City",
            Name = "Cable",
            Section = "Miscellaneous" 
        },
        ["Carrypod"] = {
            Image = "ZarLootCrateCommonB.png",
            Link = "Storage Container",
            Name = "Carrypod",
            Section = "Miscellaneous" 
        },
        ["Cascade Bomb"] = {
            Image = "CodexOrokinPowerCore.png",
            Name = "Cascade Bomb",
            Section = "Miscellaneous" 
        },
        ["Cell Array"] = {
            Image = "OrokinCellContainer.png",
            Link = "Orokin Cell",
            Name = "Cell Array",
            Section = "Resources" 
        },
        ["Charamote"] = { 
         	Image = "CodexCorpusFishCharamote.png", 
         	Link = "Fishing",
         	Name = "Charamote", 
         	Section = "Miscellaneous" 
        },
        ["Charc Eel"] = { 
         	Image = "CodexOstronFichCharcEel.png", 
         	Link = "Fishing",
         	Name = "Charc Eel", 
         	Section = "Miscellaneous" 
        },
        ["Chondricord"] = { 
         	Image = "Chondricord.png", 
         	Link = "Fishing",
         	Name = "Chondricord", 
         	Section = "Miscellaneous" 
        },
        ["Circuitry Lockbox"] = {
            Image = "CircuitsContainer.png",
            Link = "Circuits",
            Name = "Circuitry Lockbox",
            Section = "Resources" 
        },
        ["Common Corpus Storage Container"] = {
            Image = "CodexCommonCorpusStorageContainer.png",
            Link = "Storage Container",
            Name = "Common Corpus Storage Container",
            Section = "Miscellaneous" 
        },
        ["Common Grineer Storage Container"] = {
            Image = "CodexCommonGrineerStorageContainer.png",
            Link = "Storage Container",
            Name = "Common Grineer Storage Container",
            Section = "Miscellaneous" 
        },
        ["Compacted Salvage"] = {
            Image = "SalvageContainer.png",
            Link = "Salvage",
            Name = "Compacted Salvage",
            Section = "Resources" 
        },
        ["Comprehensive Prime Grineer Munitions Box"] = {
            Image = "ComprehensivePrimeGrineerMunitionsBox.png",
            Link = "Storage_Container#Uncommon_Storage_Containers",
            Name = "Comprehensive Prime Grineer Munitions Box",
            Section = "Miscellaneous" 
        },
        ["Control Console A"] = {
            Image = "GrnPanelADeco.png",
            Link = "Hacking",
            Name = "Control Console (Grineer)",
            Section = "Miscellaneous" 
        },
        ["Control Console B"] = {
            Image = "CodexControlConsoleCorpus.png",
            Link = "Hacking",
            Name = "Control Console (Corpus)",
            Section = "Miscellaneous" 
        },
        ["Core Pipe C"] = {
            Caption = "Corpus",
            Image = "CodexCorePipeCorpus.png",
            Link = "Reactor Sabotage",
            Name = "Core Pipe",
            Section = "Miscellaneous" 
        },
        ["Core Pipe G"] = {
            Caption = "Grineer",
            Image = "CodexCorePipeGrineer.png",
            Link = "Reactor Sabotage",
            Name = "Core Pipe",
            Section = "Miscellaneous" 
        },
        ["Corpus Stasis Mine"] = {
            Image = "CodexCorpusStasisMine.png",
            Link = "Rush (Archwing)",
            Name = "Corpus Stasis Mine",
            Section = "Miscellaneous" 
        },
        ["Corpus Systems"] = {
            Image = "CodexCorpusSystems.png",
            Link = "Mobile Defense",
            Name = "Corpus Systems",
            Section = "Miscellaneous" 
        },
        ["Cryptosuctus"] = { 
         	Image = "Cryptosuctus.png", 
         	Link = "Fishing",
         	Name = "Cryptosuctus", 
         	Section = "Miscellaneous" 
        },
        ["Cuthol"] = { 
          	Image = "CodexOstronFishCuthol.png",
          	Link = "Fishing",
          	Name = "Cuthol", 
          	Section = "Miscellaneous" 
        },
        ["Death Orb"] = {
            Image = "CodexDeathOrb.png",
            Link = "Orokin Tower#Death Orbs",
            Name = "Death Orb",
            Section = "Miscellaneous" 
        },
        ["Distressed Pipe"] = {
            Image = "DistressedPipe.png",
            Link = "Corpus Gas City#Distressed Pipes",
            Name = "Distressed Pipe",
            Section = "Miscellaneous" 
        },
        ["Domestik Drone"] = {
            Image = "DomestikDrone.png",
            Link = "Domestik Drone",
            Name = "Domestik Drone",
            Section = "Miscellaneous" 
        },
        ["Drekar Blunt"] = { 
         	Image = "SeaLabBlunt.png", 
         	Name = "Drekar Blunt", 
         	Section = "Miscellaneous" 
        },
        ["Duroid"] = { 
         	Image = "Duroid.png", 
         	Link = "Fishing",
         	Name = "Duroid", 
         	Section = "Miscellaneous" 
        },
        ["Dusklight Sarracenia"] = {
            Image = "DusklightSarracenia.png",
            Name = "Dusklight Sarracenia",
            Section = "Miscellaneous" 
        },
        ["Echowinder"] = { 
         	Image = "CodexCorpusFishEchowinder.png", 
         	Link = "Fishing",
         	Name = "Echowinder", 
         	Section = "Miscellaneous" 
        },
        ["Equisitus Hoard"] = {
            Image = "EquisitusHoard.png",
            Link = "Storage_Container#Uncommon_Storage_Containers",
            Name = "Equisitus Hoard",
            Section = "Miscellaneous" 
        },
        ["Excavator"] = { 
         	Image = "CodexExcavator.png", 
         	Name = "Excavator", 
         	Section = "Miscellaneous" 
        },
        ["Explosive Barrel"] = {
            Image = "CodexExplosiveBarrel.png",
            Name = "Explosive Barrel",
            Section = "Miscellaneous" 
        },
        ["Eye-Eye"] = { 
         	Image = "CodexCorpusFishEyeEye.png", 
         	Link = "Fishing",
         	Name = "Eye-Eye", 
         	Section = "Miscellaneous" 
        },
        ["Fan"] = { 
         	Image = "CodexFan.png", 
         	Name = "Fan", 
         	Section = "Miscellaneous" 
        },
        ["Ferrite Deposit"] = {
            Image = "FerriteContainer.png",
            Link = "Ferrite",
            Name = "Ferrite Deposit",
            Section = "Resources" 
        },
        ["Forgotten Grineer Storage Container"] = {
            Image = "CodexMossyShiny.png",
            Link = "Storage Container#Forgotten Grineer Storage Containers",
            Name = "Forgotten Grineer Storage Container",
            Section = "Miscellaneous" 
        },
        ["Frostleaf"] = { 
         	Image = "Frostleaf.png", 
         	Name = "Frostleaf", 
         	Section = "Miscellaneous" 
        },
        ["Fusor Drone"] = {
            Image = "FusorDrone.png",
            Link = "Corpus Gas City",
            Name = "Fusor Drone",
            Section = "Miscellaneous" 
        },
        ["Gallium Deposit"] = {
            Image = "GalliumContainer.png",
            Link = "Gallium",
            Name = "Gallium Deposit",
            Section = "Resources" 
        },
        ["Glappid"] = { 
         	Image = "CodexOstronFishGlappid.png", 
         	Link = "Fishing",
         	Name = "Glappid", 
         	Section = "Miscellaneous" 
        },
        ["Glutinox"] = { 
         	Image = "Glutinox.png", 
         	Link = "Fishing",
         	Name = "Glutinox", 
         	Section = "Miscellaneous" 
        },
        ["Goopolla"] = { 
         	Image = "CodexOstronFishGoopola.png", 
         	Link = "Fishing",
         	Name = "Goopolla", 
         	Section = "Miscellaneous" 
        },
        ["Gorgaricus Sac"] = {
            Image = "GorgaricusSac.png",
            Link = "Gorgaricus Spore",
            Name = "Gorgaricus Sac",
            Section = "Miscellaneous" 
        },
        ["Grate C"] = {
            Caption = "Corpus",
            Image = "CodexGrateCorpus.png",
            Name = "Grate",
            Section = "Miscellaneous" 
        },
        ["Grate G"] = {
            Caption = "Grineer",
            Image = "CodexGrateGrineer.png",
            Name = "Grate",
            Section = "Miscellaneous" 
        },
        ["Gravid Blastema"] = {
            Image = "GravidBlastema.png",
            Link = "Pustulite",
            Name = "Gravid Blastema",
            Section = "Miscellaneous" 
        },
        ["Grineer Exploding Barrel"] = {
            Image = "CodexGrineerExplodingBarrel.png",
            Link = "Explosive Barrel",
            Name = "Grineer Exploding Barrel",
            Section = "Miscellaneous" 
        },
        ["Grineer System"] = {
            Image = "CodexGrineerSystem.png",
            Link = "Mobile Defense",
            Name = "Grineer System",
            Section = "Miscellaneous" 
        },
        ["Grokdrul Drum"] = {
            Image = "CodexGrokdrulContainer.png",
            Link = "Grokdrul",
            Name = "Grokdrul Drum",
            Section = "Resources" 
        },
        ["Haptic Frond"] = {
            Image = "HapticFrond.png",
            Link = "Ganglion",
            Name = "Haptic Frond",
            Section = "Miscellaneous" 
        },
        ["Hatch Cover"] = {
            Image = "ZarimanBreakableHatchDoorA.png",
            Link = "Grate",
            Name = "Hatch Cover",
            Section = "Miscellaneous"
        },
        ["Helium Barrel"] = {
            Image = "HeliumBarrel.png",
            Link = "Corpus Gas City",
            Name = "Helium Barrel",
            Section = "Miscellaneous" 
        },
        ["Imperial Rampart"] = {
            Image = "ImperialRampart.png",
            Link = "Rampart",
            Name = "Imperial Rampart",
            Section = "Miscellaneous" 
        },
        ["Infested Jordas Tumor"] = {
            Caption = "Jordas Verdict",
            Image = "InfestedHiveTumorNode.png",
            Name = "Infested Tumor",
            Section = "Miscellaneous" 
        },
        ["Infested Tumor"] = {
            Image = "InfestedHiveTumorNode.png",
            Name = "Infested Tumor",
            Section = "Miscellaneous" 
        },
        ["Inusitatus Hoard"] = {
            Image = "InusitatusHoard.png",
            Link = "Storage_Container#Reinforced_Storage_Containers",
            Name = "Inustitatus Hoard",
            Section = "Miscellaneous" 
        },
        ["Iradite Formation"] = {
            Image = "IraditeFormation.png",
            Link = "Iradite",
            Name = "Iradite Formation",
            Section = "Resources" 
        },
        ["Isolation Vault Container"] = {
            Image = "IsolationVaultContainer.png",
            Link = "Storage Container",
            Name = "Isolation Vault Container",
            Section = "Miscellaneous" 
        },
        ["Karkina"] = { 
          	Image = "CodexOstronFishKarkina.png", 
          	Link = "Fishing",
          	Name = "Karkina", 
          	ection = "Miscellaneous" 
        },
        ["Khut-Khut"] = { 
          	Image = "CodexOstronFishKhutKhut.png", 
          	Link = "Fishing",
          	Name = "Khut-Khut", 
          	Section = "Miscellaneous" 
        },
        ["Klystor Entrati Coffer"] = {
            Image = "KlystorEntratiCoffer.png",
            Link = "Storage Container#Uncommon Storage Container",
            Name = "Klystor Entrati Coffer",
            Section = "Miscellaneous" 
        },
        ["Kriller"] = { 
         	Image = "CodexCorpusFishKriller.png", 
         	Name = "Kriller", 
         	Section = "Miscellaneous" 
        },
        ["Kubrow Den"] = { 
         	Image = "CodexKubrowDen.png", 
         	Name = "Kubrow Den", 
         	Section = "Miscellaneous" 
        },
        ["Kuria"] = { 
         	Image = "CodexKuria.png", 
         	Name = "Kuria", 
         	Section = "Miscellaneous" 
        },
        ["Kymaeros"] = { 
         	Image = "Kymaeros.png", 
         	Link = "Fishing",
         	Name = "Kymaeros", 
         	Section = "Miscellaneous" 
        },
        ["Lanx"] = {
            Image = "Shark.png",
            Name = "Lanx",
            Section = "Miscellaneous" 
        },
        ["Large Corpus Exploding Barrel"] = {
            Image = "CodexLargeCorpusExplodingBarrel.png",
            Link = "Explosive Barrel",
            Name = "Large Corpus Exploding Barrel",
            Section = "Miscellaneous" 
        },
        ["Large Grineer Exploding Barrel"] = {
            Image = "CodexLargeGrineerExplodingBarrel.png",
            Link = "Explosive Barrel",
            Name = "Large Grineer Exploding Barrel",
            Section = "Miscellaneous" 
        },
        ["Ln2 Barrel"] = {
            Image = "CodexLN2Barrel.png",
            Link = "Explosive Barrel",
            Name = "LN2 Barrel",
            Section = "Miscellaneous" 
        },
        ["Longwinder"] = { 
         	Image = "CodexCorpusFishLongwinder.png", 
         	Link = "Fishing",
         	Name = "Longwinder", 
         	Section = "Miscellaneous" 
        },
        ["Lunar Pitcher"] = { 
         	Image = "LunarPitcher.png", 
         	Name = "Lunar Pitcher", 
         	Section = "Miscellaneous" 
        },
        ["Maprico Tree"] = {
            Image = "MapricoTree.png",
            Link = "Maprico",
            Name = "Maprico Tree",
            Section = "Resources" 
        },
        ["Mawfish"] = { 
         	Image = "CodexOstronFishMawFish.png", 
         	Link = "Fishing",
         	Name = "Mawfish", 
         	Section = "Miscellaneous" 
        },
        ["Mining Machine"] = {
            Image = "CodexMiningMachine.png",
            Name = "Mining Machine",
            Section = "Miscellaneous" 
        },
        ["Mirewinde"] = { 
         	Image = "CodexCorpusFishMirewinder.png", 
         	Link = "Fishing",
         	Name = "Mirewinder", 
         	Section = "Miscellaneous" 
        },
--        ["Miseria Vessel"] = {
--            Image = "MiseriaVessel.png",
--            Link = "Lockers",
--            Name = "Miseria Vessel",
--            Section = "Miscellaneous" 
--        },
        ["Molted Cask"] = {
            Image = "ZarLootCrateRare.png",
            Link = "Storage Container",
            Name = "Molted Cask",
            Section = "Miscellaneous" 
        },
        ["Moonlight Dragonlily"] = {
            Image = "MoonlightDragonlily.png",
            Name = "Moonlight Dragonlily",
            Section = "Miscellaneous" 
        },
        ["Moonlight Jadeleaf"] = {
            Image = "MoonlightJadeleaf.png",
            Name = "Moonlight Jadeleaf",
            Section = "Miscellaneous" 
        },
        ["Moonlight Threshcone"] = {
            Image = "MoonlightThreshcone.png",
            Name = "Moonlight Threshcone",
            Section = "Miscellaneous" 
        },
        ["Morphics Stabilizer"] = {
            Image = "MorphicsContainer.png",
            Link = "Morphics",
            Name = "Morphics Stabilizer",
            Section = "Resources" 
        },
        ["Mortus Lungfish"] = {
            Image = "CodexOstronFishMortusLungerfish.png",
            Link = "Fishing",
            Name = "Mortus Lungfish",
            Section = "Miscellaneous" 
        },
        ["Murkray"] = { 
         	Image = "CodexOstronFishMurkray.png", 
         	Link = "Fishing",
         	Name = "Murkray", 
         	Section = "Miscellaneous" 
        },
        ["Murmur Sarcophage"] = {
            Image = "MurmurSarcophage.png",
            Link = "Stela#Murmur Sarcophage",
            Name = "Murmur Sarcophage",
            Section = "Miscellaneous" 
        },
        ["Muzureh Entrati Coffer"] = {
            Image = "MuzurehEntratiCoffer.png",
            Link = "Storage Container#Rare Storage Container",
            Name = "Muzureh Entrati Coffer",
            Section = "Miscellaneous" 
        },
        ["Mytocardia Sac 1"] = {
            Caption = "Small",
            Image = "MytocardiaSacSmall.png",
            Link = "Mytocardia Spore",
            Name = "Mytocardia Sac",
            Section = "Miscellaneous" 
        },
        ["Mytocardia Sac 2"] = {
            Caption = "Large",
            Image = "MytocardiaSacLarge.png",
            Link = "Mytocardia Spore",
            Name = "Mytocardia Sac",
            Section = "Miscellaneous" 
        },
        ["Myxostomata"] = { 
         	Image = "Myxostomata.png", 
         	Link = "Fishing",
         	Name = "Myxostomata", 
         	Section = "Miscellaneous" 
        },
        ["Neural Array"] = {
            Image = "NeuralSensorContainer.png",
            Link = "Neural Sensors",
            Name = "Neural Array",
            Section = "Resources" 
        },
        ["Neuroptic Mass"] = {
            Image = "NeurodesContainer.png",
            Link = "Neurodes",
            Name = "Neuroptic Mass",
            Section = "Resources" 
        },
        ["Nightfall Apothic Imprint"] = {
            Image = "CodexApothicImprint.png",
            Link = "The Silver Grove",
            Name = "Nightfall Apothic Imprint",
            Section = "Miscellaneous" 
        },
        ["Nistlebrush"] = {
            Image = "NistlepodContainer.png",
            Link = "Nistlepod",
            Name = "Nistlebrush",
            Section = "Resources" 
        },
        ["Norg"] = { 
         	Image = "CodexOstronFishNorg.png", 
         	Link = "Fishing",
         	Name = "Norg", 
         	Section = "Miscellaneous" 
        },
        ["Omnipak"] = {
            Image = "ZarLootCrateCommon.png",
            Link = "Storage Container",
            Name = "Omnipak",
            Section = "Miscellaneous" 
        },
        ["Orokin Power Core"] = {
            Image = "CodexOrokinPowerCore.png",
            Name = "Orokin Power Core",
            Section = "Miscellaneous" 
        },
        ["Orokin Storage Container"] = {
            Image = "CodexOrokinStorageContainer.png",
            Link = "Storage Container",
            Name = "Orokin Storage Container",
            Section = "Miscellaneous" 
        },
        ["Orokin Supply Repository"] = {
            Image = "OrokinSupplyRepository.png",
            Link = "Lockers",
            Name = "Orokin Supply Repository",
            Section = "Miscellaneous" 
        },
        ["Orokin System"] = {
            Image = "CodexOrokinSystem.png",
            Link = "Mobile Defense",
            Name = "Orokin System",
            Section = "Miscellaneous" 
        },
        ["Ostimyr"] = { 
         	Image = "Ostimyr.png", 
         	Link = "Fishing",
         	Name = "Ostimyr", 
         	Section = "Miscellaneous" 
        },
        ["Plastid Carapace"] = {
            Image = "PlastidsContainer.png",
            Link = "Plastids",
            Name = "Plastid Carapace",
            Section = "Resources" 
        },
        ["Polished Storage Container"] = {
            Image = "PolishedStorageContainer.png",
            Link = "Storage Container",
            Name = "Polished Storage Container",
            Section = "Miscellaneous" 
        },
        ["Polished Storage Crate"] = {
            Image = "PolishedStorageCrate.png",
            Link = "Storage Container",
            Name = "Polished Storage Crate",
            Section = "Miscellaneous" 
        },
        ["Polymer Case"] = {
            Image = "PolymerBundleContainer.png",
            Link = "Polymer Bundle",
            Name = "Polymer Case",
            Section = "Resources" 
        },
        ["Prime Grineer Resource Cache"] = {
            Image = "PrimeGrineerResourceCache.png",
            Link = "Lockers",
            Name = "Prime Grineer Resource Cache",
            Section = "Miscellaneous" 
        },
        ["Rampart"] = { 
          	Image = "CodexRampart.png", 
          	Name = "Rampart", 
          	Section = "Miscellaneous" 
        },
        ["Rania's Crystal"] = {
            Image = "Rania'sCrystal.png",
            Link = "Belric & Rania",
            Name = "Rania's Crystal",
            Section = "Miscellaneous" 
        },
        ["Rare Corpus Storage Container"] = {
            Image = "CodexRareCorpusStorageContainer.png",
            Link = "Storage Container#Rare Storage Containers",
            Name = "Rare Corpus Storage Container",
            Section = "Miscellaneous" 
        },
        ["Rare Grineer Storage Container"] = {
            Image = "CodexRareGrineerStorageContainer.png",
            Link = "Storage Container#Rare Storage Containers",
            Name = "Rare Grineer Storage Container",
            Section = "Miscellaneous" 
        },
        ["Rare Orokin Storage Container"] = {
            Image = "CodexRareOrokinStorageContainer.png",
            Link = "Storage Container#Rare Storage Containers",
            Name = "Rare Orokin Storage Container",
            Section = "Miscellaneous" 
        },
        ["Raro Hoard"] = {
            Image = "RaroHoard.png",
            Link = "Storage_Container#Rare_Storage_Containers",
            Name = "Raro Hoard",
            Section = "Miscellaneous" 
        },
        ["Recaster"] = { 
         	Image = "CodexCorpusFishRecaster.png", 
         	Link = "Fishing",
         	Name = "Recaster", 
         	Section = "Miscellaneous" 
        },
        ["Reinforced Carrypod"] = {
            Image = "ZarLootCrateUncommon.png",
            Link = "Storage Container",
            Name = "Reinforced Carrypod",
            Section = "Miscellaneous" 
        },
        ["Reinforced Corpus Storage Container"] = {
            Image = "CodexReinforcedCorpusStorageContainer.png",
            Link = "Storage Container#Reinforced Storage Containers",
            Name = "Reinforced Corpus Storage Container",
            Section = "Miscellaneous" 
        },
        ["Reinforced Glass"] = {
            Image = "CodexReinforcedGlass.png",
            Name = "Reinforced Glass",
            Section = "Miscellaneous" 
        },
        ["Reinforced Grineer Storage Container"] = {
            Image = "CodexReinforcedGrineerStorageContainer.png",
            Link = "Storage Container#Reinforced Storage Containers",
            Name = "Reinforced Grineer Storage Container",
            Section = "Miscellaneous" 
        },
        ["Reinforced Orokin Storage Container"] = {
            Image = "CodexReinforcedOrokinStorageContainer.png",
            Link = "Storage Container#Reinforced Storage Containers",
            Name = "Reinforced Orokin Storage Container",
            Section = "Miscellaneous" 
        },
        ["Robotics Lockbox"] = {
            Image = "ControlModuleContainer.png",
            Link = "Control Module",
            Name = "Robotics Lockbox",
            Section = "Resources" 
        },
        ["Rozilor Infested Cyst"] = {
            Image = "RozilorInfestedCyst.png",
            Link = "Storage Container",
            Name = "Rozilor Infested Cyst",
            Section = "Miscellaneous" 
        },
        ["Rubedo Formation"] = {
            Image = "RubedoContainer.png",
            Link = "Rubedo",
            Name = "Rubedo Formation",
            Section = "Resources" 
        },
        ["Ruk's Claw"] = {
            Image = "Ruk'sClaw.png",
            Name = "Ruk's Claw",
            Section = "Miscellaneous" 
        },
        ["Sagiant Entrati Casket"] = {
            Image = "SagiantEntratiCasket.png",
            Link = "Storage Container",
            Name = "Sagiant Entrati Casket",
            Section = "Miscellaneous" 
        },
        ["Sapcaddy"] = { 
         	Image = "CodexCorpusFishSapcaddy.png", 
         	Link = "Fishing",
         	Name = "Sapcaddy", 
         	Section = "Miscellaneous" 
        },
        ["Scaldra Supply Cache"] = {
            Image = "SupplyCrate.png",
            Name = "Scaldra Supply Cache",
            Section = "Miscellaneous" 
        },
        ["Scrubber"] = { 
         	Image = "CodexCorpusFishScrubber.png", 
         	Link = "Fishing",
         	Name = "Scrubber", 
         	Section = "Miscellaneous" 
        },
        ["Security Camera"] = {
            Image = "CodexObjSecurityCamera.png",
            Name = "Security Camera",
            Section = "Miscellaneous" 
        },
        ["Sensor Bar"] = { 
         	Image = "CodexSensorBar.png", 
         	Name = "Sensor Bar", 
         	Section = "Miscellaneous" 
        },
        ["Senta Turret"] = { 
         	Image = "CodexObjTurret.png", 
         	Name = "Senta Turret", 
         	Section = "Miscellaneous" 
        },
        ["Service Drone"] = {
            Image = "ServiceDrone.png",
            Link = "Corpus Gas City",
            Name = "Service Drone",
            Section = "Miscellaneous" 
        },
        ["Sharrac"] = { 
         	Image = "CodexOstronFishSharrac.png", 
         	Link = "Fishing",
         	Name = "Sharrac", 
         	Section = "Miscellaneous" 
        },
        ["Shrapnel Mine"] = {
            Image = "ShrapnelMine.png",
            Link = "Grineer Asteroid Fortress#Mines",
            Name = "Shrapnel Mine",
            Section = "Miscellaneous" 
        },
        ["Soag Domestik Drone"] = {
            Image = "SoagDomestikDrone.png",
            Link = "Soag Domestik Drone",
            Name = "Soag Domestik Drone",
            Section = "Miscellaneous" 
        },
        ["Sparse Prime Grineer Munitions Box"] = {
            Image = "SparsePrimeGrineerMunitionsBox.png",
            Link = "Storage_Container#Common_Storage_Containers",
            Name = "Sparse Prime Grineer Munitions Box",
            Section = "Miscellaneous" 
        },
        ["Spitia Infested Cyst"] = {
            Image = "SpitiaInfestedCyst.png",
            Link = "Storage Container",
            Name = "Spitia Infested Cyst",
            Section = "Miscellaneous" 
        },
        ["Spore Culture"] = {
            Image = "NanoSporesContainer.png",
            Link = "Nano Spores",
            Name = "Spore Culture",
            Section = "Resources" 
        },
        ["Standard Prime Grineer Munitions Box"] = {
            Image = "StandardPrimeGrineerMunitionsBox.png",
            Link = "Storage_Container#Rare_Storage_Containers",
            Name = "Standard Prime Grineer Munitions Box",
            Section = "Miscellaneous" 
        },
        ["Sunlight Dragonlily"] = {
            Image = "SunlightDragonlily.png",
            Name = "Sunlight Dragonlily",
            Section = "Miscellaneous" 
        },
        ["Sunlight Jadeleaf"] = {
            Image = "SunlightJadeleaf.png",
            Name = "Sunlight Jadeleaf",
            Section = "Miscellaneous" 
        },
        ["Sunlight Threshcone"] = {
            Image = "SunlightThreshcone.png",
            Name = "Sunlight Threshcone",
            Section = "Miscellaneous" 
        },
        ["Sunrise Apothic Imprint"] = {
            Image = "CodexApothicImprint.png",
            Link = "The Silver Grove",
            Name = "Sunrise Apothic Imprint",
            Section = "Miscellaneous" 
        },
        ["Synathid"] = { 
         	Image = "CodexCorpusFishSynathid.png", 
         	Link = "Fishing",
         	Name = "Synathid", 
         	Section = "Miscellaneous" 
        },
        ["Tepa Plant"] = {
            Image = "TepaPlant.png",
            Link = "Tepa Nodule",
            Name = "Tepa Plant",
            Section = "Miscellaneous" 
        },
        ["Thalmin Entrati Coffer"] = {
            Image = "AuroronEntratiCasket.png",
            Link = "Storage_Container#Reinforced_Storage_Containers",
            Name = "Thalmin Entrati Coffer",
            Section = "Miscellaneous" 
        },
        ["Thermal Sludge Canister"] = {
            Image = "ThermalSludgeCanister.png",
            Link = "Thermal Sludge",
            Name = "Thermal Sludge Canister",
            Section = "Miscellaneous" 
        },
        ["Tink"] = { 
         	Image = "CodexCorpusFishTink.png", 
         	Link = "Fishing",
         	Name = "Tink", 
         	Section = "Miscellaneous" 
        },
        ["Toxin Injector"] = {
            Image = "CodexToxinInjector.png",
            Name = "Toxin Injector",
            Section = "Miscellaneous" 
        },
        ["Tralok"] = { 
         	Image = "CodexOstronFishTralok.png",
         	Link = "Fishing",
         	Name = "Tralok", 
          	Section = "Miscellaneous" },
        ["Transport"] = {
            Image = "CodexTransport.png",
            Link = "Rush (Archwing)",
            Name = "Transport",
            Section = "Miscellaneous" 
        },
        ["Trivalis Hoard"] = {
            Image = "TrivalisHoard.png",
            Link = "Storage_Container#Common_Storage_Containers",
            Name = "Trivalis Hoard",
            Section = "Miscellaneous" 
        },
        ["Tromyzon"] = {
         	Image = "CodexCorpusFishTromyzon.png", 
         	Link = "Fishing",
         	Name = "Tromyzon", 
         	Section = "Miscellaneous" 
        },
        ["Grineer Supply Cache"] = {
            Image = "GrineerSupplyCache.png",
            Link = "Resource Cache",
            Name = "Grineer Supply Cache",
            Section = "Miscellaneous" 
        },
        ["Twilight Apothic Imprint"] = {
            Image = "CodexApothicImprint.png",
            Link = "The Silver Grove",
            Name = "Twilight Apothic Imprint",
            Section = "Miscellaneous" 
        },
        ["Uncommon Corpus Storage Container"] = {
            Image = "CodexCommonCorpusStorageContainer.png",
            Link = "Storage Container#Uncommon Storage Containers",
            Name = "Uncommon Corpus Storage Container",
            Section = "Miscellaneous" 
        },
        ["Uncommon Grineer Storage Container"] = {
            Image = "CodexUncommonGrineerStorageContainer.png",
            Link = "Storage Container#Uncommon Storage Containers",
            Name = "Uncommon Grineer Storage Container",
            Section = "Miscellaneous" 
        },
        ["Urumith Entrati Coffer"] = {
            Image = "UrumithEntratiCoffer.png",
            Link = "Storage Container#Common Storage Container",
            Name = "Urumith Entrati Coffer",
            Section = "Miscellaneous" 
        },
        ["Vector Shield"] = {
            Image = "CodexVectorShield.png",
            Name = "Vector Shield",
            Section = "Miscellaneous" 
        },
        ["Vestan Moss"] = {
            Image = "VestanMoss.png",
            Name = "Vestan Moss",
            Section = "Miscellaneous" 
        },
        ["Vitreospina"] = { 
         	Image = "Vitreospina.png", 
         	Link = "Fishing",
         	Name = "Vitreospina", 
         	Section = "Miscellaneous" 
        },
        ["Volatile Orokin Container"] = {
            Image = "CodexVolatileOrokinContainer.png",
            Link = "Explosive Barrel",
            Name = "Volatile Orokin Container",
            Section = "Miscellaneous" 
        },
        ["Warframe Cryopod"] = {
            Image = "CodexWarframeCryopod.png",
            Link = "Defense",
            Name = "Warframe Cryopod",
            Section = "Miscellaneous" 
        },
        ["Yogwun"] = { 
        	Image = "CodexOstronFishYogwun.png",
        	Link = "Fishing",
        	Name = "Yogwun", 
        	Section = "Miscellaneous" 
        } 
    } 
}

return CodexData
```

