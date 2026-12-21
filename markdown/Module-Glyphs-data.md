---
title: "Module:Glyphs/data"
wiki_url: "https://wiki.warframe.com/w/Module/Glyphs/data"
wiki_timestamp: "2026-12-20T23:40:08Z"
---

Database for [Glyphs](/w/Glyph "Glyph").

## Glyph Entry Schema

[[edit](/w/Module:Glyphs/data/doc?action=edit&section=T-1 "Edit Section using Source Editor:
Glyph Entry Schema")]

```lua
	["Glyph Name"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "GlyphName.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDefault",
		MarketPrice = "30",
		Name = "Glyph Name",
		PromoCode = "SPECIALEFFECT",
		Type = "Warframe - Dark"
	},
```

| Key/Column Name | [Public Export](/w/Public_Export "Public Export") Equivalent | Data Type | Required? | Explanation/Description | Example(s) |
| --- | --- | --- | --- | --- | --- |
| `CodexSecret` | `codexSecret` | Boolean | ✔️ | Whether or not the Glyph has an entry in the [Codex](/w/Codex "Codex") before the player acquires it; defaults to false | `true` `false` |
| `Description` | `description` | String | ✔️ | In-game item description | `"A Glyph for your profile."` |
| `ExcludeFromCodex` | `excludeFromCodex` | Boolean | ❌ | Whether or not the Glyph will always be excluded from Codex | `true` `false` |
| `Image` | `textureLocation` | String | ✔️ | Image file name of the Glyph as uploaded to the Wiki; should be formatted as GlyphName.png | `"LotusSymbolGlyph.png"` |
| `MarketPrice` | N/A | String | ❌ | Price in [Platinum](/w/Platinum "Platinum") of the Glyph as seen the [Market](/w/Market "Market") | `"20"` |
| `InternalName` | `uniqueName` | String | ✔️ | The full unique name of the Glyph formatted as a file path | `"/Lotus/Types/StoreItems/AvatarImages/AvatarImageDefault"` |
| `PromoCode` | N/A | String | ❌ | [Promo Code](/w/Promo_Codes "Promo Codes") of the Glyph as entered on  <https://www.warframe.com/en/promocode> | `"CARRYTHEFIRE"` |
| `Type` | N/A | String | ✔️ | Relevant category of the Glyph, multiple can be applied when appropriate; to be used for sorting [Glyphs](/w/Glyphs "Glyphs") | `"Creator"` `"Prime"` `"TennoGen"` |

▾List of Types▾

* Warframe - Dark / Bright (either Dark or Bright)
* Prime - Dark / Bright (either Dark or Bright)
* Deluxe (Glyphs depicting [Deluxe Skins](/w/Deluxe_Skins "Deluxe Skins"))
* Creator
* Creator Promo
* Legendary
* Seasonal
  + [Lunar Renewal](/w/Lunar_Renewal "Lunar Renewal")
  + [Star Days](/w/Star_Days "Star Days")
  + [Dog Days](/w/Dog_Days "Dog Days")
  + [Nights of Naberus](/w/Nights_of_Naberus "Nights of Naberus")
  + [Tennobaum](/w/Tennobaum "Tennobaum")
* [TennoCon](/w/TennoCon "TennoCon")
* [Conquera](/w/Conquera "Conquera")
* Promo (Glyphs with a PromoCode that don't fall under Creator Glyphs)
* Event (Event exclusive Glyphs)
* Operation (Operation exclusive Glyphs)
* Baro
* TennoGen (Glyphs designed through TennoGen Program)
* Vendor

*Note: This list can be added to as new sources become available.*

---

```lua
-- Search "-- (Letter)" to jump to the start of sections
-- TODO:
--- Run through Types; 563 are "Uncategorized"
--- Add MarketPrice and remaining PromoCode keys
return {
	["-Chroma- Prime Partner Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Chroma-PrimeGlyphW21.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageChromaPrimePartner",
		Name = "-Chroma- Prime Partner Glyph",
		Type = "Creator"
	},
	["13angTV Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "13angTVGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImage13angTV",
		Name = "13angTV Glyph",
		Type = "Creator"
	},
	["1999 Drippy Glyph"] = {
		CodexSecret = true,
		Description = "It looks like you're customizing your profile! Add a bit of 1999 retro flair to your account with K.O.L.'s own Drippy.",
		ExcludeFromCodex = true,
		Image = "1999DrippyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDrippy",
		Name = "1999 Drippy Glyph",
		Type = "Nightwave"
	},
	["2020ZerO Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "2020ZerOGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImage2020ZerO",
		Name = "2020ZerO Glyph",
		Type = "Creator"
	},
	["4MORI4N Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "4MORI4NGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImage4MORI4N",
		Name = "4MORI4N Glyph",
		PromoCode = "4MORI4N",
		Type = "Creator Promo"
	},
	["6ixgatsu Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "6ixGatsuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSixixgatsu",
		Name = "6ixgatsu Glyph",
		PromoCode = "6ixGatsu",
		Type = "Creator Promo"
	},
	["7heClown Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Im7heClownGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageIm7heClown",
		Name = "7heClown Glyph",
		PromoCode = "Im7heClown",
		Type = "Creator Promo"
	},
	-- A
	["A H R Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AHRGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAHR",
		Name = "A H R Glyph",
		Type = "Creator"
	},
	["Absolute Cinema Glyph"] = {
		CodexSecret = true,
		Description = "Stalker is absolutely stunned by your deeds. Created by Community artist ibumuc.",
		Image = "AbsoluteCinemaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAbsoluteCinemaGlyph",
		Name = "Absolute Cinema Glyph",
		Type = "Uncategorized"
	},
	["AccessibleGamer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AccessibleGamerGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAccessibleGamer",
		Name = "AccessibleGamer Glyph",
		Type = "Creator"
	},
	["Acolyte Synpai Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AcolyteSynpaiGlyphW22.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAcolyteSynpai",
		Name = "Acolyte Synpai Glyph",
		Type = "Creator"
	},
	["Adelfos Selene Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AdelfosSeleneGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAdelfosSelene",
		Name = "Adelfos Selene Glyph",
		Type = "Creator"
	},
	["AdikDarkCero Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AdikDarkCeroGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAdikDarkCero",
		Name = "AdikDarkCero Glyph",
		Type = "Creator"
	},
	["Admiral Bahroo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AdmiralBahrooGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAdmiralBahroo",
		Name = "Admiral Bahroo Glyph",
		PromoCode = "AdmiralBahroo",
		Type = "Creator Promo"
	},
	["AeonKnight86 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AeonKnightGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAeonKnight",
		Name = "AeonKnight86 Glyph",
		PromoCode = "AeonKnight86",
		Type = "Creator Promo"
	},
	["AesopYOLIAN Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AesopYOLIANGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAesopYOLIAN",
		Name = "AesopYOLIAN Glyph",
		Type = "Creator"
	},
	["Aggp Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AGGPGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorAGGP",
		Name = "Aggp Glyph",
		PromoCode = "AGayGuyPlays",
		Type = "Creator Promo"
	},
	["Ajingom Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AjingomGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAjingom",
		Name = "Ajingom Glyph",
		Type = "Creator"
	},
	["Akari_ayataka Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Akari_ayatakaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAkariayataka",
		Name = "Akari_ayataka Glyph",
		PromoCode = "Akari",
		Type = "Creator Promo"
	},
	["Alad V Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Alad V",
		Image = "AladVGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCorpusAladV",
		Name = "Alad V Glyph",
		Type = "Uncategorized"
	},
	["Alad V Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AladVMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedAladV",
		Name = "Alad V Mashed Glyph",
		Type = "Uncategorized"
	},
	["AlainLove Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "AlainLoveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAlainLove",
		Name = "AlainLove Glyph",
		PromoCode = "AlainLove",
		Type = "Creator Promo"
	},
	["Albrecht Hat Community Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting the hat of Albrecht Entrati, designed by SirEnarion.",
		Image = "AlbrechtHatCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAlbrechtHatCommunity",
		Name = "Albrecht Hat Community Glyph",
		Type = "Uncategorized"
	},
	["Albrecht's Treasures Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Albrecht'sTreasuresGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/KalymosGrimoireGlyph",
		Name = "Albrecht's Treasures Glyph",
		Type = "Uncategorized"
	},
	["AlexanderDario Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "AlexanderDarioGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAlexanderDario",
		Name = "AlexanderDario Glyph",
		PromoCode = "AlexanderDario",
		Type = "Creator Promo"
	},
	["AlexandraLive Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AlexandraLiveGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAlexandraLive",
		Name = "AlexandraLive Glyph",
		Type = "Creator"
	},
	["All Mad Here Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "AllMadHereGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019CheshireKavat",
		Name = "All Mad Here Glyph",
		Type = "Seasonal"
	},
	["Alyekk Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AlyekkGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAlyekk",
		Name = "Alyekk Glyph",
		Type = "Creator"
	},
	["Amalgam Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Amalgam faction.",
		Image = "AmalgamGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionAmalgam",
		Name = "Amalgam Glyph",
		Type = "Uncategorized"
	},
	["Amazing Buri Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AmazingBuriGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAmazingBuriGlyph",
		Name = "Amazing Buri Glyph",
		Type = "Creator"
	},
	["Amir Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Carl Tabora.",
		Image = "AmirAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAmirAccoladeGlyph",
		Name = "Amir Accolade Glyph",
		Type = "Accolade"
	},
	["Amir Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Amir, the Volt protoframe!",
		Image = "AmirPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelAmir",
		Name = "Amir Pixel Glyph",
		Type = "Uncategorized"
	},
	["Anavi_Ivy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AnaviIvyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAnaviIvy",
		Name = "Anavi_Ivy Glyph",
		PromoCode = "AnaviIvy",
		Type = "Creator Promo"
	},
	["Angry Unicorn Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "AngryUnicornGlyphW27.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAngryUnicorn",
		Name = "Angry Unicorn Glyph",
		PromoCode = "AngryUnicorn",
		Type = "Creator Promo"
	},
	["AngryIceberg Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AngryIcebergGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAngryIceberg",
		Name = "AngryIceberg Glyph",
		Type = "Creator"
	},
	["AnJetCat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AnJetCatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAnJetCat",
		Name = "AnJetCat Glyph",
		PromoCode = "AnJetCat",
		Type = "Creator Promo"
	},
	["Anna Ki Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Anna Ki.",
		Image = "AnnaKiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphStickerD",
		Name = "Anna Ki Glyph",
		Type = "Uncategorized"
	},
	["Annoying Killah Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AnnoyingKillahGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAnnoyingKillah",
		Name = "Annoying Killah Glyph",
		PromoCode = "AnnoyingKillah",
		Type = "Creator Promo"
	},
	["Aoi Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Carl Tabora.",
		Image = "AoiAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAoiAccoladeGlyph",
		Name = "Aoi Accolade Glyph",
		Type = "Accolade"
	},
	["Aoi Origami Glyph"] = {
		CodexSecret = true,
		Description = "Rep your favorite Protoframe with this Aoi Glyph.",
		Image = "AoiOrigamiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveAoi",
		Name = "Aoi Origami Glyph",
		Type = "Uncategorized"
	},
	["Aoi Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Aoi, the Mag protoframe!",
		Image = "AoiPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelAoi",
		Name = "Aoi Pixel Glyph",
		Type = "Uncategorized"
	},
	["Arbiters of Hexis Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Arbiters of Hexis",
		Image = "ArbitersofHexisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSyndicateAH",
		Name = "Arbiters of Hexis Glyph",
		Type = "Uncategorized"
	},
	["Arborealkey Glyph"] = {
		CodexSecret = true,
		Description = "arborealkey - Official TennoCon Cosplayer Glyph",
		Image = "ArborealkeyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageArborealKeyGlyph",
		Name = "Arborealkey Glyph",
		Type = "Uncategorized"
	},
	["Archon Nira Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ArchonNiraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/NewWar2021Glyph",
		Name = "Archon Nira Glyph",
		Type = "Uncategorized"
	},
	["ArgonSix Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ArgonSixGlyphW13.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageArgonSix",
		Name = "ArgonSix Glyph",
		PromoCode = "ArgonSix",
		Type = "Creator Promo"
	},
	["Arthur Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Carl Tabora.",
		Image = "ArthurAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageArthurAccoladeGlyph",
		Name = "Arthur Accolade Glyph",
		Type = "Accolade"
	},
	["Arthur In The Fridge Glyph"] = {
		CodexSecret = true,
		Description = "Arthur is trapped in the fridge! Will you let him out? Created by Community artist ibumuc.",
		Image = "ArthurInTheFridgeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageArthurInTheFridgeGlyph",
		Name = "Arthur In The Fridge Glyph",
		Type = "Uncategorized"
	},
	["Arthur Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Arthur, the Excalibur protoframe!",
		Image = "ArthurPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelArthur",
		Name = "Arthur Pixel Glyph",
		Type = "Uncategorized"
	},
	["Arturos Vessel Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile depicting the Arturos Vessel.",
		Image = "ArturosVesselGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/VesselMaleGlyph",
		Name = "Arturos Vessel Glyph",
		Type = "Operation"
	},
	["Ash Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Vik Hayes.",
		Image = "AshAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAshAccoladeGlyph",
		Name = "Ash Accolade Glyph",
		Type = "Accolade"
	},
	["Ash Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Ash Warframe.",
		Image = "AshGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem6",
		Name = "Ash Glyph",
		Type = "Uncategorized"
	},
	["Ash Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash on a bright background.",
		Image = "AshGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshBright",
		Name = "Ash Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ash Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash on a dark background.",
		Image = "AshGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshDark",
		Name = "Ash Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ash in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AshInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAshAction",
		Name = "Ash in Action Glyph",
		Type = "Uncategorized"
	},
	["Ash Koga Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Koga.",
		Image = "AshKogaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshDeluxe",
		Name = "Ash Koga Glyph",
		Type = "Deluxe"
	},
	["Ash Locust Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Locust on a bright background.",
		Image = "AshLocustGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshLocustBright",
		Name = "Ash Locust Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ash Locust Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Locust on a dark background.",
		Image = "AshLocustGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshLocustDark",
		Name = "Ash Locust Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ash Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Prime on a bright background.",
		Image = "AshPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshPrimeBright",
		Name = "Ash Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Ash Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Prime on a dark background.",
		Image = "AshPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshPrimeDark",
		Name = "Ash Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Ash Scorpion Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Scorpion on a bright background.",
		Image = "AshScorpionGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshScorpionBright",
		Name = "Ash Scorpion Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ash Scorpion Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Scorpion on a dark background.",
		Image = "AshScorpionGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshScorpionDark",
		Name = "Ash Scorpion Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ash Shroud Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ash Shroud.",
		Image = "AshShroudGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAshDeluxeII",
		Name = "Ash Shroud Glyph",
		Type = "Deluxe"
	},
	["Ashi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AshiGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAshi",
		Name = "Ashi Glyph",
		Type = "Creator"
	},
	["Ashisogi Tenno Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AshisogiTennoGlyphW21.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAshisogiTenno",
		Name = "Ashisogi Tenno Glyph",
		PromoCode = "AshisogiTenno",
		Type = "Creator Promo"
	},
	["Ashwat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AshwatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVitruvianGlyphA",
		Name = "Ashwat Glyph",
		Type = "Uncategorized"
	},
	["AsuraTenshi Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "AsuraTenshiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTenshi",
		Name = "AsuraTenshi Glyph",
		PromoCode = "AsuraTenshi",
		Type = "Creator Promo"
	},
	["Atlas Accolade Glyph"] = {
		CodexSecret = false,
		Description = "A glyph representing a feat of strength by community artist Kedemel.",
		Image = "AtlasAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAtlasAccoladeGlyph",
		Name = "Atlas Accolade Glyph",
		Type = "Accolade"
	},
	["Atlas Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Atlas on a bright background.",
		Image = "AtlasGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrawlerBright",
		Name = "Atlas Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Atlas Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Atlas on a dark background.",
		Image = "AtlasGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrawlerDark",
		Name = "Atlas Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Atlas Halftone Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AtlasHalftoneGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphComicF",
		Name = "Atlas Halftone Glyph",
		Type = "Uncategorized"
	},
	["Atlas Karst Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Atlas Karst.",
		Image = "AtlasKarstGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAtlasDeluxe",
		Name = "Atlas Karst Glyph",
		Type = "Deluxe"
	},
	["Atlas Poly Glyph"] = {
		CodexSecret = true,
		Description = "Atlas Poly Glyph",
		ExcludeFromCodex = true,
		Image = "AtlasPolyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLowPolyAtlas",
		Name = "Atlas Poly Glyph",
		Type = "Uncategorized"
	},
	["Atlas Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Atlas Prime on a bright background.",
		Image = "AtlasPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAtlasPrimeBright",
		Name = "Atlas Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Atlas Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Atlas Prime on a dark background.",
		Image = "AtlasPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageAtlasPrimeDark",
		Name = "Atlas Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Atlas Shikoro Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Atlas Shikoro on a bright background.",
		Image = "AtlasShikoroGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrawlerAltTwoBright",
		Name = "Atlas Shikoro Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Atlas Shikoro Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Atlas Shikoro on a dark background.",
		Image = "AtlasShikoroGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrawlerAltTwoDark",
		Name = "Atlas Shikoro Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Atlas Tartarus Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Atlas Tartarus on a bright background.",
		Image = "AtlasTartarusGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrawlerAltBright",
		Name = "Atlas Tartarus Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Atlas Tartarus Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Atlas Tartarus on a dark background.",
		Image = "AtlasTartarusGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrawlerAltDark",
		Name = "Atlas Tartarus Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Aungelecette Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AungelecetteGlyphW19.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAungelecette",
		Name = "Aungelecette Glyph",
		Type = "Creator"
	},
	["AuntieTan Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FromThe70sGlyphNew.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFromThe70s",
		Name = "AuntieTan Glyph",
		PromoCode = "AuntieTan",
		Type = "Creator Promo"
	},
	["Aurorastarr Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AuroraStarrGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAuroraStarr",
		Name = "Aurorastarr Glyph",
		Type = "Creator"
	},
	["Ava-Clem Community Glyph"] = {
		CodexSecret = true,
		Description = "An otherworldly sproutfolk of many words dons the mask of a man of few. Where, if e'er, their frames have crossed, none can guess. A glyph designed by community artist DasterCreations.",
		Image = "Ava-ClemCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAvaClemCommunityGlyph",
		Name = "Ava-Clem Community Glyph",
		Type = "Uncategorized"
	},
	["Avelna Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "AvelnaGlyphW24.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAvelna",
		Name = "Avelna Glyph",
		PromoCode = "Avelna",
		Type = "Creator Promo"
	},
	["Aywi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AywiGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAywi",
		Name = "Aywi Glyph",
		Type = "Creator"
	},
	["Aznitrous Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "AznitrousGlyphW27.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAznitrous",
		Name = "Aznitrous Glyph",
		PromoCode = "Aznitrous",
		Type = "Creator Promo"
	},
	["Azrael112 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Azrael112GlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAzrael",
		Name = "Azrael112 Glyph",
		Type = "Creator"
	},
	["Aztecross Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AztecrossGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAztecross",
		Name = "Aztecross Glyph",
		Type = "Creator"
	},
	-- B
	["Babychan TH Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BabychanTHGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBabychanTH",
		Name = "Babychan TH Glyph",
		Type = "Creator"
	},
	["BackyardisTV Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BackyardisTVGlyphW12.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBackyardisTV",
		Name = "BackyardisTV Glyph",
		Type = "Creator"
	},
	["BadNewsBaron Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BadNewsBaronGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBadNewsBaron",
		Name = "BadNewsBaron Glyph",
		Type = "Creator"
	},
	["Banshee Chorus Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee Chorus on a bright background.",
		Image = "BansheeChorusGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeChorusBright",
		Name = "Banshee Chorus Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Banshee Chorus Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee Chorus on a dark background.",
		Image = "BansheeChorusGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeChorusDark",
		Name = "Banshee Chorus Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Banshee Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee on a bright background.",
		Image = "BansheeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeBright",
		Name = "Banshee Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Banshee Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee on a dark background.",
		Image = "BansheeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeDark",
		Name = "Banshee Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Banshee in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BansheeinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBansheeAction",
		Name = "Banshee in Action Glyph",
		Type = "Uncategorized"
	},
	["Banshee Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Banshee Prime on a bright background.",
		Image = "BansheePrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheePrimeBright",
		Name = "Banshee Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Banshee Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Banshee Prime on a dark background.",
		Image = "BansheePrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheePrimeDark",
		Name = "Banshee Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Banshee Reverb Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee Reverb on a bright background.",
		Image = "BansheeReverbGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeReverbBright",
		Name = "Banshee Reverb Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Banshee Reverb Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee Reverb on a dark background.",
		Image = "BansheeReverbGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeReverbDark",
		Name = "Banshee Reverb Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Banshee Sonatus Glyph"] = {
		CodexSecret = true,
		Description = "Cadaverous beauty calls to souls in the dead of night. A glyph for your profile created by community artist Mischka.",
		Image = "BansheeSonatusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/BansheeDeluxeGlyph",
		Name = "Banshee Sonatus Glyph",
		Type = "Uncategorized"
	},
	["Banshee Soprana Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee Soprana.",
		Image = "BansheeSopranaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeDeluxe",
		Name = "Banshee Soprana Glyph",
		Type = "Deluxe"
	},
	["Banshee Threnodia Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Banshee Threnodia.",
		Image = "BansheeThrenodiaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBansheeDeluxeTwo",
		Name = "Banshee Threnodia Glyph",
		Type = "Deluxe"
	},
	["Baro Ki'Teer Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baro Ki'Teer, himself.",
		Image = "BaroKi'TeerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBaroKiteer",
		Name = "Baro Ki'Teer Glyph",
		Type = "Baro"
	},
	["Baruuk Doan Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk Doan.",
		Image = "BaruukDoanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageBaruukDeluxe",
		Name = "Baruuk Doan Glyph",
		Type = "Deluxe"
	},
	["Baruuk Doan Silhouette Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk Doan.",
		Image = "BaruukDoanSilhouetteGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBaruukDoanStyle",
		Name = "Baruuk Doan Silhouette Glyph",
		Type = "Uncategorized"
	},
	["Baruuk Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk on a bright background.",
		Image = "BaruukGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePacifistBright",
		Name = "Baruuk Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Baruuk Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk on a dark background.",
		Image = "BaruukGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePacifistDark",
		Name = "Baruuk Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Baruuk Meroe Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk Meroe on a bright background.",
		Image = "BaruukMeroeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePacifistAltHelmBright",
		Name = "Baruuk Meroe Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Baruuk Meroe Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk Meroe on a dark background.",
		Image = "BaruukMeroeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePacifistAltHelmDark",
		Name = "Baruuk Meroe Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Baruuk Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk Prime on a bright background.",
		Image = "BaruukPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageBaruukPrimeBright",
		Name = "Baruuk Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Baruuk Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Baruuk Prime on a dark background.",
		Image = "BaruukPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageBaruukPrimeDark",
		Name = "Baruuk Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Bast 50 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Bast50GlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBast",
		Name = "Bast 50 Glyph",
		Type = "Creator"
	},
	["Bear Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BearGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMrBearGaming",
		Name = "Bear Glyph",
		Type = "Creator"
	},
	["Bennyfits Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BennyfitsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBennyfits",
		Name = "Bennyfits Glyph",
		Type = "Creator"
	},
	["Big Bytes Pizza Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BigBytesPizzaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBigBytesPizzaGlyph",
		Name = "Big Bytes Pizza Glyph",
		Type = "Uncategorized"
	},
	["BigJimID Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BigJimIDGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBigJimID",
		Name = "BigJimID Glyph",
		PromoCode = "BigJimID",
		Type = "Creator Promo"
	},
	["BikeMan Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BikemanGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBikeman",
		Name = "BikeMan Glyph",
		Type = "Creator"
	},
	["Bingwu Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile celebrating the Year of the Horse.",
		Image = "BingwuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/LNY2026HorseGlyph",
		Name = "Bingwu Glyph",
		Type = "Uncategorized"
	},
	["Bird 3 Sketch Glyph"] = {
		CodexSecret = false,
		Description = "Present Loid's Bird 3 sketch as a Glyph for all to see.",
		ExcludeFromCodex = true,
		Image = "Bird3SketchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Events/EventGlyphCaviaBirdThree",
		Name = "Bird 3 Sketch Glyph",
		Type = "Event"
	},
	["BlackNato974 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BlackNato974Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBlackNato",
		Name = "BlackNato974 Glyph",
		Type = "Creator"
	},
	["BlackOni Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BlackOniGlyphW13.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBlackOni",
		Name = "BlackOni Glyph",
		PromoCode = "BlackOni",
		Type = "Creator Promo"
	},
	["BlazingCobalt Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "BlazingCobaltGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBlazingCobalt",
		Name = "BlazingCobalt Glyph",
		PromoCode = "BlazingCobalt",
		Type = "Creator Promo"
	},
	["Blink Glyph"] = {
		CodexSecret = true,
		Description = "Blink - Official TennoCon Cosplayer Glyph",
		Image = "BlinkGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBlinkGlyph",
		Name = "Blink Glyph",
		Type = "Uncategorized"
	},
	["Blood Lotus Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BloodLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyE",
		Name = "Blood Lotus Glyph",
		Type = "Uncategorized"
	},
	["BlueBerryCat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "BlueberryCatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBlueberryCat",
		Name = "BlueBerryCat Glyph",
		PromoCode = "BlueberryCat",
		Type = "Creator Promo"
	},
	["BLUTE Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BLUTE.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBLUTE",
		Name = "BLUTE Glyph",
		PromoCode = "BruteBrown",
		Type = "Creator Promo"
	},
	["Bluyayogamer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "BluyayogamerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBluyayogamer",
		Name = "Bluyayogamer Glyph",
		Type = "Creator"
	},
	["Bocchan_VT Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Bocchan_vtGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBocchanVT",
		Name = "Bocchan_VT Glyph",
		PromoCode = "xBocchanVTx",
		Type = "Creator Promo"
	},
	["Bombastine Community Glyph"] = {
		CodexSecret = false,
		Description = "A designer Glyph created by Joriale.",
		Image = "BombastineCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBombastineCommunity",
		Name = "Bombastine Community Glyph",
		Type = "Uncategorized"
	},
	["Bombastine Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "Bombastine is green with holiday spirit.",
		Image = "BombastineTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Xmas2023BombastineGlyph",
		Name = "Bombastine Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["Bonewidow In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "BonewidowInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBonewidowAction",
		Name = "Bonewidow In Action Glyph",
		Type = "Uncategorized"
	},
	["Boo Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "BooGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019GhostChibiWisp",
		Name = "Boo Glyph",
		Type = "Seasonal"
	},
	["Bopp Bipp Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the infamous Bopp Bipp. Legend says the Lotus knew him by name. Created by Community artist Searyn.",
		Image = "BoppBippGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBoppBippGlyph",
		Name = "Bopp Bipp Glyph",
		Type = "Uncategorized"
	},
	["Brazilian Community Discord Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BrazilianCommunityDiscordGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBRCommunityDiscord",
		Name = "Brazilian Community Discord Glyph",
		Type = "Creator"
	},
	["BriannaKane Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "BriannaKaneGlyphW25.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBriannaKane",
		Name = "BriannaKane Glyph",
		Type = "Creator"
	},
	["Bricky Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BrickyGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBricky",
		Name = "Bricky Glyph",
		PromoCode = "Bricky",
		Type = "Creator Promo"
	},
	["BrickyOrchid8 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BrickyOrchid8Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBrickyOrchid",
		Name = "BrickyOrchid8 Glyph",
		Type = "Creator"
	},
	["Brighan Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BrighanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBrighan",
		Name = "Brighan Glyph",
		PromoCode = "Brighan",
		Type = "Creator Promo"
	},
	["Brozime Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BrozimeGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBrozime",
		Name = "Brozime Glyph",
		PromoCode = "Brozime",
		Type = "Creator Promo"
	},
	["Brysko Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Brysko on a bright background.",
		Image = "BryskoGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageBryskoBright",
		Name = "Brysko Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Brysko Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Brysko on a dark background.",
		Image = "BryskoGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageBryskoDark",
		Name = "Brysko Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Brysko Quarryhunter Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Brysko Quarryhunter on a bright background.",
		Image = "BryskoQuarryhunterGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageBryskoAltBright",
		Name = "Brysko Quarryhunter Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Brysko Quarryhunter Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Brysko Quarryhunter on a dark background.",
		Image = "BryskoQuarryhunterGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageBryskoAltDark",
		Name = "Brysko Quarryhunter Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Buddies in Gaming Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile featuring two best buds playing games together.",
		Image = "BuddiesinGamingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageSwitch2Glyph",
		Name = "Buddies in Gaming Glyph",
		Type = "Uncategorized"
	},
	["Buff00n Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Buff00nGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBuff00n",
		Name = "Buff00n Glyph",
		PromoCode = "BUFF00N",
		Type = "Creator Promo"
	},
	["Bugbreach Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Bugbreach.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBugbreach",
		Name = "Bugbreach Glyph",
		PromoCode = "Bugbreach",
		Type = "Creator Promo"
	},
	["Buried Debts Glyph"] = {
		CodexSecret = false,
		Description = "For those who have performed great works, safeguarding Fortuna against the ravages of the Exploiter and her thermia fractures.",
		Image = "BuriedDebtsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBuriedDebts",
		Name = "Buried Debts Glyph",
		Type = "Uncategorized"
	},
	["Burnbxx Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BurnBxxGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBurnBxx",
		Name = "Burnbxx Glyph",
		PromoCode = "BurnBxx",
		Type = "Creator Promo"
	},
	["Butterfly Varna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ButterflyVarnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTitaniaButterflies",
		Name = "Butterfly Varna Glyph",
		Type = "Uncategorized"
	},
	["Bwana Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BwanaGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBwana",
		Name = "Bwana Glyph",
		PromoCode = "Bwana",
		Type = "Creator Promo"
	},
	-- C
	["CalamityDeath Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CalamityDeathGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCalamityDeath",
		Name = "CalamityDeath Glyph",
		PromoCode = "CalamityDeath",
		Type = "Creator Promo"
	},
	["Calavera Glyph I"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "CalaveraGlyphI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHalloween2016A",
		Name = "Calavera Glyph I",
		Type = "Uncategorized"
	},
	["Calavera Glyph II"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "CalaveraGlyphII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHalloween2016B",
		Name = "Calavera Glyph II",
		Type = "Uncategorized"
	},
	["Calavera Glyph III"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "CalaveraGlyphIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHalloween2016C",
		Name = "Calavera Glyph III",
		Type = "Uncategorized"
	},
	["Calavera Glyph IV"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "CalaveraGlyphIV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHalloween2016D",
		Name = "Calavera Glyph IV",
		Type = "Uncategorized"
	},
	["CaleyEmerald Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CaleyEmeraldGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCaleyEmerald",
		Name = "CaleyEmerald Glyph",
		PromoCode = "CaleyEmerald",
		Type = "Creator Promo"
	},
	["Caliban Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Vik Hayes.",
		Image = "CalibanAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCalibanAccoladeGlyph",
		Name = "Caliban Accolade Glyph",
		Type = "Accolade"
	},
	["Caliban Cranion Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Caliban Cranion on a bright background.",
		Image = "CalibanCranionGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCalibanAltBright",
		Name = "Caliban Cranion Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Caliban Cranion Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Caliban Cranion on a dark background.",
		Image = "CalibanCranionGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCalibanAltDark",
		Name = "Caliban Cranion Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Caliban Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Caliban on a bright background.",
		Image = "CalibanGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCalibanBright",
		Name = "Caliban Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Caliban Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Caliban on a dark background.",
		Image = "CalibanGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCalibanDark",
		Name = "Caliban Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Caliban In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CalibanInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCalibanInAction",
		Name = "Caliban In Action Glyph",
		Type = "Uncategorized"
	},
	["Caliban Orfeo Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Caliban Orfeo.",
		ExcludeFromCodex = true,
		Image = "CalibanOrfeoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCalibanDeluxe",
		Name = "Caliban Orfeo Glyph",
		Type = "Deluxe"
	},
	["Caliban Orfeo in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CalibanOrfeoinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCalibanDeluxeInAction",
		Name = "Caliban Orfeo in Action Glyph",
		Type = "Uncategorized"
	},
	["Caliban Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Caliban Prime on a bright background.",
		Image = "CalibanPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageCalibanPrimeBright",
		Name = "Caliban Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Caliban Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Caliban Prime on a dark background.",
		Image = "CalibanPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageCalibanPrimeDark",
		Name = "Caliban Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Caliber Chicks 2 Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting the Caliber Chicks 2 logo.",
		Image = "CaliberChicks2Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphStickerA",
		Name = "Caliber Chicks 2 Glyph",
		Type = "Uncategorized"
	},
	["Canal Tenno Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CanalTennoGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCanalTenno",
		Name = "Canal Tenno Glyph",
		Type = "Creator"
	},
	["CanOfCraig Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CanOfCraigGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCanOfCraig",
		Name = "CanOfCraig Glyph",
		PromoCode = "CanOfCraig",
		Type = "Creator Promo"
	},
	["Capstan in Action Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "CapstaninActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/DeimosRevolverGlyph",
		Name = "Capstan in Action Glyph",
		Type = "Uncategorized"
	},
	["Captain Vor Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Captain Vor.",
		Image = "CaptainVorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerCaptainVor",
		Name = "Captain Vor Glyph",
		Type = "Uncategorized"
	},
	["CaptainTutu Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CaptainTutuGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCaptainTutu",
		Name = "CaptainTutu Glyph",
		Type = "Creator"
	},
	["CaptWalker_1 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CaptWalker_1GlyphW12.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCaptWalker",
		Name = "CaptWalker_1 Glyph",
		Type = "Creator"
	},
	["Carchara Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CarcharaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCarchara",
		Name = "Carchara Glyph",
		PromoCode = "Carchara",
		Type = "Creator Promo"
	},
	["Caroling Octavia Glyph"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "CarolingOctaviaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphCarolingOctavia",
		Name = "Caroling Octavia Glyph",
		Type = "Uncategorized"
	},
	["Casardis Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CasardisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCasardis",
		Name = "Casardis Glyph",
		PromoCode = "Casardis",
		Type = "Creator Promo"
	},
	["CASTiELiX Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CASTiELiXGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCASTiELiX",
		Name = "CASTiELiX Glyph",
		Type = "Creator"
	},
	["CautionaryTail Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CautionaryTailGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCautionaryTail",
		Name = "CautionaryTail Glyph",
		Type = "Creator"
	},
	["Cedric Dawnsong Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile featuring Arthur's Fables & Frontiers character. Created by community artist ZliDe.",
		Image = "CedricDawnsongGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveArthurPaladinGlyph",
		Name = "Cedric Dawnsong Glyph",
		Type = "Uncategorized"
	},
	["Ceph Pinacoid Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CephPinacoidGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyH",
		Name = "Ceph Pinacoid Glyph",
		Type = "Uncategorized"
	},
	["Cephalon Cy Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Cephalon Cy.",
		Image = "CephalonCyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCephalonCy",
		Name = "Cephalon Cy Glyph",
		Type = "Uncategorized"
	},
	["Cephalon Simaris Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Cephalon Simaris.",
		Image = "CephalonSimarisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCephalonSimaris",
		Name = "Cephalon Simaris Glyph",
		Type = "Uncategorized"
	},
	["Cephalon Squared Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "CephalonSquaredGlyphW26.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCephalonSquared",
		Name = "Cephalon Squared Glyph",
		PromoCode = "CephalonSquared",
		Type = "Creator Promo"
	},
	["Cephalon Suda Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Cephalon Suda",
		Image = "CephalonSudaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSyndicateCS",
		Name = "Cephalon Suda Glyph",
		Type = "Uncategorized"
	},
	["Ceratia Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CeratiaGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCeratia",
		Name = "Ceratia Glyph",
		Type = "Creator"
	},
	["CGs_Knackie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CGs_KnackieGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCGsKnackie",
		Name = "CGs_Knackie Glyph",
		Type = "Creator"
	},
	["Chacytay Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ChacyTayGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageChacytay",
		Name = "Chacytay Glyph",
		PromoCode = "ChacyTay",
		Type = "Creator Promo"
	},
	["Char Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CharGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageChar",
		Name = "Char Glyph",
		PromoCode = "Char",
		Type = "Creator Promo"
	},
	["Chassis Glyph"] = {
		CodexSecret = true,
		Description = "Another Harrow Chassis just dropped! Created by Community artist ibumuc.",
		Image = "ChassisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageChassisGlyph",
		Name = "Chassis Glyph",
		Type = "Uncategorized"
	},
	["Chat Moderator Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ChatModeratorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageChatModerator",
		Name = "Chat Moderator Glyph",
		Type = "Uncategorized"
	},
	["Chatty Ordis Community Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph celebrating 10 years of Warframe, designed by Searyn.",
		ExcludeFromCodex = true,
		Image = "ChattyOrdisCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Community10YearOrdisGlyph",
		Name = "Chatty Ordis Community Glyph",
		Type = "Uncategorized"
	},
	["Cheeky Sprodling Glyph"] = {
		CodexSecret = true,
		Description = "Cute from any angle!",
		ExcludeFromCodex = true,
		Image = "CheekySprodlingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/NokkoBabySecretGlyph",
		Name = "Cheeky Sprodling Glyph",
		Type = "Uncategorized"
	},
	["Chelestra Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ChelestraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageChelestra",
		Name = "Chelestra Glyph",
		PromoCode = "Chelestra",
		Type = "Creator Promo"
	},
	["Cherry Tree Glyph"] = {
		CodexSecret = false,
		Description = "A lone tree blooms.",
		Image = "CherryTreeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/CherryTreeGlyph",
		Name = "Cherry Tree Glyph",
		Type = "Uncategorized"
	},
	["Chroma Accolade Glyph"] = {
		CodexSecret = false,
		Description = "A glyph representing a feat of strength by community artist Kedemel.",
		Image = "ChromaAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaAccoladeGlyph",
		Name = "Chroma Accolade Glyph",
		Type = "Accolade"
	},
	["Chroma Amaru Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma Amaru on a bright background.",
		Image = "ChromaAmaruGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaAmaruBright",
		Name = "Chroma Amaru Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Chroma Amaru Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma Amaru on a dark background.",
		Image = "ChromaAmaruGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaAmaruDark",
		Name = "Chroma Amaru Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Chroma Drac Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma Drac on a bright background.",
		Image = "ChromaDracGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaDracBright",
		Name = "Chroma Drac Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Chroma Drac Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma Drac on a dark background.",
		Image = "ChromaDracGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaDracDark",
		Name = "Chroma Drac Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Chroma Dynasty Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma Dynasty.",
		Image = "ChromaDynastyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaDeluxe",
		Name = "Chroma Dynasty Glyph",
		Type = "Deluxe"
	},
	["Chroma Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma on a bright background.",
		Image = "ChromaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaBright",
		Name = "Chroma Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Chroma Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma on a dark background.",
		Image = "ChromaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaDark",
		Name = "Chroma Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Chroma Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma Prime on a bright background.",
		Image = "ChromaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaPrimeBright",
		Name = "Chroma Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Chroma Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Chroma Prime on a dark background.",
		Image = "ChromaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageChromaPrimeDark",
		Name = "Chroma Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Citrine Accolade Glyph"] = {
		CodexSecret = false,
		Description = "A glyph representing a feat of strength by community artist Kedemel.",
		Image = "CitrineAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCitrineAccoladeGlyph",
		Name = "Citrine Accolade Glyph",
		Type = "Accolade"
	},
	["Citrine Aphrodita Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Citrine Aphrodita.",
		Image = "CitrineAphroditaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCitrineDeluxe",
		Name = "Citrine Aphrodita Glyph",
		Type = "Deluxe"
	},
	["Citrine Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Citrine on a bright background.",
		Image = "CitrineGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCitrineBright",
		Name = "Citrine Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Citrine Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Citrine on a dark background.",
		Image = "CitrineGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCitrineDark",
		Name = "Citrine Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Citrine In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CitrineInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/CitrineActionGlyph",
		Name = "Citrine In Action Glyph",
		Type = "Uncategorized"
	},
	["Citrine Kalite Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Citrine Kalite on a bright background.",
		Image = "CitrineKaliteGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCitrineAltBright",
		Name = "Citrine Kalite Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Citrine Kalite Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Citrine Kalite on a dark background.",
		Image = "CitrineKaliteGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageCitrineAltDark",
		Name = "Citrine Kalite Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Citrine Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Citrine Prime on a bright background.",
		Image = "CitrinePrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageCitrinePrimeBright",
		Name = "Citrine Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Citrine Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Citrine Prime on a dark background.",
		Image = "CitrinePrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageCitrinePrimeDark",
		Name = "Citrine Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Clem in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CleminActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageClemKawaii",
		Name = "Clem in Action Glyph",
		Type = "Uncategorized"
	},
	["Codoma Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CodomaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCodoma",
		Name = "Codoma Glyph",
		PromoCode = "Codoma",
		Type = "Creator Promo"
	},
	["CohhCarnage Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CohhCarnageGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCohhCarnage",
		Name = "CohhCarnage Glyph",
		PromoCode = "CohhCarnage",
		Type = "Creator Promo"
	},
	["Cohony Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CohonyGlyphW21.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCohony",
		Name = "Cohony Glyph",
		Type = "Creator"
	},
	["ColdScar Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ColdscarGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageColdScar",
		Name = "ColdScar Glyph",
		PromoCode = "ColdScar",
		Type = "Creator Promo"
	},
	["ColdTiger Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ColdTigerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageColdTiger",
		Name = "ColdTiger Glyph",
		PromoCode = "ColdTiger",
		Type = "Creator Promo"
	},
	["Commander Nach Glyph"] = {
		CodexSecret = true,
		Description = "Forever in search of his Bifron key, and someone to listen to his monologue.\r\n\r\nFrom an ill-fated Fables & Frontiers adventure.",
		Image = "CommanderNachGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveCommanderNachGlyph",
		Name = "Commander Nach Glyph",
		Type = "Uncategorized"
	},
	["Common Condroc Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CommonCondrocGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Conservation/AvatarImageEidolonCritter",
		Name = "Common Condroc Glyph",
		Type = "Uncategorized"
	},
	["Community 10 Year Anniversary Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph celebrating 10 years of Warframe, created by kedemel.",
		ExcludeFromCodex = true,
		Image = "Community10YearAnniversaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Community10YearAnniversaryGlyph",
		Name = "Community 10 Year Anniversary Glyph",
		Type = "Uncategorized"
	},
	["Community Baruuk Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Baruuk in the style of community artist TBGKaru.",
		Image = "CommunityBaruukGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityBaruuk",
		Name = "Community Baruuk Glyph",
		Type = "Uncategorized"
	},
	["Community Caliban Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Caliban in the style of community artist LeoDoodling.",
		Image = "CommunityCalibanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityCaliban",
		Name = "Community Caliban Glyph",
		Type = "Uncategorized"
	},
	["Community Cavalero Graffiti Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Cavalero in the style of graffiti, created by DarikaArt.",
		Image = "CommunityCavaleroGraffitiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityCavaleroGraffiti",
		Name = "Community Cavalero Graffiti Glyph",
		Type = "Uncategorized"
	},
	["Community Chroma Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Chroma in the style of community artist StudioCyen.",
		Image = "CommunityChromaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityChroma",
		Name = "Community Chroma Glyph",
		Type = "Uncategorized"
	},
	["Community Citrine Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Citrine in the style of community artist Shivecu.",
		Image = "CommunityCitrineGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityCitrine",
		Name = "Community Citrine Glyph",
		Type = "Uncategorized"
	},
	["Community Clem Comic Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Clem in the style of graffiti, created by DasterCreations.",
		Image = "CommunityClemComicGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityClemComic",
		Name = "Community Clem Comic Glyph",
		Type = "Uncategorized"
	},
	["Community Dagath Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Dagath in the style of community artist Zarionis.",
		Image = "CommunityDagathGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityDagath",
		Name = "Community Dagath Glyph",
		Type = "Uncategorized"
	},
	["Community Dante Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Dante in the style of community artist VoliOsnowong.",
		Image = "CommunityDanteGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityDante",
		Name = "Community Dante Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Erra Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by SpaceWaifu depicting Erra loathing his time at the beach.",
		Image = "CommunityDogDaysErraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysErraGlyph",
		Name = "Community Dog Days Erra Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Executioner Garesh Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by SpaceWaifu depicting Executioner Garesh celebrating his kill score.",
		Image = "CommunityDogDaysExecutionerGareshGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysGareshGlyph",
		Name = "Community Dog Days Executioner Garesh Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Grendel Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by CheruuAx depicting Grendel enjoying a feast.",
		Image = "CommunityDogDaysGrendelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageDogDays2024GrendelGlyph",
		Name = "Community Dog Days Grendel Glyph",
		Type = "Seasonal"
	},
	["Community Dog Days Hydroid Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by ChickenDrawsDogs depicting Hydroid diving for the win.",
		Image = "CommunityDogDaysHydroidGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysHydroidGlyph",
		Name = "Community Dog Days Hydroid Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Kela De Thaym Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by SpaceWaifu depicting Kela De Thaym enjoying the summer vibes.",
		Image = "CommunityDogDaysKelaDeThaymGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysKelaGlyph",
		Name = "Community Dog Days Kela De Thaym Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Lavos Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by CheruuAx depicting Lavos with a refreshing drink.",
		Image = "CommunityDogDaysLavosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageDogDays2024LavosGlyph",
		Name = "Community Dog Days Lavos Glyph",
		Type = "Seasonal"
	},
	["Community Dog Days Loki Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by ChickenDrawsDogs depicting Loki enjoying a summer drink without distraction.",
		Image = "CommunityDogDaysLokiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysLokiGlyph",
		Name = "Community Dog Days Loki Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Nova Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by ChickenDrawsDogs depicting Nova utilizing her abilities to win a Lob Blob fight.",
		Image = "CommunityDogDaysNovaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysNovaGlyph",
		Name = "Community Dog Days Nova Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Rusalka Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by SpaceWaifu depicting Rusalka taking a break and enjoying a summer drink.",
		Image = "CommunityDogDaysRusalkaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysRusalkaGlyph",
		Name = "Community Dog Days Rusalka Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Valkyr Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by ChickenDrawsDogs depicting Valkyr's inability to play with beach balls.",
		Image = "CommunityDogDaysValkyrGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDogDaysValkyrGlyph",
		Name = "Community Dog Days Valkyr Glyph",
		Type = "Uncategorized"
	},
	["Community Dog Days Voruna Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by CheruuAx depicting Voruna and her pack.",
		Image = "CommunityDogDaysVorunaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageDogDays2024VorunaGlyph",
		Name = "Community Dog Days Voruna Glyph",
		Type = "Seasonal"
	},
	["Community Dog Days Yareli Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph by CheruuAx depicting Yareli beating the heat.",
		Image = "CommunityDogDaysYareliGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageDogDays2024YareliGlyph",
		Name = "Community Dog Days Yareli Glyph",
		Type = "Seasonal"
	},
	["Community Equinox Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Equinox in the style of community artist CalamityDeath.",
		Image = "CommunityEquinoxGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityEquinox",
		Name = "Community Equinox Glyph",
		Type = "Uncategorized"
	},
	["Community Follie Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Follie in the style of community artist shiro_kosh_a.",
		Image = "CommunityFollieGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityFollie",
		Name = "Community Follie Glyph",
		Type = "Uncategorized"
	},
	["Community Frost Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Frost in the style of community artist FrostyNovaPrime.",
		Image = "CommunityFrostGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityFrost",
		Name = "Community Frost Glyph",
		Type = "Uncategorized"
	},
	["Community Garuda Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Garuda in the style of community artist ibumuc.",
		Image = "CommunityGarudaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityGaruda",
		Name = "Community Garuda Glyph",
		Type = "Uncategorized"
	},
	["Community Gyre Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Gyre in the style of community artist SpaceWaifu.",
		Image = "CommunityGyreGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityGyre",
		Name = "Community Gyre Glyph",
		Type = "Uncategorized"
	},
	["Community Harrow Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Harrow in the style of community artist Endquar.",
		Image = "CommunityHarrowGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityHarrow",
		Name = "Community Harrow Glyph",
		Type = "Uncategorized"
	},
	["Community Hildryn Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Hildryn in the style of community artist irisillych.",
		Image = "CommunityHildrynGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityHildrynGlyph",
		Name = "Community Hildryn Glyph",
		Type = "Uncategorized"
	},
	["Community Infested On-lyne Logo Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Infested On-lyne Logo in the style of community artist death_ma666ots.",
		Image = "CommunityInfestedOn-lyneLogoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInfestedLogoGlyph",
		Name = "Community Infested On-lyne Logo Glyph",
		Type = "Uncategorized"
	},
	["Community Jade Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Jade in the style of community artist Dyana Smythe.",
		Image = "CommunityJadeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityJadeGlyph",
		Name = "Community Jade Glyph",
		Type = "Uncategorized"
	},
	["Community Kullervo Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Kullervo in the style of community artist UpsideDownSmore.",
		Image = "CommunityKullervoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityKullervo",
		Name = "Community Kullervo Glyph",
		Type = "Uncategorized"
	},
	["Community Lavos Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Lavos in the style of community artist Disfusional.",
		Image = "CommunityLavosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityLavosGlyph",
		Name = "Community Lavos Glyph",
		Type = "Uncategorized"
	},
	["Community Limbo Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Limbo in the style of community artist RoboMythos.",
		Image = "CommunityLimboGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityLimbo",
		Name = "Community Limbo Glyph",
		Type = "Uncategorized"
	},
	["Community Little Duck Graffiti Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Little Duck in the style of graffiti, created by DarikaArt.",
		Image = "CommunityLittleDuckGraffitiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityLittleDuckGraffiti",
		Name = "Community Little Duck Graffiti Glyph",
		Type = "Uncategorized"
	},
	["Community Mag Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Mag in the style of community artist RoyalPrat.",
		Image = "CommunityMagGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityMag",
		Name = "Community Mag Glyph",
		Type = "Uncategorized"
	},
	["Community Mother Graffiti Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Mother in the style of graffiti, created by DarikaArt.",
		Image = "CommunityMotherGraffitiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityMotherGraffiti",
		Name = "Community Mother Graffiti Glyph",
		Type = "Uncategorized"
	},
	["Community Narin Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Narin in the style of community artist Pertti Lancer.",
		Image = "CommunityNarinGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityNarin",
		Name = "Community Narin Glyph",
		Type = "Uncategorized"
	},
	["Community Nokko Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Nokko in the style of community artist Pyrah. ",
		Image = "CommunityNokkoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityNokkoGlyph",
		Name = "Community Nokko Glyph",
		Type = "Uncategorized"
	},
	["Community Octavia Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Octavia in the style of community artist Izeda Datori.",
		Image = "CommunityOctaviaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityOctavia",
		Name = "Community Octavia Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne DJ RoM Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting On-lyne member DJ RoM in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneDJRoMGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDJRoMGlyph",
		Name = "Community On-lyne DJ RoM Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Drillbit Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting On-lyne member Drillbit in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneDrillbitGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDrillbitGlyph",
		Name = "Community On-lyne Drillbit Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Harddrive Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting On-lyne member Harddrive in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneHarddriveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHarddriveGlyph",
		Name = "Community On-lyne Harddrive Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Infested DJ RoM Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Infested On-lyne member DJ RoM in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneInfestedDJRoMGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInfestedDJRoMGlyph",
		Name = "Community On-lyne Infested DJ RoM Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Infested Drillbit Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Infested On-lyne member Drillbit in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneInfestedDrillbitGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInfestedDrillbitGlyph",
		Name = "Community On-lyne Infested Drillbit Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Infested Harddrive Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Infested On-lyne member Harddrive in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneInfestedHarddriveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInfestedHarddriveGlyph",
		Name = "Community On-lyne Infested Harddrive Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Infested Packet Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Infested On-lyne member Packet in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneInfestedPacketGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInfestedPacketGlyph",
		Name = "Community On-lyne Infested Packet Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Infested Zeke Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Infested On-lyne member Zeke in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneInfestedZekeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInfestedZekeGlyph",
		Name = "Community On-lyne Infested Zeke Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Packet Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting On-lyne member Packet in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lynePacketGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePacketGlyph",
		Name = "Community On-lyne Packet Glyph",
		Type = "Uncategorized"
	},
	["Community On-lyne Zeke Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting On-lyne member Zeke in the style of community artist death_ma666ots.",
		Image = "CommunityOn-lyneZekeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageZekeGlyph",
		Name = "Community On-lyne Zeke Glyph",
		Type = "Uncategorized"
	},
	["Community Qorvex Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Qorvex in the style of community artist Veroz.",
		Image = "CommunityQorvexGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityQorvex",
		Name = "Community Qorvex Glyph",
		Type = "Uncategorized"
	},
	["Community Radiant On-lyne Logo Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting the radiant On-lyne Logo in the style of community artist death_ma666ots.",
		Image = "CommunityRadiantOn-lyneLogoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLogoGlyph",
		Name = "Community Radiant On-lyne Logo Glyph",
		Type = "Uncategorized"
	},
	["Community Revenant Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Revenant in the style of community artist Kirdy.",
		Image = "CommunityRevenantGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityRevenant",
		Name = "Community Revenant Glyph",
		Type = "Uncategorized"
	},
	["Community Saryn Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Saryn in the style of community artist MuraCasardis.",
		Image = "CommunitySarynGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunitySaryn",
		Name = "Community Saryn Glyph",
		Type = "Uncategorized"
	},
	["Community Sevagoth Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Sevagoth in the style of community artist DarikaArt.",
		Image = "CommunitySevagothGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunitySevagoth",
		Name = "Community Sevagoth Glyph",
		Type = "Uncategorized"
	},
	["Community Styanax Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Styanax in the style of community artist CleoNaturin.",
		Image = "CommunityStyanaxGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityStyanax",
		Name = "Community Styanax Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum 1999 Mug Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting a mug of hot chocolate with 1999 marshmallows, created by Cyanfacade.",
		Image = "CommunityTennobaum1999MugGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaum1999Mug",
		Name = "Community Tennobaum 1999 Mug Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Adis on a Shelf Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Adis as a festive creature, by EleanorGrootch.",
		Image = "CommunityTennobaumAdisonaShelfGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumAdisGlyph",
		Name = "Community Tennobaum Adis on a Shelf Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Aoi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Aoi levitating snowballs, created by alcyonsa.",
		Image = "CommunityTennobaumAoiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumAoi",
		Name = "Community Tennobaum Aoi Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Cozy Stalker Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Stalker wearing a cozy sweater, created by alcyonsa.",
		Image = "CommunityTennobaumCozyStalkerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumCozyStalker",
		Name = "Community Tennobaum Cozy Stalker Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Frost Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Frost in a snowglobe, designed by Nelosart.",
		Image = "CommunityTennobaumFrostGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaumFrost",
		Name = "Community Tennobaum Frost Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Grimoire Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Albrecht reading a festive Grimoire, created by Cyanfacade.",
		Image = "CommunityTennobaumGrimoireGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaumGrimoire",
		Name = "Community Tennobaum Grimoire Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Jade Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Jade making a snow angel, created by alcyonsa.",
		Image = "CommunityTennobaumJadeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumJade",
		Name = "Community Tennobaum Jade Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Kubrow Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting a Kubrow catching a snowflake on it's nose, designed by Nelosart.",
		Image = "CommunityTennobaumKubrowGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaumKubrow",
		Name = "Community Tennobaum Kubrow Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Lyon Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lyon in a festive outfit, by EleanorGrootch.",
		Image = "CommunityTennobaumLyonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumLyonGlyph",
		Name = "Community Tennobaum Lyon Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Man in the Cookie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting a Gingerbread MITW cookie, created by alcyonsa.",
		Image = "CommunityTennobaumManintheCookieGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumManintheCookie",
		Name = "Community Tennobaum Man in the Cookie Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Marie Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Marie in a festive dress, by EleanorGrootch.",
		Image = "CommunityTennobaumMarieGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumMarieGlyph",
		Name = "Community Tennobaum Marie Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Relic Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting a festive relic, created by Cyanfacade.",
		Image = "CommunityTennobaumRelicGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaumRelic",
		Name = "Community Tennobaum Relic Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Roathe Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Roathe as a festive devil, by EleanorGrootch.",
		Image = "CommunityTennobaumRoatheGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumRoatheGlyph",
		Name = "Community Tennobaum Roathe Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Sprodling Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting a Sprodling in the snow by FrostyNovaPrime.",
		Image = "CommunityTennobaumSprodlingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumSpodlingGlyph",
		Name = "Community Tennobaum Sprodling Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Teshin Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Teshin with a festive look by FrostyNovaPrime.",
		Image = "CommunityTennobaumTeshinGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumTeshinGlyph",
		Name = "Community Tennobaum Teshin Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Vauban Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Vauban throwing a snowball, designed by Nelosart.",
		Image = "CommunityTennobaumVaubanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaumVauban",
		Name = "Community Tennobaum Vauban Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Vulpaphyla Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting a frozen Vulpaphyla, designed by Nelosart.",
		Image = "CommunityTennobaumVulpaphylaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaumVulpaphyla",
		Name = "Community Tennobaum Vulpaphyla Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum World-Seeder Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting the World-Seeder on Perita, by EleanorGrootch.",
		Image = "CommunityTennobaumWorld-SeederGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennobaumWorldSeederGlyph",
		Name = "Community Tennobaum World-Seeder Glyph",
		Type = "Uncategorized"
	},
	["Community Tennobaum Zephyr Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Zephyr in a warm coat, designed by Nelosart.",
		Image = "CommunityTennobaumZephyrGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTennobaumZephyr",
		Name = "Community Tennobaum Zephyr Glyph",
		Type = "Uncategorized"
	},
	["Community Titania Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Titania in the style of community artist Ritens.",
		Image = "CommunityTitaniaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityTitania",
		Name = "Community Titania Glyph",
		Type = "Uncategorized"
	},
	["Community Wisp Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Wisp in the style of community artist Finlaena.",
		Image = "CommunityWispGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityWisp",
		Name = "Community Wisp Glyph",
		Type = "Uncategorized"
	},
	["Community Wukong Glyph"] = {
		CodexSecret = true,
		Description = "A community glyph depicting Wukong in the style of community artist AesopYOLIAN.",
		Image = "CommunityWukongGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCommunityWukong",
		Name = "Community Wukong Glyph",
		Type = "Uncategorized"
	},
	["Conclave Discord Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "ConclaveDiscordGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageConclaveDiscord",
		Name = "Conclave Discord Glyph",
		Type = "Creator"
	},
	["ConfusedWarframe Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ConfusedWarframeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageConfusedWarframe",
		Name = "ConfusedWarframe Glyph",
		PromoCode = "ConfusedWarframe",
		Type = "Creator Promo"
	},
	["Conquera Glyph"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer.",
		Image = "ConqueraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageConquera",
		Name = "Conquera Glyph",
		Type = "Conquera"
	},
	["Conquera Glyph I"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer, created by dull-ahan.",
		Image = "ConqueraGlyphI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageConquera2021C",
		Name = "Conquera Glyph I",
		Type = "Conquera"
	},
	["Conquera Glyph II"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer, created by dull-ahan.",
		Image = "ConqueraGlyphII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageConquera2021D",
		Name = "Conquera Glyph II",
		Type = "Conquera"
	},
	["Conquera Glyph III"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer, created by dull-ahan.",
		Image = "ConqueraGlyphIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageConquera2021A",
		Name = "Conquera Glyph III",
		Type = "Conquera"
	},
	["Conquera Glyph IV"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer, created by dull-ahan.",
		Image = "ConqueraGlyphIV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageConquera2021B",
		Name = "Conquera Glyph IV",
		Type = "Conquera"
	},
	["Conquera Glyph IX"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer, created by HolisticHiatus.",
		Image = "ConqueraGlyphIX.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageConqueraGlyphIX",
		Name = "Conquera Glyph IX",
		Type = "Conquera"
	},
	["Conquera Glyph V"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer, created by RoyalPrat.",
		Image = "ConqueraGlyphV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageConquera2022A",
		Name = "Conquera Glyph V",
		Type = "Conquera"
	},
	["Conquera Glyph VI"] = {
		CodexSecret = true,
		Description = "A glyph for your profile made by Community Artist OHHONO.",
		Image = "ConqueraGlyphVI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageConqueraGlyphVI",
		Name = "Conquera Glyph VI",
		Type = "Conquera"
	},
	["Conquera Glyph VII"] = {
		CodexSecret = true,
		Description = "A glyph for your profile made by Community Artist OHHONO.",
		Image = "ConqueraGlyphVII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageConqueraGlyphVII",
		Name = "Conquera Glyph VII",
		Type = "Conquera"
	},
	["Conquera Glyph VIII"] = {
		CodexSecret = true,
		Description = "A symbol of support for the Quest to Conquer Cancer, created by HolisticHiatus.",
		Image = "ConqueraGlyphVIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageConqueraGlyphVIII",
		Name = "Conquera Glyph VIII",
		Type = "Conquera"
	},
	["Conquera Glyph X"] = {
		CodexSecret = true,
		Description = "A symbol of support for The Princess Margaret Cancer Foundation Quest, created by a Community Artist.",
		Image = "ConqueraGlyphX.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageQTCC2026ValkyrVoruna",
		Name = "Conquera Glyph X",
		Type = "Conquera"
	},
	["Conquera Ordis Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile made by Community Artist OHHONO.",
		Image = "ConqueraOrdisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageConqueraOrdis",
		Name = "Conquera Ordis Glyph",
		Type = "Conquera"
	},
	["Conquera United Glyph"] = {
		CodexSecret = true,
		Description = "Display this Glyph and stand united in support of the Quest To Conquer Cancer.",
		Image = "ConqueraUnitedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageConqueraGlyphUpdated",
		Name = "Conquera United Glyph",
		Type = "Conquera"
	},
	["Contrathermal Companion Glyph"] = {
		CodexSecret = false,
		Description = "Two iconic companions. Two elements.",
		Image = "ContrathermalCompanionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FireIceCompanionGlyph",
		Name = "Contrathermal Companion Glyph",
		Type = "Uncategorized"
	},
	["Cookie Boot Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieBootGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphCookieBoot",
		Name = "Cookie Boot Glyph",
		Type = "Uncategorized"
	},
	["Cookie Corpus Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieCorpusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphCookieCorpus",
		Name = "Cookie Corpus Glyph",
		Type = "Uncategorized"
	},
	["Cookie Dethcube Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieDethcubeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphCookieDethcube",
		Name = "Cookie Dethcube Glyph",
		Type = "Uncategorized"
	},
	["Cookie Excalibur Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieExcaliburGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieExcalibur",
		Name = "Cookie Excalibur Glyph",
		Type = "Seasonal"
	},
	["Cookie Fortuna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieFortunaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieFortuna",
		Name = "Cookie Fortuna Glyph",
		Type = "Seasonal"
	},
	["Cookie Grineer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieGrineerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphCookieGrineer",
		Name = "Cookie Grineer Glyph",
		Type = "Uncategorized"
	},
	["Cookie K-Drive Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieK-DriveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieKdrive",
		Name = "Cookie K-Drive Glyph",
		Type = "Seasonal"
	},
	["Cookie Kavat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieKavatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieKavat",
		Name = "Cookie Kavat Glyph",
		Type = "Seasonal"
	},
	["Cookie Kubrow Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieKubrowGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieKubrow",
		Name = "Cookie Kubrow Glyph",
		Type = "Seasonal"
	},
	["Cookie Lotus Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphCookieLotus",
		Name = "Cookie Lotus Glyph",
		Type = "Uncategorized"
	},
	["Cookie Nef Anyo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieNefAnyoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieNef",
		Name = "Cookie Nef Anyo Glyph",
		Type = "Seasonal"
	},
	["Cookie Orb Vallis Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieOrbVallisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieOrbVallis",
		Name = "Cookie Orb Vallis Glyph",
		Type = "Seasonal"
	},
	["Cookie Stalker Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieStalkerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageGlyphCookieStalker",
		Name = "Cookie Stalker Glyph",
		Type = "Seasonal"
	},
	["Cookie Void Key Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CookieVoidKeyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphCookieVoidKey",
		Name = "Cookie Void Key Glyph",
		Type = "Uncategorized"
	},
	["CopyKavat Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CopyKavatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCopyKavat",
		Name = "CopyKavat Glyph",
		PromoCode = "CopyKavat",
		Type = "Creator Promo"
	},
	["Corpus Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Corpus faction.",
		Image = "CorpusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionCorpus",
		Name = "Corpus Glyph",
		Type = "Uncategorized"
	},
	["Cpt_Kim Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "Cpt_KimGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCptKim",
		Name = "Cpt_Kim Glyph",
		PromoCode = "Cpt_Kim",
		Type = "Creator Promo"
	},
	["Creepy Clem Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "CreepyClemGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019CreepyClem",
		Name = "Creepy Clem Glyph",
		Type = "Seasonal"
	},
	["Crestbear Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CrestbearW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCrestbear",
		Name = "Crestbear Glyph",
		Type = "Creator"
	},
	["Crewman Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of a Corpus Crewman.",
		Image = "CrewmanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCorpusCrewman",
		Name = "Crewman Glyph",
		Type = "Uncategorized"
	},
	["Crewman Staredown Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CrewmanStaredownGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageYouTubeCorpusA",
		Name = "Crewman Staredown Glyph",
		Type = "Uncategorized"
	},
	["Crewman Toon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CrewmanToonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageYouTubeCorpusB",
		Name = "Crewman Toon Glyph",
		Type = "Uncategorized"
	},
	["Crowdi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "CrowdiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCrowdi",
		Name = "Crowdi Glyph",
		PromoCode = "Crowdi",
		Type = "Creator Promo"
	},
	["Crusader Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CrusaderGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCrusader",
		Name = "Crusader Glyph",
		Type = "Creator"
	},
	["Cyanfacade Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CyanfacadeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCyanfacade",
		Name = "Cyanfacade Glyph",
		PromoCode = "Cyanfacade",
		Type = "Creator Promo"
	},
	["Cynocles Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "CynoclesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageChrisIsHD",
		Name = "Cynocles Glyph",
		Type = "Creator"
	},
	["Cyte-09 Deadeye Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Cyte-09DeadeyeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/Cyte09SupporterGlyph",
		Name = "Cyte-09 Deadeye Glyph",
		Type = "Uncategorized"
	},
	["Cyte-09 Espricor Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Cyte-09 Espricor on a bright background.",
		Image = "Cyte-09EspricorGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFrumentariusAltBright",
		Name = "Cyte-09 Espricor Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Cyte-09 Espricor Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Cyte-09 Espricor on a dark background.",
		Image = "Cyte-09EspricorGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFrumentariusAltDark",
		Name = "Cyte-09 Espricor Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Cyte-09 Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Cyte-09 on a bright background.",
		Image = "Cyte-09Glyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFrumentariusBright",
		Name = "Cyte-09 Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Cyte-09 Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Cyte-09 on a dark background.",
		Image = "Cyte-09Glyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFrumentariusDark",
		Name = "Cyte-09 Glyph - Dark",
		Type = "Warframe - Dark"
	},
	-- D
	["DadeFuye Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DadefuyeGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDadefuye",
		Name = "DadeFuye Glyph",
		Type = "Creator"
	},
	["DadGotGame Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DadGotGameGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDadXGotXGame",
		Name = "DadGotGame Glyph",
		Type = "Creator"
	},
	["Dagath Accuser Glyph"] = {
		CodexSecret = false,
		Description = "Prepare for a night of fright with Dagath.",
		Image = "DagathAccuserGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2024DagathOrangeGlyph",
		Name = "Dagath Accuser Glyph",
		Type = "Seasonal"
	},
	["Dagath Ganceann Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dagath Ganceann on a bright background.",
		Image = "DagathGanceannGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageDagathAltBright",
		Name = "Dagath Ganceann Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Dagath Ganceann Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dagath Ganceann on a dark background.",
		Image = "DagathGanceannGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageDagathAltDark",
		Name = "Dagath Ganceann Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Dagath Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dagath on a bright background.",
		Image = "DagathGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageDagathBright",
		Name = "Dagath Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Dagath Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dagath on a dark background.",
		Image = "DagathGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageDagathDark",
		Name = "Dagath Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Dagath Grins Glyph"] = {
		CodexSecret = false,
		Description = "Dagath smiles in anticipation of another Naberus night.",
		Image = "DagathGrinsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2024DagathGreenGlyph",
		Name = "Dagath Grins Glyph",
		Type = "Seasonal"
	},
	["DaiDaiKiri Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DaidikiriGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDaiDaiKiri",
		Name = "DaiDaiKiri Glyph",
		PromoCode = "DAIDAIKIRI",
		Type = "Creator Promo"
	},
	["Danielthedemon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DanieltheDemonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorDanieltheDemon",
		Name = "Danielthedemon Glyph",
		PromoCode = "DanieltheDemon",
		Type = "Creator Promo"
	},
	["Danily Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DanilyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDanily",
		Name = "Danily Glyph",
		PromoCode = "Danily",
		Type = "Creator Promo"
	},
	["Danker Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "D4NK3RGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageD4NK3R",
		Name = "Danker Glyph",
		PromoCode = "D4NK3R",
		Type = "Creator Promo"
	},
	["Dante Cantist Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dante Cantist on a bright background.",
		Image = "DanteCantistGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePagemasterAltBright",
		Name = "Dante Cantist Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Dante Cantist Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dante Cantist on a dark background.",
		Image = "DanteCantistGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePagemasterAltDark",
		Name = "Dante Cantist Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Dante Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dante on a bright background.",
		Image = "DanteGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePagemasterBright",
		Name = "Dante Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Dante Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dante on a dark background.",
		Image = "DanteGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePagemasterDark",
		Name = "Dante Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Dante Tytonis Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dante Tytonis.",
		Image = "DanteTytonisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageDanteDeluxe",
		Name = "Dante Tytonis Glyph",
		Type = "Deluxe"
	},
	["Dante's Delight Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Dante engaged in one of his preferred pastimes.",
		Image = "Dante'sDelightGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDanteGlyph",
		Name = "Dante's Delight Glyph",
		Type = "Uncategorized"
	},
	["DappaDanMan Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DappaDanManGlyphW6.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDappaDanMan",
		Name = "DappaDanMan Glyph",
		Type = "Creator"
	},
	["DarikaArt Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DarikaArtGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDarikaArt",
		Name = "DarikaArt Glyph",
		Type = "Creator"
	},
	["DarkFreack Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DarkfreackW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDarkfreack",
		Name = "DarkFreack Glyph",
		Type = "Creator"
	},
	["DarkSlayer313 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DarkSlayer313Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDarkSlayer",
		Name = "DarkSlayer313 Glyph",
		Type = "Creator"
	},
	["DasterCreations Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DasterCreationsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDasterCreations",
		Name = "DasterCreations Glyph",
		PromoCode = "DasterCreations",
		Type = "Creator Promo"
	},
	["DatLoon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DatLoonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDatLoon",
		Name = "DatLoon Glyph",
		PromoCode = "DatLoon",
		Type = "Creator Promo"
	},
	["Daughter Naberus Glyph"] = {
		CodexSecret = false,
		Description = "'It's almost upon us! The ancient festival of death and mischief, Naberus!' - Daughter",
		Image = "DaughterNaberusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2024SisterGlyph",
		Name = "Daughter Naberus Glyph",
		Type = "Seasonal"
	},
	["Daughter Naberus Nights Glyph"] = {
		CodexSecret = false,
		Description = "'It's almost upon us! The ancient festival of death and mischief, Naberus!' - Daughter",
		Image = "DaughterNaberusNightsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2024SisterNoBloodGlyph",
		Name = "Daughter Naberus Nights Glyph",
		Type = "Seasonal"
	},
	["Daughter Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "Exocrine Nog experiments were a catastrophic failure...for now.",
		ExcludeFromCodex = true,
		Image = "DaughterTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/XMas20DaughterGlyph",
		Name = "Daughter Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["DayJoBo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DayJoBoGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDayJoBo",
		Name = "DayJoBo Glyph",
		PromoCode = "DayJoBo",
		Type = "Creator Promo"
	},
	["deathma666ot Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "deathma666otGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagedeathma666ot",
		Name = "deathma666ot Glyph",
		Type = "Creator"
	},
	["DebbySheen Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DebbySheenGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDebbysheen",
		Name = "DebbySheen Glyph",
		PromoCode = "DebbySheen",
		Type = "Creator Promo"
	},
	["Deca Heirloom Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that celebrates the Tenno’s loyalty and dedication.",
		Image = "DecaHeirloomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/HeirloomGlyph",
		Name = "Deca Heirloom Glyph",
		Type = "Uncategorized"
	},
	["DeejayKnight Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DeejayKnightGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDeejayKnight",
		Name = "DeejayKnight Glyph",
		PromoCode = "DeejayKnight",
		Type = "Creator Promo"
	},
	["DeepBlueBeard Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DeepBlueBeardGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDeepBlueBeard",
		Name = "DeepBlueBeard Glyph",
		PromoCode = "DeepBlueBeard",
		Type = "Creator Promo"
	},
	["Delicate Pobber Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DelicatePobberGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Conservation/AvatarImageVenusCritter",
		Name = "Delicate Pobber Glyph",
		Type = "Uncategorized"
	},
	["Den Tw Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DentwGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDentw",
		Name = "Den Tw Glyph",
		Type = "Creator"
	},
	["depths Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DepthsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagedepths",
		Name = "depths Glyph",
		Type = "Creator"
	},
	["Designer Glitch Lotus Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Kedemel. ",
		Image = "DesignerGlitchLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerKedLotus",
		Name = "Designer Glitch Lotus Glyph",
		Type = "Uncategorized"
	},
	["Designer Ivara Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Dessie.",
		Image = "DesignerIvaraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerHannahIvara",
		Name = "Designer Ivara Glyph",
		Type = "Uncategorized"
	},
	["Designer Kela Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Kedemel. ",
		Image = "DesignerKelaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerKedKela",
		Name = "Designer Kela Glyph",
		Type = "Uncategorized"
	},
	["Designer Nezha Deluxe Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Liger Inuzuka.",
		Image = "DesignerNezhaDeluxeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerLigerNezha",
		Name = "Designer Nezha Deluxe Glyph",
		Type = "Uncategorized"
	},
	["Designer Nidus Deluxe Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Liger Inuzuka.",
		Image = "DesignerNidusDeluxeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerLigerNidus",
		Name = "Designer Nidus Deluxe Glyph",
		Type = "Uncategorized"
	},
	["Designer Nidus Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Steelsuit. ",
		Image = "DesignerNidusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerSteelsuitNidus",
		Name = "Designer Nidus Glyph",
		Type = "Uncategorized"
	},
	["Designer Oberon Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Steelsuit. ",
		Image = "DesignerOberonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerSteelsuitOberon",
		Name = "Designer Oberon Glyph",
		Type = "Uncategorized"
	},
	["Designer Toon Clem Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by TreshToons.",
		Image = "DesignerToonClemGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerTreshClem",
		Name = "Designer Toon Clem Glyph",
		Type = "Uncategorized"
	},
	["Designer Toon Lotus Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by TreshToons.",
		Image = "DesignerToonLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerTreshLotus",
		Name = "Designer Toon Lotus Glyph",
		Type = "Uncategorized"
	},
	["Designer Umbra Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Dessie.",
		Image = "DesignerUmbraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerHannahUmbra",
		Name = "Designer Umbra Glyph",
		Type = "Uncategorized"
	},
	["Destrohido Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DestrohidoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDestrohido",
		Name = "Destrohido Glyph",
		PromoCode = "Destrohido",
		Type = "Creator Promo"
	},
	["Dethgloop Glyph"] = {
		CodexSecret = false,
		Description = "Now with extra deth, to celebrate Naberus.",
		Image = "DethgloopGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2021Dethcube",
		Name = "Dethgloop Glyph",
		Type = "Seasonal"
	},
	["DeuceTheGamer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DeuceTheGamerGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDeuceTheGamer",
		Name = "DeuceTheGamer Glyph",
		PromoCode = "DeuceTheGamer",
		Type = "Creator Promo"
	},
	["DEUS Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DEUSGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDEUS",
		Name = "DEUS Glyph",
		Type = "Creator"
	},
	["Digital Extremes Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "DigitalExtremesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDELogo",
		Name = "Digital Extremes Glyph",
		Type = "Uncategorized"
	},
	["DillyFrame Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DillyFrameGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDillyFrame",
		Name = "DillyFrame Glyph",
		PromoCode = "DillyFrame",
		Type = "Creator Promo"
	},
	["DimitriV2 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DimitriV2GlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDimitriVTwo",
		Name = "DimitriV2 Glyph",
		PromoCode = "DimitriV2",
		Type = "Creator Promo"
	},
	["Disfusional Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "DisfusionalGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDisfusional",
		Name = "Disfusional Glyph",
		PromoCode = "Disfusional",
		Type = "Creator Promo"
	},
	["Distant Observer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DistantObserverGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDistantObserver",
		Name = "Distant Observer Glyph",
		Type = "Creator"
	},
	["DJ Shockwave Glyph"] = {
		CodexSecret = true,
		Description = "A glyph awarded to those who tuned in to Amir's takeover of the airwaves.",
		Image = "DJShockwaveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveAmirHijackGlyph",
		Name = "DJ Shockwave Glyph",
		Type = "Uncategorized"
	},
	["DJTechLive Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DJTechliveGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDJTechlive",
		Name = "DJTechLive Glyph",
		PromoCode = "DjTechLive",
		Type = "Creator Promo"
	},
	["Dkdiamantes Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DKDiamantesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorDKDiamantes",
		Name = "Dkdiamantes Glyph",
		PromoCode = "DKDiamantes",
		Type = "Creator Promo"
	},
	["DNexus Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DNexusGlyphW19.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDNexus",
		Name = "DNexus Glyph",
		PromoCode = "DNexus",
		Type = "Creator Promo"
	},
	["Dog Days Glyph"] = {
		CodexSecret = true,
		Description = "Beat the heat with this unique Glyph.",
		ExcludeFromCodex = true,
		Image = "DogDaysGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePopsicleGrineerPurple",
		Name = "Dog Days Glyph",
		Type = "Uncategorized"
	},
	["Dog Days Kavat Glyph"] = {
		CodexSecret = true,
		Description = "A thoroughly unimpressed Kavat takes shelter beneath a Centuria Towsun Syandana.",
		ExcludeFromCodex = true,
		Image = "DogDaysKavatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/DogDaysKavatGlyph",
		Name = "Dog Days Kavat Glyph",
		Type = "Uncategorized"
	},
	["Dog Days Kubrow Glyph"] = {
		CodexSecret = true,
		Description = "This Kubrow dries off with a Maggor Towsun Syandana. What Kubrow doesn’t love the water?",
		ExcludeFromCodex = true,
		Image = "DogDaysKubrowGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/DogDaysKubrowGlyph",
		Name = "Dog Days Kubrow Glyph",
		Type = "Uncategorized"
	},
	["Donwyn Glyph I"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2017A",
		Name = "Donwyn Glyph I",
		Type = "Uncategorized"
	},
	["Donwyn Glyph II"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2017B",
		Name = "Donwyn Glyph II",
		Type = "Uncategorized"
	},
	["Donwyn Glyph III"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2017C",
		Name = "Donwyn Glyph III",
		Type = "Uncategorized"
	},
	["Donwyn Glyph IV"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphIV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2017D",
		Name = "Donwyn Glyph IV",
		Type = "Uncategorized"
	},
	["Donwyn Glyph IX"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphIX.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2020Kuva",
		Name = "Donwyn Glyph IX",
		Type = "Uncategorized"
	},
	["Donwyn Glyph V"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2017E",
		Name = "Donwyn Glyph V",
		Type = "Uncategorized"
	},
	["Donwyn Glyph VI"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphVI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2020Alad",
		Name = "Donwyn Glyph VI",
		Type = "Uncategorized"
	},
	["Donwyn Glyph VII"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphVII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2020Clem",
		Name = "Donwyn Glyph VII",
		Type = "Uncategorized"
	},
	["Donwyn Glyph VIII"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "DonwynGlyphVIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2020Key",
		Name = "Donwyn Glyph VIII",
		Type = "Uncategorized"
	},
	["Drippy Dog Days Glyph"] = {
		CodexSecret = true,
		Description = "The K.O.L. Summer update includes this new Drippy to help you cool off and enjoy your summer.",
		Image = "DrippyDogDaysGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveDrippyGraffitiGlyph",
		Name = "Drippy Dog Days Glyph",
		Type = "Uncategorized"
	},
	["Dueling Orion Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that cuts through tenebrous shadows.",
		Image = "DuelingOrionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLineOrion",
		Name = "Dueling Orion Glyph",
		Type = "Uncategorized"
	},
	["Dueling Ryoku Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that is waiting in the dark.",
		Image = "DuelingRyokuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLineRyoku",
		Name = "Dueling Ryoku Glyph",
		Type = "Uncategorized"
	},
	["Dueling Sirius Glyph"] = {
		CodexSecret = true,
		Description = "A glyph seen from a distant star.",
		Image = "DuelingSiriusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLineSirius",
		Name = "Dueling Sirius Glyph",
		Type = "Uncategorized"
	},
	["Dueling Vena Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that celebrates the miracle of blood.",
		Image = "DuelingVenaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLineVena",
		Name = "Dueling Vena Glyph",
		Type = "Uncategorized"
	},
	["Dump It Glyph"] = {
		CodexSecret = true,
		Description = "Albrecht is making the call. Dump it. Created by Community artist ibumuc.",
		Image = "DumpItGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDumpItGlyph",
		Name = "Dump It Glyph",
		Type = "Uncategorized"
	},
	["Dyana.Csmythe Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DyanaCsmytheGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDyanaCsmythe",
		Name = "Dyana.Csmythe Glyph",
		PromoCode = "Dyana",
		Type = "Creator Promo"
	},
	["DyllonKG Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GooperativesGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGooperatives",
		Name = "DyllonKG Glyph",
		Type = "Creator"
	},
	["Dynoes Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DynoesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDynoes",
		Name = "Dynoes Glyph",
		PromoCode = "Dynoes",
		Type = "Creator Promo"
	},
	-- E
	["Ebbtides Legendary Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EbbtidesLegendaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphLegendaryQuasars",
		Name = "Ebbtides Legendary Glyph",
		Type = "Legendary"
	},
	["Edrick Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "EdRickGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEdrick",
		Name = "Edrick Glyph",
		PromoCode = "EdRick",
		Type = "Creator Promo"
	},
	["Eduiy16 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Eduiy16GlyphNew.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEduiy",
		Name = "Eduiy16 Glyph",
		PromoCode = "Eduiy16",
		Type = "Creator Promo"
	},
	["EGirlTenno Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EGirlTenno.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEGirlTenno",
		Name = "EGirlTenno Glyph",
		PromoCode = "EGirlTenno",
		Type = "Creator Promo"
	},
	["El Grineer Exiliado Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ElGrineerExiliadoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageElGrineerExiliado",
		Name = "El Grineer Exiliado Glyph",
		PromoCode = "ElGrineerExiliado",
		Type = "Creator Promo"
	},
	["El Tio Prod Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ElTioProdGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageElTioProd",
		Name = "El Tio Prod Glyph",
		Type = "Creator"
	},
	["Eleanor Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Carl Tabora.",
		Image = "EleanorAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageEleanorAccoladeGlyph",
		Name = "Eleanor Accolade Glyph",
		Type = "Accolade"
	},
	["Eleanor Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Eleanor, the Nyx protoframe!",
		Image = "EleanorPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelEleanor",
		Name = "Eleanor Pixel Glyph",
		Type = "Uncategorized"
	},
	["EliceGameplay Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "EliceGameplayGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEliceGameplay",
		Name = "EliceGameplay Glyph",
		PromoCode = "EliceGameplay",
		Type = "Creator Promo"
	},
	["EligibleMonster Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EligibleMonsterGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEligibleMonster",
		Name = "EligibleMonster Glyph",
		Type = "Creator"
	},
	["ElnoraEleo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ElnoraEleoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageElNoraEleo",
		Name = "ElnoraEleo Glyph",
		PromoCode = "Elnoraeleo",
		Type = "Creator Promo"
	},
	["Ember Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Vik Hayes.",
		Image = "EmberAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageEmberAccoladeGlyph",
		Name = "Ember Accolade Glyph",
		Type = "Accolade"
	},
	["Ember Backdraft Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Backdraft on a bright background.",
		Image = "EmberBackdraftGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberBackdraftBright",
		Name = "Ember Backdraft Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ember Backdraft Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Backdraft on a dark background.",
		Image = "EmberBackdraftGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberBackdraftDark",
		Name = "Ember Backdraft Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ember Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Ember Warframe.",
		Image = "EmberGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem7",
		Name = "Ember Glyph",
		Type = "Uncategorized"
	},
	["Ember Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember on a bright background.",
		Image = "EmberGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberBright",
		Name = "Ember Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ember Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember on a dark background.",
		Image = "EmberGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberDark",
		Name = "Ember Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ember Heirloom Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that celebrates Ember's legacy.",
		Image = "EmberHeirloomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/HeirloomEmberGlyph",
		Name = "Ember Heirloom Glyph",
		Type = "Uncategorized"
	},
	["Ember in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EmberinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageEmberAction",
		Name = "Ember in Action Glyph",
		Type = "Uncategorized"
	},
	["Ember Phoenix Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Phoenix on a bright background.",
		Image = "EmberPhoenixGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberPheonixBright",
		Name = "Ember Phoenix Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ember Phoenix Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Phoenix on a dark background.",
		Image = "EmberPhoenixGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberPheonixDark",
		Name = "Ember Phoenix Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ember Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Prime on a bright background.",
		Image = "EmberPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberPrimeBright",
		Name = "Ember Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Ember Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Prime on a dark background.",
		Image = "EmberPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberPrimeDark",
		Name = "Ember Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Ember Pyraxis Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Pyraxis.",
		Image = "EmberPyraxisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberDeluxeII",
		Name = "Ember Pyraxis Glyph",
		Type = "Deluxe"
	},
	["Ember Vermillion Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ember Vermillion.",
		Image = "EmberVermillionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEmberDeluxe",
		Name = "Ember Vermillion Glyph",
		Type = "Deluxe"
	},
	["Emovj Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EmovjGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEmovj",
		Name = "Emovj Glyph",
		PromoCode = "Emovj",
		Type = "Creator Promo"
	},
	["EmpyreanCap Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "EmpyreanCapGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEmpyreanCap",
		Name = "EmpyreanCap Glyph",
		PromoCode = "EmpyreanCap",
		Type = "Creator Promo"
	},
	["Endotti_ Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EndottiGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEndotti",
		Name = "Endotti_ Glyph",
		PromoCode = "Endotti_",
		Type = "Creator Promo"
	},
	["Endquar Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EndquarGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEndquar",
		Name = "Endquar Glyph",
		Type = "Creator"
	},
	["Entrati Eye Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Eye of Entrati.",
		Image = "EntratiEyeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionEntrati",
		Name = "Entrati Eye Glyph",
		Type = "Uncategorized"
	},
	["Entrati Mech Glyph"] = {
		CodexSecret = true,
		Description = "Entrati Mechs are both tools of war and cultural expression, with intricately carved details along every surface.",
		ExcludeFromCodex = true,
		Image = "EntratiMechGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphErisTennocon2020Mech",
		Name = "Entrati Mech Glyph",
		Type = "TennoCon"
	},
	["Entrati Proxy Glyph"] = {
		CodexSecret = true,
		Description = "A shielded custom chassis designed to protect a Cephalon's higher functions from damaging environmental effects.",
		ExcludeFromCodex = true,
		Image = "EntratiProxyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphErisTennocon2020Drone",
		Name = "Entrati Proxy Glyph",
		Type = "TennoCon"
	},
	["Equinox Antonym Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Equinox Antonym.",
		Image = "EquinoxAntonymGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEquinoxDeluxe",
		Name = "Equinox Antonym Glyph",
		Type = "Deluxe"
	},
	["Equinox Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Equinox on a bright background.",
		Image = "EquinoxGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEquinoxBright",
		Name = "Equinox Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Equinox Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Equinox Solstice on a dark background.",
		Image = "EquinoxGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEquinoxDark",
		Name = "Equinox Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Equinox Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Equinox Prime on a bright background.",
		Image = "EquinoxPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEquinoxPrimeBright",
		Name = "Equinox Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Equinox Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Equinox Prime on a dark background.",
		Image = "EquinoxPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEquinoxPrimeDark",
		Name = "Equinox Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Equinox Solstice Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Equinox Solstice on a bright background.",
		Image = "EquinoxSolsticeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEquinoxSolsticeBright",
		Name = "Equinox Solstice Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Equinox Solstice Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Equinox on a dark background.",
		Image = "EquinoxSolsticeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEquinoxSolsticeDark",
		Name = "Equinox Solstice Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Eskhatos Ki'Teer Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting the inimitable, one-of-a-kind Baro Ki'Teer.",
		Image = "EskhatosKi'TeerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBaroKiteerEvil",
		Name = "Eskhatos Ki'Teer Glyph",
		Type = "Baro"
	},
	["Esp4him Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Esp4himGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEsp4him",
		Name = "Esp4him Glyph",
		Type = "Creator"
	},
	["Essential Blast Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialBlastGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackBlast",
		Name = "Essential Blast Glyph",
		Type = "Uncategorized"
	},
	["Essential Cold Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialColdGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackCold",
		Name = "Essential Cold Glyph",
		Type = "Uncategorized"
	},
	["Essential Corrosive Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialCorrosiveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackCorrosive",
		Name = "Essential Corrosive Glyph",
		Type = "Uncategorized"
	},
	["Essential Critical Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialCriticalGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackCritical",
		Name = "Essential Critical Glyph",
		Type = "Uncategorized"
	},
	["Essential Damage Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialDamageGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackDamage",
		Name = "Essential Damage Glyph",
		Type = "Uncategorized"
	},
	["Essential Electricity Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialElectricityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackElectricity",
		Name = "Essential Electricity Glyph",
		Type = "Uncategorized"
	},
	["Essential Gas Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialGasGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackGas",
		Name = "Essential Gas Glyph",
		Type = "Uncategorized"
	},
	["Essential Heat Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialHeatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackFire",
		Name = "Essential Heat Glyph",
		Type = "Uncategorized"
	},
	["Essential Magnetic Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialMagneticGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackMagnetic",
		Name = "Essential Magnetic Glyph",
		Type = "Uncategorized"
	},
	["Essential Radiation Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialRadiationGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackRadiation",
		Name = "Essential Radiation Glyph",
		Type = "Uncategorized"
	},
	["Essential Toxin Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialToxinGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackToxin",
		Name = "Essential Toxin Glyph",
		Type = "Uncategorized"
	},
	["Essential Viral Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "EssentialViralGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageModPackViral",
		Name = "Essential Viral Glyph",
		Type = "Uncategorized"
	},
	["Etain Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EtainGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEtainted",
		Name = "Etain Glyph",
		Type = "Creator"
	},
	["Eterion Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "EterionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEterion",
		Name = "Eterion Glyph",
		PromoCode = "Eterion",
		Type = "Creator Promo"
	},
	["EveCaptura Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "EveCapturaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageEveCaptura",
		Name = "EveCaptura Glyph",
		Type = "Creator"
	},
	["Excalibur Avalon Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Avalon on a bright background.",
		Image = "ExcaliburAvalonGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburAvalonBright",
		Name = "Excalibur Avalon Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Excalibur Avalon Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Avalon on a dark background.",
		Image = "ExcaliburAvalonGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburAvalonDark",
		Name = "Excalibur Avalon Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Excalibur Dex In Action Glyph"] = {
		CodexSecret = true,
		Description = "Excalibur Dex In Action Glyph",
		ExcludeFromCodex = true,
		Image = "ExcaliburDexInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageDexAnniversary",
		Name = "Excalibur Dex In Action Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Excalibur Warframe.",
		Image = "ExcaliburGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem1",
		Name = "Excalibur Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur on a bright background.",
		Image = "ExcaliburGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburBright",
		Name = "Excalibur Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Excalibur Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur on a dark background.",
		Image = "ExcaliburGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburDark",
		Name = "Excalibur Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Excalibur in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExcaliburinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageExcaliburAction",
		Name = "Excalibur in Action Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Jade Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExcaliburJadeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageExcaliburActionXbox",
		Name = "Excalibur Jade Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExcaliburMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedExcalibur",
		Name = "Excalibur Mashed Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Mordred Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Mordred on a bright background.",
		Image = "ExcaliburMordredGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburMordredBright",
		Name = "Excalibur Mordred Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Excalibur Mordred Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Mordred on a dark background.",
		Image = "ExcaliburMordredGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburMordredDark",
		Name = "Excalibur Mordred Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Excalibur Noggle Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExcaliburNoggleGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageExcaliburChibi",
		Name = "Excalibur Noggle Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Obsidian Azura Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExcaliburObsidianAzuraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageExcaliburActionSony",
		Name = "Excalibur Obsidian Azura Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Opal Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExcaliburOpalGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageExcaliburActionNintendo",
		Name = "Excalibur Opal Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Pendragon Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Pendragon on a bright background.",
		Image = "ExcaliburPendragonGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburPendragonBright",
		Name = "Excalibur Pendragon Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Excalibur Pendragon Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Pendragon on a dark background.",
		Image = "ExcaliburPendragonGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburPendragonDark",
		Name = "Excalibur Pendragon Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Excalibur Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Prime on a bright background.",
		Image = "ExcaliburPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburPrimeBright",
		Name = "Excalibur Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Excalibur Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Prime on a dark background.",
		Image = "ExcaliburPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburPrimeDark",
		Name = "Excalibur Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Excalibur Proto-Armor in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExcaliburProto-ArmorinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageExcaliburActionProto",
		Name = "Excalibur Proto-Armor in Action Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Proto-Suit Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting the Excalibur Proto-suit.",
		Image = "ExcaliburProto-SuitGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburProto",
		Name = "Excalibur Proto-Suit Glyph",
		Type = "Uncategorized"
	},
	["Excalibur Umbra Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Umbra on a bright background.",
		Image = "ExcaliburUmbraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburUmbraBright",
		Name = "Excalibur Umbra Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Excalibur Umbra Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Umbra on a dark background.",
		Image = "ExcaliburUmbraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburUmbraDark",
		Name = "Excalibur Umbra Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Excalibur Umbra Therion Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Umbra Therion on a bright background.",
		ExcludeFromCodex = true,
		Image = "ExcaliburUmbraTherionGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburUmbraAltTwoBright",
		Name = "Excalibur Umbra Therion Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Excalibur Umbra Therion Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Umbra Therion on a dark background.",
		ExcludeFromCodex = true,
		Image = "ExcaliburUmbraTherionGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburUmbraAltTwoDark",
		Name = "Excalibur Umbra Therion Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Excalibur Zato Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Excalibur Zato.",
		Image = "ExcaliburZatoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageExcaliburDeluxe",
		Name = "Excalibur Zato Glyph",
		Type = "Deluxe"
	},
	["Executioner Dok Thul Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Dok Thul",
		Image = "ExecutionerDokThulGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionHealer",
		Name = "Executioner Dok Thul Glyph",
		Type = "Uncategorized"
	},
	["Executioner Garesh Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Garesh",
		Image = "ExecutionerGareshGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionCharger",
		Name = "Executioner Garesh Glyph",
		Type = "Uncategorized"
	},
	["Executioner Gorth Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Gorth",
		Image = "ExecutionerGorthGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionTank",
		Name = "Executioner Gorth Glyph",
		Type = "Uncategorized"
	},
	["Executioner Harkonar Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Harkonar",
		Image = "ExecutionerHarkonarGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionSniper",
		Name = "Executioner Harkonar Glyph",
		Type = "Uncategorized"
	},
	["Executioner Nok Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Nok",
		Image = "ExecutionerNokGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionGrunt",
		Name = "Executioner Nok Glyph",
		Type = "Uncategorized"
	},
	["Executioner Reth Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Reth",
		Image = "ExecutionerRethGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionEngineer",
		Name = "Executioner Reth Glyph",
		Type = "Uncategorized"
	},
	["Executioner Vay Molta Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Vay Molta",
		Image = "ExecutionerVayMoltaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionHellion",
		Name = "Executioner Vay Molta Glyph",
		Type = "Uncategorized"
	},
	["Executioner Zura Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Executioner Zura",
		Image = "ExecutionerZuraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerChampionBeastMaster",
		Name = "Executioner Zura Glyph",
		Type = "Uncategorized"
	},
	["Extra Credits Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ExtraCreditsGlyphW21.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageExtraCredits",
		Name = "Extra Credits Glyph",
		PromoCode = "ExtraCredits",
		Type = "Creator Promo"
	},
	-- F
	["Faceless Beanie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FacelessBeanieGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFacelessBeanie",
		Name = "Faceless Beanie Glyph",
		PromoCode = "FacelessBeanie",
		Type = "Creator Promo"
	},
	["Factions Recall Glyph"] = {
		CodexSecret = true,
		Description = "A glyph awarded to those who fought the Grineer, Corpus, and Infested during Recall: Ten-Zero.",
		ExcludeFromCodex = true,
		Image = "FactionsRecallGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TenYearAnniversaryWeek2Glyph",
		Name = "Factions Recall Glyph",
		Type = "Uncategorized"
	},
	["Fashion Frame Is Endgame Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FashionFrameIsEndgameGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFashionFrameIsEndgame",
		Name = "Fashion Frame Is Endgame Glyph",
		PromoCode = "FashionFrameIsEndGame",
		Type = "Creator Promo"
	},
	["Fass Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FassGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemFassGlyph",
		Name = "Fass Glyph",
		Type = "Uncategorized"
	},
	["FatedsChronicles Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "Fated2PerishGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFated2Perish",
		Name = "FatedsChronicles Glyph",
		PromoCode = "FatedsChronicles",
		Type = "Creator Promo"
	},
	["Fateful Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FatefulYTGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFatefulYT",
		Name = "Fateful Glyph",
		Type = "Creator"
	},
	["Father Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "Chief toymaker of the Entrati, Father has embraced the holidays with a joyous fervor.",
		ExcludeFromCodex = true,
		Image = "FatherTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/XMas20FatherGlyph",
		Name = "Father Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["FattShane Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FattShaneGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFattShane",
		Name = "FattShane Glyph",
		Type = "Creator"
	},
	["Feasting Hamster Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FeastingHamsterGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ChineseNewYear2021Glyph",
		Name = "Feasting Hamster Glyph",
		Type = "Uncategorized"
	},
	["FeelLikeAPlayer Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "FeelLikeAPlayerGlyphW25.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFeelLikeAPlayer",
		Name = "FeelLikeAPlayer Glyph",
		PromoCode = "FeelLikeAPlayer",
		Type = "Creator Promo"
	},
	["FerreusDemon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FerreusDemonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFerreusDemon",
		Name = "FerreusDemon Glyph",
		PromoCode = "FerreusDemon",
		Type = "Creator Promo"
	},
	["Festive Floof Glyph"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "FestiveFloofGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphFestiveFloof",
		Name = "Festive Floof Glyph",
		Type = "Uncategorized"
	},
	["Fibonacci Sketch Glyph"] = {
		CodexSecret = false,
		Description = "Present Loid's Fibonacci sketch as a Glyph for all to see.",
		ExcludeFromCodex = true,
		Image = "FibonacciSketchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Events/EventGlyphCaviaFibonacci",
		Name = "Fibonacci Sketch Glyph",
		Type = "Event"
	},
	["Finlaena Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FinlaenaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFinlaena",
		Name = "Finlaena Glyph",
		PromoCode = "Finlaena",
		Type = "Creator Promo"
	},
	["Flad Box Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FladBoxGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFladBox",
		Name = "Flad Box Glyph",
		Type = "Creator"
	},
	["Flare Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Flare, the Temple protoframe!",
		Image = "FlarePixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelFlare",
		Name = "Flare Pixel Glyph",
		Type = "Uncategorized"
	},
	["Flareeyes Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FlareeyesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorFlareEyes",
		Name = "Flareeyes Glyph",
		Type = "Uncategorized"
	},
	["Floofy Dwagon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FloofyDwagonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFloofyDwagon",
		Name = "Floofy Dwagon Glyph",
		PromoCode = "FloofyDwagon",
		Type = "Creator Promo"
	},
	["Fluffy Miracle Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FluffyMiracleGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFluffyMiracle",
		Name = "Fluffy Miracle Glyph",
		Type = "Creator"
	},
	["Follie Coulrophobia Glyph"] = {
		CodexSecret = true,
		Description = "Be careful you don't float away. A glyph for your profile.",
		Image = "FollieCoulrophobiaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2026FollieGlyph",
		Name = "Follie Coulrophobia Glyph",
		Type = "Seasonal"
	},
	["Follie Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Follie on a bright background.",
		Image = "FollieGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFollieBright",
		Name = "Follie Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Follie Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Follie on a dark background.",
		Image = "FollieGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFollieDark",
		Name = "Follie Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Follie Sfumato Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Follie Sfumato on a bright background.",
		Image = "FollieSfumatoGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFollieAltBright",
		Name = "Follie Sfumato Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Follie Sfumato Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Follie Sfumato on a dark background.",
		Image = "FollieSfumatoGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageFollieAltDark",
		Name = "Follie Sfumato Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["For My Brothers Glyph"] = {
		CodexSecret = true,
		Description = "Kahl-175 stands fast to defend his brothers in arms.",
		Image = "ForMyBrothersGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/KahlSupporterPackGlyph",
		Name = "For My Brothers Glyph",
		Type = "Uncategorized"
	},
	["For My Brothers Patch Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ForMyBrothersPatchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/KahlStatueGlyph",
		Name = "For My Brothers Patch Glyph",
		Type = "Uncategorized"
	},
	["Founding Father Glyph"] = {
		CodexSecret = true,
		Description = "A Corpus Glyph in the image of their industrious Founder, Parvos Granum.",
		ExcludeFromCodex = true,
		Image = "FoundingFatherGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageDeadlockProtocolB",
		Name = "Founding Father Glyph",
		Type = "Uncategorized"
	},
	["FR Community Discord Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FRCommunityDiscordGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFRCommunityDiscord",
		Name = "FR Community Discord Glyph",
		Type = "Creator"
	},
	["FR4G-TP Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "InfernoTheFireLordGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFR4GTP",
		Name = "FR4G-TP Glyph",
		PromoCode = "FR4G-TP",
		Type = "Creator Promo"
	},
	["Francois878 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Francois878Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFrancois",
		Name = "Francois878 Glyph",
		Type = "Creator"
	},
	["Frankencorpus Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "FrankencorpusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019FrankenCorpus",
		Name = "Frankencorpus Glyph",
		Type = "Seasonal"
	},
	["FreddyCaps Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FreddyCapsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFreddyCaps",
		Name = "FreddyCaps Glyph",
		PromoCode = "FreddyCaps",
		Type = "Creator Promo"
	},
	["Frost Aurora Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost Aurora on a bright background.",
		Image = "FrostAuroraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostAuroraBright",
		Name = "Frost Aurora Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Frost Aurora Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost Aurora on a dark background.",
		Image = "FrostAuroraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostAuroraDark",
		Name = "Frost Aurora Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Frost Globe Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FrostGlobeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphSnowGlobeFrost",
		Name = "Frost Globe Glyph",
		Type = "Uncategorized"
	},
	["Frost Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost on a bright background.",
		Image = "FrostGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostBright",
		Name = "Frost Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Frost Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost on a dark background.",
		Image = "FrostGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostDark",
		Name = "Frost Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Frost Harka Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost Harka.",
		Image = "FrostHarkaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostDeluxe",
		Name = "Frost Harka Glyph",
		Type = "Deluxe"
	},
	["Frost in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FrostinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageFrostAction",
		Name = "Frost in Action Glyph",
		Type = "Uncategorized"
	},
	["Frost Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost Prime on a bright background.",
		Image = "FrostPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostPrimeBright",
		Name = "Frost Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Frost Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost Prime on a dark background.",
		Image = "FrostPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostPrimeDark",
		Name = "Frost Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Frost Prime Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FrostPrimeMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedFrostPrime",
		Name = "Frost Prime Mashed Glyph",
		Type = "Uncategorized"
	},
	["Frost Squall Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost Squall on a bright background.",
		Image = "FrostSquallGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostSquallBright",
		Name = "Frost Squall Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Frost Squall Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Frost Squall on a dark background.",
		Image = "FrostSquallGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageFrostSquallDark",
		Name = "Frost Squall Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["FrostyNovaPrime Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "FrostyNovaPrimeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFrostyNovaPrime",
		Name = "FrostyNovaPrime Glyph",
		PromoCode = "FrostyNovaPrime",
		Type = "Creator Promo"
	},
	["FrozenBawz Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FrozenbawzGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageFrozenbawz",
		Name = "FrozenBawz Glyph",
		PromoCode = "Frozenballz",
		Type = "Creator Promo"
	},
	["Fuji Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "FujiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHarcosMagyarokWarframe",
		Name = "Fuji Glyph",
		Type = "Creator"
	},
	-- G
	["Gaming B*tches Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GamingB*tchesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGamingBitches",
		Name = "Gaming B*tches Glyph",
		Type = "Creator"
	},
	["Gara Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GaraGlyphW3.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGara",
		Name = "Gara Glyph",
		PromoCode = "Gara",
		Type = "Creator Promo"
	},
	["Gara Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gara on a bright background.",
		Image = "GaraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGlassBright",
		Name = "Gara Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Gara Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gara on a dark background.",
		Image = "GaraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGlassDark",
		Name = "Gara Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Gara Kaleida Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gara Kaleida.",
		Image = "GaraKaleidaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGaraDeluxe",
		Name = "Gara Kaleida Glyph",
		Type = "Deluxe"
	},
	["Gara Prime Community Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by SpaceWaifu.",
		ExcludeFromCodex = true,
		Image = "GaraPrimeCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGaraPrimeCommunity",
		Name = "Gara Prime Community Glyph",
		Type = "Uncategorized"
	},
	["Gara Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Gara Prime on a bright background.",
		Image = "GaraPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGaraPrimeBright",
		Name = "Gara Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Gara Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Gara Prime on a dark background.",
		Image = "GaraPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGaraPrimeDark",
		Name = "Gara Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Gara Virago Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gara Virago on a bright background.",
		Image = "GaraViragoGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGlassAltHelmBright",
		Name = "Gara Virago Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Gara Virago Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gara Virago on a dark background.",
		Image = "GaraViragoGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGlassAltHelmDark",
		Name = "Gara Virago Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Garuda Bathory Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Garuda Bathory on a bright background.",
		Image = "GarudaBathoryGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGarudaAltHelmBright",
		Name = "Garuda Bathory Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Garuda Bathory Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Garuda Bathory on a dark background.",
		Image = "GarudaBathoryGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGarudaAltHelmDark",
		Name = "Garuda Bathory Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Garuda Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Garuda on a bright background.",
		Image = "GarudaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGarudaBright",
		Name = "Garuda Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Garuda Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Garuda on a dark background.",
		Image = "GarudaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGarudaDark",
		Name = "Garuda Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Garuda Hinsa Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Garuda Hinsa.",
		Image = "GarudaHinsaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGarudaDeluxe",
		Name = "Garuda Hinsa Glyph",
		Type = "Deluxe"
	},
	["Garuda Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Garuda Prime on a bright background.",
		Image = "GarudaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGarudaPrimeBright",
		Name = "Garuda Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Garuda Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Garuda Prime on a dark background.",
		Image = "GarudaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGarudaPrimeDark",
		Name = "Garuda Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Gastel Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GastelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGastel",
		Name = "Gastel Glyph",
		Type = "Creator"
	},
	["Gauss Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Anavi_Ivy.",
		Image = "GaussAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGaussAccoladeGlyph",
		Name = "Gauss Accolade Glyph",
		Type = "Accolade"
	},
	["Gauss Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gauss on a bright background.",
		Image = "GaussGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGaussBright",
		Name = "Gauss Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Gauss Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gauss on a dark background.",
		Image = "GaussGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGaussDark",
		Name = "Gauss Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Gauss in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GaussinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGaussVED",
		Name = "Gauss in Action Glyph",
		Type = "Uncategorized"
	},
	["Gauss Kresnik Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gauss Kresnik.",
		Image = "GaussKresnikGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGaussDeluxe",
		Name = "Gauss Kresnik Glyph",
		Type = "Deluxe"
	},
	["Gauss Mag Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gauss Mag on a bright background.",
		Image = "GaussMagGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGaussAltBright",
		Name = "Gauss Mag Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Gauss Mag Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gauss Mag on a dark background.",
		Image = "GaussMagGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGaussAltDark",
		Name = "Gauss Mag Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Gauss Moto Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gauss Moto.",
		Image = "GaussMotoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGaussDeluxeII",
		Name = "Gauss Moto Glyph",
		Type = "Deluxe"
	},
	["Gauss Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Gauss Prime on a bright background.",
		Image = "GaussPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGaussPrimeBright",
		Name = "Gauss Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Gauss Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Gauss Prime on a dark background.",
		Image = "GaussPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGaussPrimeDark",
		Name = "Gauss Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Gauss Speedway Glyph"] = {
		CodexSecret = true,
		Description = "Your profile, endorsed by Gauss Moto.",
		Image = "GaussSpeedwayGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGaussDeluxeIISupporter",
		Name = "Gauss Speedway Glyph",
		Type = "Uncategorized"
	},
	["GCX 2023 Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate GCX with this Glyph.",
		ExcludeFromCodex = true,
		Image = "GCX2023Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGamingCommunityExpo",
		Name = "GCX 2023 Glyph",
		Type = "Uncategorized"
	},
	["GCX 2024 Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate GCX with this Glyph.",
		Image = "GCX2024Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGamingCommunityExpoTwentyFour",
		Name = "GCX 2024 Glyph",
		Type = "Uncategorized"
	},
	["GCX 2025 Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate GCX with this Glyph.",
		Image = "GCX2025Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImage2025GCX",
		Name = "GCX 2025 Glyph",
		Type = "Uncategorized"
	},
	["Gengzi Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "GengziGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGengzi",
		Name = "Gengzi Glyph",
		Type = "Uncategorized"
	},
	["German Community Discord Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "GermanCommunityDiscordGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGermanCommunityDiscord",
		Name = "German Community Discord Glyph",
		Type = "Creator"
	},
	["Ghoulish Grineer Glyph"] = {
		CodexSecret = false,
		Description = "Sometimes the enslimed dead come back for revenge, Tenno.",
		Image = "GhoulishGrineerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2021Grineer",
		Name = "Ghoulish Grineer Glyph",
		Type = "Seasonal"
	},
	["Ginger Kubrow Varna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GingerKubrowVarnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageKubrowKawaii2",
		Name = "Ginger Kubrow Varna Glyph",
		Type = "Uncategorized"
	},
	["Gingy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "GingyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGingy",
		Name = "Gingy Glyph",
		PromoCode = "Gingy",
		Type = "Creator Promo"
	},
	["Gir8Tacos Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Gir8TacosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGir8Tacos",
		Name = "Gir8Tacos Glyph",
		Type = "Creator"
	},
	["Giving Snake Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "GivingSnakeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageCNY2025SnakeGlyphA",
		Name = "Giving Snake Glyph",
		Type = "Seasonal"
	},
	["Glam Shatterskull Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GlamShatterskullGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGlamShatterskull",
		Name = "Glam Shatterskull Glyph",
		PromoCode = "GlamShatterskull",
		Type = "Creator Promo"
	},
	["GlitchyGirl Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GlitchyGirlGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGlitchyGirl",
		Name = "GlitchyGirl Glyph",
		Type = "Creator"
	},
	["Goblite Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "GobliteGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Conservation/AvatarImageVenusGem",
		Name = "Goblite Glyph",
		Type = "Uncategorized"
	},
	["GogumaGaming Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GogumaGamingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGoguma",
		Name = "GogumaGaming Glyph",
		Type = "Creator"
	},
	["Goku707 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Goku70sevenGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGoku",
		Name = "Goku707 Glyph",
		PromoCode = "Amprov",
		Type = "Creator Promo"
	},
	["Golden Parvos Glyph"] = {
		CodexSecret = true,
		Description = "The gilded symbol of the Corpus Founder.",
		ExcludeFromCodex = true,
		Image = "GoldenParvosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageDeadlockProtocolA",
		Name = "Golden Parvos Glyph",
		Type = "Uncategorized"
	},
	["Goopolla Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "GoopollaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Conservation/AvatarImageEidolonFish",
		Name = "Goopolla Glyph",
		Type = "Uncategorized"
	},
	["GorillaWolfGaming Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GorillaWolfGamingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGorillaWolfGaming",
		Name = "GorillaWolfGaming Glyph",
		Type = "Creator"
	},
	["Grandmother Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "A storyteller at heart, Grandmother's holiday spirit has infested the whole family!",
		ExcludeFromCodex = true,
		Image = "GrandmotherTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/XMas20GrandmaGlyph",
		Name = "Grandmother Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["Grapeskull Naberus Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive Naberus glyph.",
		Image = "GrapeskullNaberusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHalloween2020C",
		Name = "Grapeskull Naberus Glyph",
		Type = "Uncategorized"
	},
	["Greedy Milk Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GreedyMilkGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMemeGreedyMilk",
		Name = "Greedy Milk Glyph",
		Type = "Uncategorized"
	},
	["Grendel Glutt Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Grendel Glutt on a bright background.",
		Image = "GrendelGluttGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrendelAltBright",
		Name = "Grendel Glutt Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Grendel Glutt Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Grendel Glutt on a dark background.",
		Image = "GrendelGluttGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrendelAltDark",
		Name = "Grendel Glutt Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Grendel Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Grendel on a bright background.",
		Image = "GrendelGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrendelBright",
		Name = "Grendel Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Grendel Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Grendel on a dark background.",
		Image = "GrendelGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrendelDark",
		Name = "Grendel Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Grendel in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GrendelinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrendelVED",
		Name = "Grendel in Action Glyph",
		Type = "Uncategorized"
	},
	["Grendel Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Grendel Prime on a bright background.",
		Image = "GrendelPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGrendelPrimeBright",
		Name = "Grendel Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Grendel Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Grendel Prime on a dark background.",
		Image = "GrendelPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGrendelPrimeDark",
		Name = "Grendel Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Grendel Roll Out Glyph"] = {
		CodexSecret = true,
		Description = "Your profile seems to rumble with the sound of Grendel Turbis' treads… or his stomach.",
		Image = "GrendelRollOutGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGrendelDeluxeIISupporter",
		Name = "Grendel Roll Out Glyph",
		Type = "Uncategorized"
	},
	["Grendel Turbis Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Grendel Turbis.",
		Image = "GrendelTurbisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGrendelDeluxeII",
		Name = "Grendel Turbis Glyph",
		Type = "Deluxe"
	},
	["Grey Kubrow Varna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GreyKubrowVarnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageKubrowKawaii1",
		Name = "Grey Kubrow Varna Glyph",
		Type = "Uncategorized"
	},
	["Griddark Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GriddarkGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGriddark",
		Name = "Griddark Glyph",
		Type = "Creator"
	},
	["Grimlocke Prime Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GrimlockePrimeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGrimlockePrime",
		Name = "Grimlocke Prime Glyph",
		Type = "Creator"
	},
	["Grind Hard Squad Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GrindHardSquadGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageGrindHardSquad",
		Name = "Grind Hard Squad Glyph",
		PromoCode = "GrindHardSquad",
		Type = "Creator Promo"
	},
	["Grineer Ballista Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of a Grineer Ballista",
		Image = "GrineerBallistaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerBallista",
		Name = "Grineer Ballista Glyph",
		Type = "Uncategorized"
	},
	["Grineer Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Grineer faction.",
		Image = "GrineerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionGrineer",
		Name = "Grineer Glyph",
		Type = "Uncategorized"
	},
	["Grineer Lancer Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of a Grineer Lancer",
		Image = "GrineerLancerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerLancer",
		Name = "Grineer Lancer Glyph",
		Type = "Uncategorized"
	},
	["Grineer Queens Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GrineerQueensGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGrineerQueensVed",
		Name = "Grineer Queens Glyph",
		Type = "Uncategorized"
	},
	["Grineer Roller Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of a Grineer Roller",
		Image = "GrineerRollerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerRoller",
		Name = "Grineer Roller Glyph",
		Type = "Uncategorized"
	},
	["GuardianCon 2018 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "GuardianCon2018Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/GuardianCon2018Glyph",
		Name = "GuardianCon 2018 Glyph",
		Type = "Uncategorized"
	},
	["Guides Of The Lotus Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "GuidesOfTheLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLotusGuide",
		Name = "Guides Of The Lotus Glyph",
		Type = "Uncategorized"
	},
	["Guiding Rose Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "GuidingRoseGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Login750Glyph",
		Name = "Guiding Rose Glyph",
		Type = "Uncategorized"
	},
	["Guimao Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "GuimaoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/CNY2023RabbitGlyph",
		Name = "Guimao Glyph",
		Type = "Uncategorized"
	},
	["Gyre Automaton Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gyre Automaton on a bright background.",
		Image = "GyreAutomatonGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGyreAltBright",
		Name = "Gyre Automaton Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Gyre Automaton Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gyre Automaton on a dark background.",
		Image = "GyreAutomatonGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGyreAltDark",
		Name = "Gyre Automaton Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Gyre Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gyre on a bright background.",
		Image = "GyreGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGyreBright",
		Name = "Gyre Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Gyre Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gyre on a dark background.",
		Image = "GyreGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGyreDark",
		Name = "Gyre Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Gyre In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "GyreInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGyreInAction",
		Name = "Gyre In Action Glyph",
		Type = "Uncategorized"
	},
	["Gyre Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gyre Prime on a bright background.",
		Image = "GyrePrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGyrePrimeBright",
		Name = "Gyre Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Gyre Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gyre Prime on a dark background.",
		Image = "GyrePrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageGyrePrimeDark",
		Name = "Gyre Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Gyre Vortengeist Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Gyre Vortengeist.",
		Image = "GyreVortengeistGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageGyreDeluxe",
		Name = "Gyre Vortengeist Glyph",
		Type = "Deluxe"
	},
	-- H
	["H3dsh0t Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "H3dsh0tGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorH3dsh0t",
		Name = "H3dsh0t Glyph",
		PromoCode = "H3dsh0t",
		Type = "Creator Promo"
	},
	["HappinessDark Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "HappinessDarkGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHappinessDark",
		Name = "HappinessDark Glyph",
		PromoCode = "HappinessDark",
		Type = "Creator Promo"
	},
	["Harrow Conjuring Glyph"] = {
		CodexSecret = false,
		Description = "What you conjure, Harrow will bind.",
		Image = "HarrowConjuringGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2024HarrowGlyph",
		Name = "Harrow Conjuring Glyph",
		Type = "Seasonal"
	},
	["Harrow Crucis Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Harrow Crucis on a bright background.",
		Image = "HarrowCrucisGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePriestAlt2HelmBright",
		Name = "Harrow Crucis Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Harrow Crucis Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Harrow Crucis on a dark background.",
		Image = "HarrowCrucisGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePriestAlt2HelmDark",
		Name = "Harrow Crucis Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Harrow Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Harrow on a bright background.",
		Image = "HarrowGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePriestBright",
		Name = "Harrow Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Harrow Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Harrow on a dark background.",
		Image = "HarrowGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePriestDark",
		Name = "Harrow Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Harrow in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "HarrowinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHarrowAction",
		Name = "Harrow in Action Glyph",
		Type = "Uncategorized"
	},
	["Harrow Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Harrow Prime on a bright background.",
		Image = "HarrowPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageHarrowPrimeBright",
		Name = "Harrow Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Harrow Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Harrow Prime on a dark background.",
		Image = "HarrowPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageHarrowPrimeDark",
		Name = "Harrow Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Harrow Reliquary Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Harrow Reliquary.",
		ExcludeFromCodex = true,
		Image = "HarrowReliquaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageHarrowDeluxe",
		Name = "Harrow Reliquary Glyph",
		Type = "Deluxe"
	},
	["Harrow Suffragan Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Harrow Suffragan on a bright background.",
		Image = "HarrowSuffraganGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePriestAltHelmBright",
		Name = "Harrow Suffragan Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Harrow Suffragan Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Harrow Suffragan on a dark background.",
		Image = "HarrowSuffraganGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePriestAltHelmDark",
		Name = "Harrow Suffragan Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Hemocyte Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting the fearsome Hemocyte.",
		Image = "HemocyteGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Events/PlagueStarGlyph",
		Name = "Hemocyte Glyph",
		Type = "Event"
	},
	["Hench & Scrap Glyph"] = {
		CodexSecret = true,
		Description = "Hench and Scrap - Official TennoCon Cosplayer Glyph",
		Image = "Hench&ScrapGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHenchAndScrapGlyph",
		Name = "Hench & Scrap Glyph",
		Type = "Creator"
	},
	["Hildryn Accolade Glyph"] = {
		CodexSecret = false,
		Description = "A glyph representing a feat of strength by community artist Kedemel.",
		Image = "HildrynAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageHildrynAccoladeGlyph",
		Name = "Hildryn Accolade Glyph",
		Type = "Accolade"
	},
	["Hildryn Asuron Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hildryn Asuron on a bright background.",
		Image = "HildrynAsuronGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageIronFrameAltBright",
		Name = "Hildryn Asuron Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Hildryn Asuron Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hildryn Asuron on a dark background.",
		Image = "HildrynAsuronGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageIronFrameAltDark",
		Name = "Hildryn Asuron Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Hildryn Einheri Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hildryn Einheri.",
		Image = "HildrynEinheriGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageHildrynDeluxe",
		Name = "Hildryn Einheri Glyph",
		Type = "Deluxe"
	},
	["Hildryn Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hildryn on a bright background.",
		Image = "HildrynGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageIronFrameBright",
		Name = "Hildryn Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Hildryn Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hildryn on a dark background.",
		Image = "HildrynGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageIronFrameDark",
		Name = "Hildryn Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Hildryn Poly Glyph"] = {
		CodexSecret = true,
		Description = "Hildryn Poly Glyph",
		ExcludeFromCodex = true,
		Image = "HildrynPolyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLowPolyHildryn",
		Name = "Hildryn Poly Glyph",
		Type = "Uncategorized"
	},
	["Hildryn Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hildryn Prime on a bright background.",
		Image = "HildrynPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageHildrynPrimeBright",
		Name = "Hildryn Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Hildryn Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hildryn Prime on a dark background.",
		Image = "HildrynPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageHildrynPrimeDark",
		Name = "Hildryn Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Hjemdg Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "HjemdgGlyphGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHjemdgGlyph",
		Name = "Hjemdg Glyph",
		PromoCode = "Hjemdg",
		Type = "Creator Promo"
	},
	["Hoku Props Glyph"] = {
		CodexSecret = true,
		Description = "Hoku Props - Official TennoCon Cosplayer Glyph",
		Image = "HokuPropsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHokuProps",
		Name = "Hoku Props Glyph",
		Type = "Creator"
	},
	["Homi Invocado Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "HomiInvocadoGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHomiInvocado",
		Name = "Homi Invocado Glyph",
		PromoCode = "Homiinvocado",
		Type = "Creator Promo"
	},
	["Hots'Hom Stories Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "HotsHomStoriesGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHotsHomStories",
		Name = "Hots'Hom Stories Glyph",
		PromoCode = "HotsHomStories",
		Type = "Creator Promo"
	},
	["Hunter.47 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "Hunter.47Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHunter",
		Name = "Hunter.47 Glyph",
		Type = "Creator"
	},
	["Hydroid Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid on a bright background.",
		Image = "HydroidGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePirateBright",
		Name = "Hydroid Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Hydroid Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid on a dark background.",
		Image = "HydroidGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePirateDark",
		Name = "Hydroid Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Hydroid Ketos Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid Ketos on a bright background.",
		Image = "HydroidKetosGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePirateKetosBright",
		Name = "Hydroid Ketos Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Hydroid Ketos Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid Ketos on a dark background.",
		Image = "HydroidKetosGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePirateKetosDark",
		Name = "Hydroid Ketos Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Hydroid Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid Prime on a bright background.",
		Image = "HydroidPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageHydroidPrimeBright",
		Name = "Hydroid Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Hydroid Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid Prime on a dark background.",
		Image = "HydroidPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageHydroidPrimeDark",
		Name = "Hydroid Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Hydroid Rakkam Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid Rakkam.",
		ExcludeFromCodex = true,
		Image = "HydroidRakkamGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageHydroidDeluxe",
		Name = "Hydroid Rakkam Glyph",
		Type = "Deluxe"
	},
	["Hydroid Submerged Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "HydroidSubmergedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHydroidFlag",
		Name = "Hydroid Submerged Glyph",
		Type = "Uncategorized"
	},
	["Hydroid Triton Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid Triton on a bright background.",
		Image = "HydroidTritonGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePirateTritonBright",
		Name = "Hydroid Triton Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Hydroid Triton Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Hydroid Triton on a dark background.",
		Image = "HydroidTritonGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImagePirateTritonDark",
		Name = "Hydroid Triton Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Hydroxate Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "HydroxateGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHydroxate",
		Name = "Hydroxate Glyph",
		PromoCode = "Hydroxate",
		Type = "Creator Promo"
	},
	["HynkardSector Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "HynkardSectorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHynkardSector",
		Name = "HynkardSector Glyph",
		Type = "Creator"
	},
	-- I
	["iFlynn Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IflynnGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorIflynn",
		Name = "iFlynn Glyph",
		PromoCode = "iFlynn",
		Type = "Creator Promo"
	},
	["Ikedo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "IkedoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageIkedo",
		Name = "Ikedo Glyph",
		PromoCode = "Ikedo",
		Type = "Creator Promo"
	},
	["In Mah Belly Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "InMahBellyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019GrendelTreat",
		Name = "In Mah Belly Glyph",
		Type = "Seasonal"
	},
	["Inaros Anubis Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros Anubis on a bright background.",
		Image = "InarosAnubisGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSandmanAnubisBright",
		Name = "Inaros Anubis Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Inaros Anubis Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros Anubis on a dark background.",
		Image = "InarosAnubisGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSandmanAnubisDark",
		Name = "Inaros Anubis Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Inaros Canopic Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros Canopic on a bright background.",
		Image = "InarosCanopicGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSandmanCanopicBright",
		Name = "Inaros Canopic Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Inaros Canopic Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros Canopic on a dark background.",
		Image = "InarosCanopicGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSandmanCanopicDark",
		Name = "Inaros Canopic Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Inaros Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros on a bright background.",
		Image = "InarosGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSandmanBright",
		Name = "Inaros Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Inaros Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros on a dark background.",
		Image = "InarosGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSandmanDark",
		Name = "Inaros Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Inaros Halftone Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "InarosHalftoneGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphComicB",
		Name = "Inaros Halftone Glyph",
		Type = "Uncategorized"
	},
	["Inaros Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros Prime on a bright background.",
		Image = "InarosPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageInarosPrimeBright",
		Name = "Inaros Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Inaros Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros Prime on a dark background.",
		Image = "InarosPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageInarosPrimeDark",
		Name = "Inaros Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Inaros Ramses Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Inaros Ramses.",
		Image = "InarosRamsesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageInarosDeluxe",
		Name = "Inaros Ramses Glyph",
		Type = "Deluxe"
	},
	["InexpensiveGamer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "InexpensiveGamerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageInexpensiveGamer",
		Name = "InexpensiveGamer Glyph",
		Type = "Creator"
	},
	["InfernoTheFirelord Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "InfernoTheFireLordGlyph1.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageInfernoTheFirelord",
		Name = "InfernoTheFirelord Glyph",
		PromoCode = "InfernoTheFireLord",
		Type = "Creator Promo"
	},
	["Infestation Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Infestation faction.",
		Image = "InfestationGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionInfested",
		Name = "Infestation Glyph",
		Type = "Uncategorized"
	},
	["Infested Deimos Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Infested Deimos faction.",
		Image = "InfestedDeimosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionDeimos",
		Name = "Infested Deimos Glyph",
		Type = "Uncategorized"
	},
	["Infested Sun Glyph"] = {
		CodexSecret = true,
		Description = "Locked in constant battle, this Infested beast dominates the skies of Deimos during the day.",
		ExcludeFromCodex = true,
		Image = "InfestedSunGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphErisTennocon2020Monster",
		Name = "Infested Sun Glyph",
		Type = "TennoCon"
	},
	["InfoDiversao Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "InfodiversaoGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageInfodiversao",
		Name = "InfoDiversao Glyph",
		PromoCode = "Infodiversao",
		Type = "Creator Promo"
	},
	["InfraredMike Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "InfraredMikeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageInfraredMike",
		Name = "InfraredMike Glyph",
		Type = "Creator"
	},
	["Inktober Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "InktoberGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInktober",
		Name = "Inktober Glyph",
		Type = "Uncategorized"
	},
	["IQ Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IQGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageIQ",
		Name = "IQ Glyph",
		Type = "Creator"
	},
	["Irisillych Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IrisillychGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageIrisillych",
		Name = "Irisillych Glyph",
		Type = "Creator"
	},
	["Ironmouse Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IronmouseGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageIronmouse",
		Name = "Ironmouse Glyph",
		Type = "Creator"
	},
	["Isochronon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IsochrononGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyD",
		Name = "Isochronon Glyph",
		Type = "Uncategorized"
	},
	["ItsJustToe Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ItsJustToeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageToxickToe",
		Name = "ItsJustToe Glyph",
		PromoCode = "ItsJustToe",
		Type = "Creator Promo"
	},
	["Ivara Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara on a bright background.",
		Image = "IvaraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRangerBright",
		Name = "Ivara Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ivara Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara on a dark background.",
		Image = "IvaraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRangerDark",
		Name = "Ivara Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ivara Halftone Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IvaraHalftoneGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphComicD",
		Name = "Ivara Halftone Glyph",
		Type = "Uncategorized"
	},
	["Ivara In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IvaraInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageIvaraAction",
		Name = "Ivara In Action Glyph",
		Type = "Uncategorized"
	},
	["Ivara Loxley Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara Loxley on a bright background.",
		Image = "IvaraLoxleyGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRangerLoxleyBright",
		Name = "Ivara Loxley Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ivara Loxley Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara Loxley on a dark background.",
		Image = "IvaraLoxleyGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRangerLoxleyDark",
		Name = "Ivara Loxley Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ivara Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara Prime on a bright background.",
		Image = "IvaraPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageIvaraPrimeBright",
		Name = "Ivara Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Ivara Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara Prime on a dark background.",
		Image = "IvaraPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageIvaraPrimeDark",
		Name = "Ivara Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Ivara Skathi Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara Skathi.",
		Image = "IvaraSkathiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageIvaraDeluxe",
		Name = "Ivara Skathi Glyph",
		Type = "Deluxe"
	},
	["Ivara Zirastra Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara Zirastra on a bright background.",
		Image = "IvaraZirastraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRangerZirastraBright",
		Name = "Ivara Zirastra Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Ivara Zirastra Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Ivara Zirastra on a dark background.",
		Image = "IvaraZirastraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRangerZirastraDark",
		Name = "Ivara Zirastra Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["IvorysMoon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IvorysMoonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageIvorysMoon",
		Name = "IvorysMoon Glyph",
		Type = "Creator"
	},
	["Iwoply Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "IwoplyGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageIwoply",
		Name = "Iwoply Glyph",
		PromoCode = "Iwoply",
		Type = "Creator Promo"
	},
	["Ixchel Balam Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile featuring Lettie's Fables & Frontiers character. Created by community artist ZliDe.",
		Image = "IxchelBalamGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveLettieDruidGlyph",
		Name = "Ixchel Balam Glyph",
		Type = "Uncategorized"
	},
	-- J
	["J3ubbleboy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "J3ubbleboyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJ3ubbleboy",
		Name = "J3ubbleboy Glyph",
		Type = "Creator"
	},
	["Jack O'Naut Recall Glyph"] = {
		CodexSecret = true,
		Description = "A glyph awarded to those who fought the Jack O'Naut during Recall: Ten-Zero.",
		ExcludeFromCodex = true,
		Image = "JackO'NautRecallGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TenYearAnniversaryWeek4Glyph",
		Name = "Jack O'Naut Recall Glyph",
		Type = "Uncategorized"
	},
	["Jack-O-Lotus Glyph"] = {
		CodexSecret = false,
		Description = "A friend to all Tenno, and a lantern to keep evil at bay.",
		Image = "Jack-O-LotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2021Lotus",
		Name = "Jack-O-Lotus Glyph",
		Type = "Seasonal"
	},
	["Jade Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Anavi_Ivy.",
		Image = "JadeAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageJadeAccoladeGlyph",
		Name = "Jade Accolade Glyph",
		Type = "Accolade"
	},
	["Jade Aureolt Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Jade Aureolt on a bright background.",
		Image = "JadeAureoltGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageJadeAltBright",
		Name = "Jade Aureolt Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Jade Aureolt Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Jade Aureolt on a dark background.",
		Image = "JadeAureoltGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageJadeAltDark",
		Name = "Jade Aureolt Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Jade Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Jade on a bright background.",
		Image = "JadeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageJadeBright",
		Name = "Jade Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Jade Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Jade on a dark background.",
		Image = "JadeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageJadeDark",
		Name = "Jade Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Jade In Action Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "JadeInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageJadeInActionGlyph",
		Name = "Jade In Action Glyph",
		Type = "Uncategorized"
	},
	["Jaemz Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JaemzGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCrazyBikerDude",
		Name = "Jaemz Glyph",
		Type = "Creator"
	},
	["Jahu Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "JahuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemJahuGlyph",
		Name = "Jahu Glyph",
		Type = "Uncategorized"
	},
	["JamieVoiceOver Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "JamieVoiceOverGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJamieVoiceOver",
		Name = "JamieVoiceOver Glyph",
		PromoCode = "JamieVoiceOver",
		Type = "Creator Promo"
	},
	["Jandoncom Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JandoncomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJandoncom",
		Name = "Jandoncom Glyph",
		Type = "Creator"
	},
	["JayNeverwhere Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JayNeverwhereGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJayNeverwhere",
		Name = "JayNeverwhere Glyph",
		Type = "Creator"
	},
	["JessiThrower Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "JessiThrowerGlyph.jpg",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJessiThrower",
		Name = "JessiThrower Glyph",
		PromoCode = "JessiThrower",
		Type = "Creator Promo"
	},
	["Jiachen Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "JiachenGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageYearOfTheDragonGlyph",
		Name = "Jiachen Glyph",
		Type = "Seasonal"
	},
	["Jillian Killian Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Jillian Killian.",
		Image = "JillianKillianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphStickerB",
		Name = "Jillian Killian Glyph",
		Type = "Uncategorized"
	},
	["Jillian Pixel Portrait Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Jillian Killian's portrait.",
		Image = "JillianPixelPortraitGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphPixelPortraitJillian",
		Name = "Jillian Pixel Portrait Glyph",
		Type = "Uncategorized"
	},
	["Jingle Kavat Glyph"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "JingleKavatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphJingleKavat",
		Name = "Jingle Kavat Glyph",
		Type = "Uncategorized"
	},
	["JoeyZero Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JoeyZeroGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJoeyZero",
		Name = "JoeyZero Glyph",
		PromoCode = "JoeyZero",
		Type = "Creator Promo"
	},
	["Jolly Grendel Glyph"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "JollyGrendelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphJollyGrendel",
		Name = "Jolly Grendel Glyph",
		Type = "Uncategorized"
	},
	["Joriale Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "JorialeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJoriale",
		Name = "Joriale Glyph",
		PromoCode = "Joriale",
		Type = "Creator Promo"
	},
	["Juno Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JunoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageElCanalDeRow",
		Name = "Juno Glyph",
		Type = "Creator"
	},
	["JustHailey Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JustHaileyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJustHailey",
		Name = "JustHailey Glyph",
		PromoCode = "JustHailey",
		Type = "Creator Promo"
	},
	["JustOldPrime Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JustOldPrimeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJustOldPrime",
		Name = "JustOldPrime Glyph",
		Type = "Creator"
	},
	["JustPlayBP Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "JustPlayBPGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageJustPlayBP",
		Name = "JustPlayBP Glyph",
		Type = "Creator"
	},
	-- K
	["K0yi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "K0yiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageK0yi",
		Name = "K0yi Glyph",
		Type = "Creator"
	},
	["K1llerBarbie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "K1llerBarbieGlyph.jpg",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKillerBarbie",
		Name = "K1llerBarbie Glyph",
		PromoCode = "K1llerBarbie",
		Type = "Creator Promo"
	},
	["Kahl-175 Community Glyph"] = {
		CodexSecret = true,
		Description = "A community-made fanart Glyph of Kahl-175 for Veilbreaker. Art created by MissMagicka.",
		Image = "Kahl-175CommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/KahlCommunityGlyph",
		Name = "Kahl-175 Community Glyph",
		Type = "Uncategorized"
	},
	["Kahl-175 Tennobaum Glyph"] = {
		CodexSecret = false,
		Description = "Not Queens. Not Vay Hek. Only Tenno and Blue Girl celebrate TennoBaum with Kahl.",
		Image = "Kahl-175TennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Xmas2021GrinoalieGlyph",
		Name = "Kahl-175 Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["kakitaros Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Kakitaros.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKakitaros",
		Name = "kakitaros Glyph",
		PromoCode = "Kakitaros",
		Type = "Creator Promo"
	},
	["Kalon75 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Kalon75Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKalon",
		Name = "Kalon75 Glyph",
		Type = "Creator"
	},
	["Kalymos Cone Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Kavat Kalymos wearing a traffic cone decoration, created by Community artist ibumuc.",
		Image = "KalymosConeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageKalymosConeGlyph",
		Name = "Kalymos Cone Glyph",
		Type = "Uncategorized"
	},
	["Kaoiji Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KaoijiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKaoiji",
		Name = "Kaoiji Glyph",
		Type = "Creator"
	},
	["Kavat Enamel Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KavatEnamelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageKavatEnamel",
		Name = "Kavat Enamel Glyph",
		Type = "Uncategorized"
	},
	["Kaya Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Kaya, the Nova protoframe!",
		Image = "KayaPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelKaya",
		Name = "Kaya Pixel Glyph",
		Type = "Uncategorized"
	},
	["Kela de Thaym Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Kela de Thaym",
		Image = "KeladeThaymGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerKelaDeThaym",
		Name = "Kela de Thaym Glyph",
		Type = "Uncategorized"
	},
	["Kengineer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "TheKengineerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKengineer",
		Name = "Kengineer Glyph",
		PromoCode = "TheKengineer",
		Type = "Creator Promo"
	},
	["KenshinWF Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "KenshinWFGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKenshinWF",
		Name = "KenshinWF Glyph",
		PromoCode = "KenshinWF",
		Type = "Creator Promo"
	},
	["Khora Accolade Glyph"] = {
		CodexSecret = false,
		Description = "A glyph representing a feat of strength by community artist Kedemel.",
		Image = "KhoraAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageKhoraAccoladeGlyph",
		Name = "Khora Accolade Glyph",
		Type = "Accolade"
	},
	["Khora Delphi Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Khora Delphi on a bright background.",
		Image = "KhoraDelphiGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageKhoraAltHelmBright",
		Name = "Khora Delphi Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Khora Delphi Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Khora Delphi on a dark background.",
		Image = "KhoraDelphiGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageKhoraAltHelmDark",
		Name = "Khora Delphi Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Khora Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Khora on a bright background.",
		Image = "KhoraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageKhoraBright",
		Name = "Khora Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Khora Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Khora on a dark background.",
		Image = "KhoraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageKhoraDark",
		Name = "Khora Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Khora In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KhoraInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageKhoraInAction",
		Name = "Khora In Action Glyph",
		Type = "Uncategorized"
	},
	["Khora Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Khora Prime on a bright background.",
		Image = "KhoraPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageKhoraPrimeBright",
		Name = "Khora Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Khora Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Khora Prime on a dark background.",
		Image = "KhoraPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageKhoraPrimeDark",
		Name = "Khora Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Khora Urushu Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Khora Urushu.",
		Image = "KhoraUrushuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageKhoraDeluxe",
		Name = "Khora Urushu Glyph",
		Type = "Deluxe"
	},
	["Khra Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "KhraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemKhraGlyph",
		Name = "Khra Glyph",
		Type = "Uncategorized"
	},
	["Ki'Teer Tribute Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Ki'TeerTributeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBaroIcon",
		Name = "Ki'Teer Tribute Glyph",
		Type = "Baro"
	},
	["King Inaros Glyph"] = {
		CodexSecret = true,
		Description = "Proudly display the Warframe known as the God King.",
		Image = "KingInarosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageInarosMarsGlyph",
		Name = "King Inaros Glyph",
		Type = "Uncategorized"
	},
	["KingGothalion Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KingGothalionGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKingGothalion",
		Name = "KingGothalion Glyph",
		PromoCode = "KingGothalion",
		Type = "Creator Promo"
	},
	["KingKongDonk Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KingKongDonkGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKingKongDonk",
		Name = "KingKongDonk Glyph",
		Type = "Creator"
	},
	["KingWolby Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KingWolbyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKingWolby",
		Name = "KingWolby Glyph",
		Type = "Creator"
	},
	["Kirarahime Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "KirarahimeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKirarahime",
		Name = "Kirarahime Glyph",
		PromoCode = "Kirarahime",
		Type = "Creator Promo"
	},
	["Kirdy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KirdyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKirdy",
		Name = "Kirdy Glyph",
		Type = "Creator"
	},
	["Kiwad Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KiwadGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKiwad",
		Name = "Kiwad Glyph",
		PromoCode = "Kiwad",
		Type = "Creator Promo"
	},
	["Korean Community Discord Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "KoreanCommunityDiscordGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKoreanCommunityDiscord",
		Name = "Korean Community Discord Glyph",
		Type = "Creator"
	},
	["Koumei Dice Glyph"] = {
		CodexSecret = true,
		Description = "Risk it all with this Koumei Dice Glyph.",
		Image = "KoumeiDiceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/KoumeiDiceGlyph",
		Name = "Koumei Dice Glyph",
		Type = "Uncategorized"
	},
	["Koumei Enshoujo Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Koumei Enshoujo.",
		ExcludeFromCodex = true,
		Image = "KoumeiEnshoujoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageKoumeiDeluxe",
		Name = "Koumei Enshoujo Glyph",
		Type = "Deluxe"
	},
	["Koumei Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Koumei on a bright background.",
		Image = "KoumeiGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageKoumeiBright",
		Name = "Koumei Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Koumei Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Koumei on a dark background.",
		Image = "KoumeiGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageKoumeiDark",
		Name = "Koumei Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Koumei Ito Glyph"] = {
		CodexSecret = true,
		Description = "Invoke the weaver of fate.",
		Image = "KoumeiItoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/KoumeiSupporterGlyph",
		Name = "Koumei Ito Glyph",
		Type = "Uncategorized"
	},
	["Koumei Orihime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Koumei Orihime on a bright background.",
		Image = "KoumeiOrihimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageKoumeiAltBright",
		Name = "Koumei Orihime Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Koumei Orihime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Koumei Orihime on a dark background.",
		Image = "KoumeiOrihimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageKoumeiAltDark",
		Name = "Koumei Orihime Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Kr1ptonPlayer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Kry1ptonPlayerGlyphNew.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKr1ptonPlayer",
		Name = "Kr1ptonPlayer Glyph",
		PromoCode = "Kr1ptonPlayer",
		Type = "Creator Promo"
	},
	["KrashOmnis Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KrashOmnisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKrashOmnis",
		Name = "KrashOmnis Glyph",
		Type = "Creator"
	},
	["Kretduy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "KretduyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKretduy",
		Name = "Kretduy Glyph",
		PromoCode = "Kretduy",
		Type = "Creator Promo"
	},
	["Kubrow Enamel Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KubrowEnamelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageKubrowEnamel",
		Name = "Kubrow Enamel Glyph",
		Type = "Uncategorized"
	},
	["Kulam Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KulamGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVitruvianGlyphC",
		Name = "Kulam Glyph",
		Type = "Uncategorized"
	},
	["Kullervo Apostate Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Kullervo Apostate.",
		Image = "KullervoApostateGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageKullervoDeluxe",
		Name = "Kullervo Apostate Glyph",
		Type = "Deluxe"
	},
	["Kullervo Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Kullervo on a bright background.",
		Image = "KullervoGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePaxDuviricusBright",
		Name = "Kullervo Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Kullervo Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Kullervo on a dark background.",
		Image = "KullervoGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePaxDuviricusDark",
		Name = "Kullervo Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Kullervo In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KullervoInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/KullervoActionGlyph",
		Name = "Kullervo In Action Glyph",
		Type = "Uncategorized"
	},
	["Kullervo Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Kullervo Prime on a bright background.",
		Image = "KullervoPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageKullervoPrimeBright",
		Name = "Kullervo Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Kullervo Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Kullervo Prime on a dark background.",
		Image = "KullervoPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageKullervoPrimeDark",
		Name = "Kullervo Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Kullervo Usvah Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Kullervo Usvah on a bright background.",
		Image = "KullervoUsvahGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePaxDuviricusAltBright",
		Name = "Kullervo Usvah Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Kullervo Usvah Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Kullervo Usvah on a dark background.",
		Image = "KullervoUsvahGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImagePaxDuviricusAltDark",
		Name = "Kullervo Usvah Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Kumuda Glyph"] = {
		CodexSecret = true,
		Description = "Show your loyalty to the Lotus with this exclusive glyph.",
		ExcludeFromCodex = true,
		Image = "KumudaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStarterPackLotus",
		Name = "Kumuda Glyph",
		Type = "Uncategorized"
	},
	["Kuria Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KuriaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageOroKitty",
		Name = "Kuria Glyph",
		Type = "Uncategorized"
	},
	["Kuria Idolized Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "KuriaIdolizedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageOroKittyEnamel",
		Name = "Kuria Idolized Glyph",
		Type = "Uncategorized"
	},
	["Kuva Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Kuva faction.",
		Image = "KuvaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionKuva",
		Name = "Kuva Glyph",
		Type = "Uncategorized"
	},
	["kyaii Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "kyaiiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagekyaii",
		Name = "kyaii Glyph",
		Type = "Creator"
	},
	["KyriosYuudai Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "KyriosYuudaiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageKyriosYuudai",
		Name = "KyriosYuudai Glyph",
		Type = "Creator"
	},
	-- L
	["L1fewater Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "L1fewaterGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLifewater",
		Name = "L1fewater Glyph",
		PromoCode = "L1feWater",
		Type = "Creator Promo"
	},
	["Labor of Love Glyph"] = {
		CodexSecret = true,
		Description = "Commemoration of our 2017 Steam award.",
		Image = "LaborofLoveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphLaborAward",
		Name = "Labor of Love Glyph",
		Type = "Uncategorized"
	},
	["LadyNovita Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LadyNovitaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLadyNovita",
		Name = "LadyNovita Glyph",
		PromoCode = "LadyNovita",
		Type = "Creator Promo"
	},
	["LadyTheLaddy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "LadyTheLaddyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLadyTheLaddy",
		Name = "LadyTheLaddy Glyph",
		PromoCode = "LadyTheLaddy",
		Type = "Creator Promo"
	},
	["Last Laugh Ki'Teer Glyph"] = {
		CodexSecret = false,
		Description = "He who laughs last, laughs longest. A glyph for your profile.",
		Image = "LastLaughKi'TeerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageEvilBaroIcon",
		Name = "Last Laugh Ki'Teer Glyph",
		Type = "Baro"
	},
	["LaurieeeLG Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LaurieeeLGGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLaurieeeLG",
		Name = "LaurieeeLG Glyph",
		Type = "Creator"
	},
	["Lavos Cordatus Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lavos Cordatus on a bright background.",
		Image = "LavosCordatusGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLavosAltBright",
		Name = "Lavos Cordatus Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Lavos Cordatus Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lavos Cordatus on a dark background.",
		Image = "LavosCordatusGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLavosAltDark",
		Name = "Lavos Cordatus Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Lavos Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lavos on a bright background.",
		Image = "LavosGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLavosBright",
		Name = "Lavos Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Lavos Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lavos on a dark background.",
		Image = "LavosGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLavosDark",
		Name = "Lavos Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Lavos in Action Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LavosinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLavosAction",
		Name = "Lavos in Action Glyph",
		Type = "Uncategorized"
	},
	["Lavos Khymia Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lavos Khymia.",
		Image = "LavosKhymiaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageLavosDeluxe",
		Name = "Lavos Khymia Glyph",
		Type = "Deluxe"
	},
	["Lavos Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Lavos Prime on a bright background.",
		Image = "LavosPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageLavosPrimeBright",
		Name = "Lavos Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Lavos Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Lavos Prime on a dark background.",
		Image = "LavosPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageLavosPrimeDark",
		Name = "Lavos Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Le Double Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LeDoubleGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLeDouble",
		Name = "Le Double Glyph",
		Type = "Creator"
	},
	["Leamxp Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LeamxpGlyphW26.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLeamxp",
		Name = "Leamxp Glyph",
		Type = "Creator"
	},
	["Legendary ArkonisAelir Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LegendaryArkonisAelirGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLegendaryArkonisAelir",
		Name = "Legendary ArkonisAelir Glyph",
		Type = "Legendary"
	},
	["Legendary Blackdeath Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LegendaryBlackdeathGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLegendaryBlackdeath",
		Name = "Legendary Blackdeath Glyph",
		Type = "Legendary"
	},
	["Legendary Celestics Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LegendaryCelesticsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphLegendaryCelestics",
		Name = "Legendary Celestics Glyph",
		Type = "Legendary"
	},
	["Legendary Elof Glyph"] = {
		CodexSecret = true,
		Description = "Wombat says hi!",
		Image = "LegendaryElofGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLegendaryElof",
		Name = "Legendary Elof Glyph",
		Type = "Legendary"
	},
	["Legendary Elof Glyph II"] = {
		CodexSecret = true,
		Description = "Potoo says hi!",
		Image = "LegendaryElofGlyph2.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLegendaryGlyphElof",
		Name = "Legendary Elof Glyph II",
		PromoCode = "POTOOSAYSHI",
		Type = { "Legendary", "Promo" }
	},
	["Legendary Jqmac Glyph"] = {
		CodexSecret = true,
		Description = "Resilience derived from mastery, bravest among many.",
		Image = "LegendaryJqmacGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLegendaryGlyphJqmac",
		Name = "Legendary Jqmac Glyph",
		Type = "Legendary"
	},
	["Legendary Kiradien Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LegendaryKiradienGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphKiradien",
		Name = "Legendary Kiradien Glyph",
		Type = "Legendary"
	},
	["Legendary LocoCrazy_ Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LocoCrazy_W14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphLocoCrazy",
		Name = "Legendary LocoCrazy_ Glyph",
		Type = "Legendary"
	},
	["Legendary Mattaus Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LegendaryMattausGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMattaus",
		Name = "Legendary Mattaus Glyph",
		Type = "Legendary"
	},
	["Legendary Oculox Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LegendaryOculoxGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLegendaryOculox",
		Name = "Legendary Oculox Glyph",
		Type = "Legendary"
	},
	["Leo Doodling Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "LeoDoodlingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLeoDoodling",
		Name = "Leo Doodling Glyph",
		PromoCode = "LeoDoodling",
		Type = "Creator Promo"
	},
	["LeonelGM Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LeonelGMGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLeonelGM",
		Name = "LeonelGM Glyph",
		Type = "Creator"
	},
	["Lettie Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Carl Tabora.",
		Image = "LettieAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLettieAccoladeGlyph",
		Name = "Lettie Accolade Glyph",
		Type = "Accolade"
	},
	["Lettie Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Lettie, the Trinity protoframe!",
		Image = "LettiePixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelLettie",
		Name = "Lettie Pixel Glyph",
		Type = "Uncategorized"
	},
	["LeyzarGamingViews Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LeyzarViewGamingGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLeyzarViewGaming",
		Name = "LeyzarGamingViews Glyph",
		PromoCode = "LeyzarGamingViews",
		Type = "Creator Promo"
	},
	["LifeOfRio Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LifeOfRioGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLifeOfRio",
		Name = "LifeOfRio Glyph",
		Type = "Creator"
	},
	["Light_micke Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Light_mickeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLightmicke",
		Name = "Light_micke Glyph",
		PromoCode = "LightMicke",
		Type = "Creator Promo"
	},
	["Lightning Cosplay Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LightningCosplayGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLightningCosplay",
		Name = "Lightning Cosplay Glyph",
		Type = "Creator"
	},
	["LIL Lexi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LilLexiGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLilLexi",
		Name = "LIL Lexi Glyph",
		PromoCode = "LilLexi",
		Type = "Creator Promo"
	},
	["Lillian Killian Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lillian Killian.",
		Image = "LillianKillianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphStickerC",
		Name = "Lillian Killian Glyph",
		Type = "Uncategorized"
	},
	["Lillian Pixel Portrait Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Lillian Killian's portrait.",
		Image = "LillianPixelPortraitGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphPixelPortraitLillian",
		Name = "Lillian Pixel Portrait Glyph",
		Type = "Uncategorized"
	},
	["Limbo Accolade Glyph"] = {
		CodexSecret = false,
		Description = "A glyph representing a feat of strength by community artist Kedemel.",
		Image = "LimboAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboAccoladeGlyph",
		Name = "Limbo Accolade Glyph",
		Type = "Accolade"
	},
	["Limbo Aristeas Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo Aristeas on a bright background.",
		Image = "LimboAristeasGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboAristeasBright",
		Name = "Limbo Aristeas Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Limbo Aristeas Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo Aristeas on a dark background.",
		Image = "LimboAristeasGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboAristeasDark",
		Name = "Limbo Aristeas Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Limbo Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo on a bright background.",
		Image = "LimboGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboBright",
		Name = "Limbo Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Limbo Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo on a dark background.",
		Image = "LimboGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboDark",
		Name = "Limbo Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Limbo Limina Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo Limina.",
		Image = "LimboLiminaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboDeluxe",
		Name = "Limbo Limina Glyph",
		Type = "Deluxe"
	},
	["Limbo Magrite Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo Magrite on a bright background.",
		Image = "LimboMagriteGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGraeaeLimboBright",
		Name = "Limbo Magrite Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Limbo Magrite Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo Magrite on a dark background.",
		Image = "LimboMagriteGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGraeaeLimboDark",
		Name = "Limbo Magrite Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Limbo Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo Prime on a bright background.",
		Image = "LimboPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboPrimeBright",
		Name = "Limbo Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Limbo Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Limbo Prime on a dark background.",
		Image = "LimboPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLimboPrimeDark",
		Name = "Limbo Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["LittleNavi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LittleNaviGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLittleNavi",
		Name = "LittleNavi Glyph",
		Type = "Creator"
	},
	["Lluull Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LluulLGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLluull",
		Name = "Lluull Glyph",
		Type = "Creator"
	},
	["Lohk Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "LohkGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemLohkGlyph",
		Name = "Lohk Glyph",
		Type = "Uncategorized"
	},
	["Lok King Macho Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LokKingMachoGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLokKingMacho",
		Name = "Lok King Macho Glyph",
		PromoCode = "Macho",
		Type = "Creator Promo"
	},
	["Lokenplays Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LokenPlaysGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorLokenPlays",
		Name = "Lokenplays Glyph",
		Type = "Uncategorized"
	},
	["Loki Enigma Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Enigma on a bright background.",
		Image = "LokiEnigmaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiEnigmaBright",
		Name = "Loki Enigma Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Loki Enigma Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Enigma on a dark background.",
		Image = "LokiEnigmaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiEnigmaDark",
		Name = "Loki Enigma Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Loki Essence Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Essence on a bright background.",
		Image = "LokiEssenceGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiEssenceBright",
		Name = "Loki Essence Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Loki Essence Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Essence on a dark background.",
		Image = "LokiEssenceGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiEssenceDark",
		Name = "Loki Essence Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Loki Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Loki Warframe.",
		Image = "LokiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem8",
		Name = "Loki Glyph",
		Type = "Uncategorized"
	},
	["Loki Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki on a bright background.",
		Image = "LokiGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiBright",
		Name = "Loki Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Loki Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki on a dark background.",
		Image = "LokiGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiDark",
		Name = "Loki Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Loki in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LokiinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLokiAction",
		Name = "Loki in Action Glyph",
		Type = "Uncategorized"
	},
	["Loki Knave Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Knave.",
		Image = "LokiKnaveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiDeluxe",
		Name = "Loki Knave Glyph",
		Type = "Deluxe"
	},
	["Loki Noggle Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LokiNoggleGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLokiChibi",
		Name = "Loki Noggle Glyph",
		Type = "Uncategorized"
	},
	["Loki Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Prime on a bright background.",
		Image = "LokiPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiPrimeBright",
		Name = "Loki Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Loki Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Prime on a dark background.",
		Image = "LokiPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiPrimeDark",
		Name = "Loki Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Loki Swindle Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Swindle on a bright background.",
		Image = "LokiSwindleGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiSwindleBright",
		Name = "Loki Swindle Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Loki Swindle Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Loki Swindle on a dark background.",
		Image = "LokiSwindleGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLokiSwindleDark",
		Name = "Loki Swindle Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Lord Alan V Glyph"] = {
		CodexSecret = true,
		Description = "What does the V stand for? Nobody knows.\r\n\r\nFrom an ill-fated Fables & Frontiers adventure.",
		Image = "LordAlanVGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveLordAlanVGlyph",
		Name = "Lord Alan V Glyph",
		Type = "Uncategorized"
	},
	["Lord Reyland Kingsacre Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile featuring Quincy's Fables & Frontiers character. Created by community artist ZliDe.",
		Image = "LordReylandKingsacreGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveQuincyRangerGlyph",
		Name = "Lord Reyland Kingsacre Glyph",
		Type = "Uncategorized"
	},
	["LordSaliak Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LordSaliakGlyphW25.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLordSaliak",
		Name = "LordSaliak Glyph",
		Type = "Creator"
	},
	["LordSchaby21 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LordschabyGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLordschaby",
		Name = "LordSchaby21 Glyph",
		Type = "Creator"
	},
	["Lotus Balance Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LotusBalanceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyA",
		Name = "Lotus Balance Glyph",
		Type = "Uncategorized"
	},
	["Lotus Change of Plans Glyph"] = {
		CodexSecret = true,
		Description = "Change of plans, Tenno! Created by Community artist ibumuc.",
		Image = "LotusChangeofPlansGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLotusChangeOfPlansGlyph",
		Name = "Lotus Change of Plans Glyph",
		Type = "Uncategorized"
	},
	["Lotus Mended Glyph"] = {
		CodexSecret = false,
		Description = "A designer glyph depicting Lotus Amaga.",
		Image = "LotusMendedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageLotusDeluxe",
		Name = "Lotus Mended Glyph",
		Type = "Uncategorized"
	},
	["Lotus Noggle Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LotusNoggleGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLotusKawaii",
		Name = "Lotus Noggle Glyph",
		Type = "Uncategorized"
	},
	["Lotus Symbol Glyph"] = {
		CodexSecret = true,
		Description = "The symbol of the Lotus",
		ExcludeFromCodex = true,
		Image = "LotusSymbolGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDefault",
		Name = "Lotus Symbol Glyph",
		Type = "Uncategorized"
	},
	["Lua Nights Glyph"] = {
		CodexSecret = false,
		Description = "A haunting Glyph for your profile.",
		Image = "LuaNightsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2023LuaNights",
		Name = "Lua Nights Glyph",
		Type = "Seasonal"
	},
	["Luality Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LualityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLuality",
		Name = "Luality Glyph",
		Type = "Creator"
	},
	["LucianPlaysAllDay Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "LucianPlaysAllDayGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLucianPlaysAllDay",
		Name = "LucianPlaysAllDay Glyph",
		PromoCode = "LucianPlaysAllDay",
		Type = "Creator Promo"
	},
	["LuckyGoblin Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LuckyGoblin.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLuckyGoblin",
		Name = "LuckyGoblin Glyph",
		PromoCode = "LuckyGoblin",
		Type = "Creator Promo"
	},
	["Lunskee Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LunskeeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorLunskee",
		Name = "Lunskee Glyph",
		Type = "Uncategorized"
	},
	["Lustrous Major Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "LustrousMajorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Login950Glyph",
		Name = "Lustrous Major Glyph",
		Type = "Uncategorized"
	},
	["Lynxaria Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "LynxariaGlyphW12.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageLynxaria",
		Name = "Lynxaria Glyph",
		PromoCode = "LynxAria",
		Type = "Creator Promo"
	},
	["Lyon Allard Mistletoe Community Glyph"] = {
		CodexSecret = true,
		Description = "A glyph featuring Lyon Allard and a Mistletoe. Art by EleanorGrootch.",
		Image = "LyonAllardMistletoeCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLyonAllardMistletoeGlyph",
		Name = "Lyon Allard Mistletoe Community Glyph",
		Type = "Uncategorized"
	},
	-- M
	["M C I K Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MCIKGlyphW3.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMCIK",
		Name = "M C I K Glyph",
		Type = "Creator"
	},
	["M.I.T.MIMIC Glyph"] = {
		CodexSecret = true,
		Description = "We're sure it's a normal glyph…\r\n\r\nFrom an ill-fated Fables & Frontiers adventure.",
		Image = "M.I.T.MIMICGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveMitMimicGlyph",
		Name = "M.I.T.MIMIC Glyph",
		Type = "Uncategorized"
	},
	["Mactics Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Mactics.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMactics",
		Name = "Mactics Glyph",
		PromoCode = "Mactics",
		Type = "Creator Promo"
	},
	["MadFury Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "DobraTVGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageHypercaptai",
		Name = "MadFury Glyph",
		PromoCode = "MadFury",
		Type = "Creator Promo"
	},
	["Mag Coil Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag Coil on a bright background.",
		Image = "MagCoilGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagCoilBright",
		Name = "Mag Coil Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mag Coil Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag Coil on a dark background.",
		Image = "MagCoilGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagCoilDark",
		Name = "Mag Coil Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mag Gauss Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag Gauss on a bright background.",
		Image = "MagGaussGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagGaussBright",
		Name = "Mag Gauss Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mag Gauss Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag Gauss on a dark background.",
		Image = "MagGaussGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagGaussDark",
		Name = "Mag Gauss Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mag Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Mag Warframe.",
		Image = "MagGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem5",
		Name = "Mag Glyph",
		Type = "Uncategorized"
	},
	["Mag Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag on a bright background.",
		Image = "MagGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagBright",
		Name = "Mag Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mag Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag on a dark background.",
		Image = "MagGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagDark",
		Name = "Mag Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mag in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MaginActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageMagAction",
		Name = "Mag in Action Glyph",
		Type = "Uncategorized"
	},
	["Mag Noggle Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MagNoggleGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageMagChibi",
		Name = "Mag Noggle Glyph",
		Type = "Uncategorized"
	},
	["Mag Pneuma Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag Pneuma.",
		Image = "MagPneumaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagDeluxe",
		Name = "Mag Pneuma Glyph",
		Type = "Deluxe"
	},
	["Mag Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag Prime on a bright background.",
		Image = "MagPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagPrimeBright",
		Name = "Mag Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Mag Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mag Prime on a dark background.",
		Image = "MagPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMagPrimeDark",
		Name = "Mag Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Maggot Prime Tennobaum Glyph"] = {
		CodexSecret = false,
		Description = "Maggot's little mouth was drawn up like a bow, and his infested charm even spread through the snow.",
		Image = "MaggotPrimeTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Xmas2021MaggotGlyph",
		Name = "Maggot Prime Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["MakariMorph Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MakarimorphGlyphW6.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMakarimorph",
		Name = "MakariMorph Glyph",
		PromoCode = "Makarimorph",
		Type = "Creator Promo"
	},
	["Make-A-Wish Eli Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "Make-A-WishEliGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMAWEli",
		Name = "Make-A-Wish Eli Glyph",
		Type = "Legendary"
	},
	["Man In The Wall Community Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting the smile of the Man in the Wall, designed by death_ma666ots.",
		Image = "ManInTheWallCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageManInTheWallCommunity",
		Name = "Man In The Wall Community Glyph",
		Type = "Uncategorized"
	},
	["Maomix Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MaoMixGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMaomix",
		Name = "Maomix Glyph",
		PromoCode = "MaoMix",
		Type = "Creator Promo"
	},
	["MarcoMeatball Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MarcoMeatballGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMarcoMeatball",
		Name = "MarcoMeatball Glyph",
		PromoCode = "MarcoMeatball",
		Type = "Creator Promo"
	},
	["Marie Leroux Mistletoe Community Glyph"] = {
		CodexSecret = true,
		Description = "A glyph featuring Marie Leroux and a Mistletoe. Art by EleanorGrootch.",
		Image = "MarieLerouxMistletoeCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageMarieLerouxMistletoeGlyph",
		Name = "Marie Leroux Mistletoe Community Glyph",
		Type = "Uncategorized"
	},
	["Maroo Halftone Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MarooHalftoneGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphComicE",
		Name = "Maroo Halftone Glyph",
		Type = "Uncategorized"
	},
	["MC Monkeys Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MCMonkeysGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMCMonkeys",
		Name = "MC Monkeys Glyph",
		PromoCode = "MCMonkeys",
		Type = "Creator Promo"
	},
	["MCGamerCZ Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MCGamerCZGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMCGamerCZ",
		Name = "MCGamerCZ Glyph",
		PromoCode = "MCGamerCZ",
		Type = "Creator Promo"
	},
	["Mecore Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MeCoreGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMeCore",
		Name = "Mecore Glyph",
		PromoCode = "MeCore",
		Type = "Creator Promo"
	},
	["MedusaCaptures Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MedusaCapturesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMedusaCaptures",
		Name = "MedusaCaptures Glyph",
		PromoCode = "MedusaCaptures",
		Type = "Creator Promo"
	},
	["Meme Sage Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MemeSageGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMemeSage",
		Name = "Meme Sage Glyph",
		Type = "Creator"
	},
	["Mesa Fixated Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MesaFixatedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageMesaEnamel",
		Name = "Mesa Fixated Glyph",
		Type = "Uncategorized"
	},
	["Mesa Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa on a bright background.",
		Image = "MesaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGunslingerBright",
		Name = "Mesa Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mesa Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa on a dark background.",
		Image = "MesaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGunslingerDark",
		Name = "Mesa Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mesa Heirloom Glyph"] = {
		CodexSecret = true,
		Description = "These guns don't miss.",
		Image = "MesaHeirloomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/HeirloomMesaGlyph",
		Name = "Mesa Heirloom Glyph",
		Type = "Uncategorized"
	},
	["Mesa High Noon Glyph"] = {
		CodexSecret = true,
		Description = "A bright and sunny Glyph featuring Mesa.",
		ExcludeFromCodex = true,
		Image = "MesaHighNoonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/MesaHighNoonGlyph",
		Name = "Mesa High Noon Glyph",
		Type = "Uncategorized"
	},
	["Mesa Longhorn Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa Longhorn on a bright background.",
		Image = "MesaLonghornGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGunslingerAltBright",
		Name = "Mesa Longhorn Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mesa Longhorn Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa Longhorn on a dark background.",
		Image = "MesaLonghornGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGunslingerAltDark",
		Name = "Mesa Longhorn Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mesa Okina Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MesaOkinaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Sony/AvatarImageOkinaGlyph",
		Name = "Mesa Okina Glyph",
		Type = "Uncategorized"
	},
	["Mesa Ovis Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa Ovis on a bright background.",
		Image = "MesaOvisGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMesaCortesBright",
		Name = "Mesa Ovis Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mesa Ovis Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa Ovis on a dark background.",
		Image = "MesaOvisGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMesaCortesDark",
		Name = "Mesa Ovis Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mesa Presidio Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa Presidio.",
		Image = "MesaPresidioGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGunslingerDeluxe",
		Name = "Mesa Presidio Glyph",
		Type = "Deluxe"
	},
	["Mesa Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Mesa Prime on a bright background.",
		Image = "MesaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMesaPrimeBright",
		Name = "Mesa Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Mesa Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Mesa Prime on a dark background.",
		Image = "MesaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMesaPrimeDark",
		Name = "Mesa Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Mesa Projectilyst Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mesa Projectilyst.",
		Image = "MesaProjectilystGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageMesaDeluxeB",
		Name = "Mesa Projectilyst Glyph",
		Type = "Uncategorized"
	},
	["Mesa X Glyph"] = {
		CodexSecret = true,
		Description = "A prize-winning glyph, designed by LocoCrazy.",
		Image = "MesaXGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTennogenLocoCrazy",
		Name = "Mesa X Glyph",
		Type = "TennoGen"
	},
	["MGLBlaze Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "MGLBlazeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMGLblaze",
		Name = "MGLBlaze Glyph",
		Type = "Creator"
	},
	["MHBlacky Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MHBlackyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMHBlacky",
		Name = "MHBlacky Glyph",
		PromoCode = "MHBlacky",
		Type = "Creator Promo"
	},
	["Miabyte Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SuperxinvaderGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSuperxinvader",
		Name = "Miabyte Glyph",
		Type = "Creator"
	},
	["Michel Postma Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MichelPostmaGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTheNextLevel",
		Name = "Michel Postma Glyph",
		PromoCode = "MichelPostma",
		Type = "Creator Promo"
	},
	["MikeTheBard Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MikeTheBardGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTVSBOH",
		Name = "MikeTheBard Glyph",
		PromoCode = "MikeTheBard",
		Type = "Creator Promo"
	},
	["Minerva Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Minerva, the Saryn protoframe!",
		Image = "MinervaPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelMinerva",
		Name = "Minerva Pixel Glyph",
		Type = "Uncategorized"
	},
	["Mirage Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Anavi_Ivy.",
		Image = "MirageAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageMirageAccoladeGlyph",
		Name = "Mirage Accolade Glyph",
		Type = "Accolade"
	},
	["Mirage Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage on a bright background.",
		Image = "MirageGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMirageBright",
		Name = "Mirage Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mirage Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage on a dark background.",
		Image = "MirageGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMirageDark",
		Name = "Mirage Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mirage Harlequin Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage Harlequin on a bright background.",
		Image = "MirageHarlequinGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMirageHarlequinBright",
		Name = "Mirage Harlequin Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mirage Harlequin Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage Harlequin on a dark background.",
		Image = "MirageHarlequinGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMirageHarlequinDark",
		Name = "Mirage Harlequin Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mirage In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MirageInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMirageInAction",
		Name = "Mirage In Action Glyph",
		Type = "Uncategorized"
	},
	["Mirage Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MirageMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedMirage",
		Name = "Mirage Mashed Glyph",
		Type = "Uncategorized"
	},
	["Mirage Oneiro Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage Oneiro.",
		Image = "MirageOneiroGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMirageDeluxe",
		Name = "Mirage Oneiro Glyph",
		Type = "Deluxe"
	},
	["Mirage Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Mirage Prime on a bright background.",
		Image = "MiragePrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMiragePrimeBright",
		Name = "Mirage Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Mirage Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage Prime on a dark background.",
		Image = "MiragePrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMiragePrimeDark",
		Name = "Mirage Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Mirage Trivelin Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage Trivelin on a bright background.",
		Image = "MirageTrivelinGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTravelinMirageBright",
		Name = "Mirage Trivelin Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Mirage Trivelin Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Mirage Trivelin on a dark background.",
		Image = "MirageTrivelinGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTravelinMirageDark",
		Name = "Mirage Trivelin Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Mischka Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MischkaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMischka",
		Name = "Mischka Glyph",
		PromoCode = "Mischka",
		Type = "Creator Promo"
	},
	["MissFwuffy Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MissFwuffyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMissFwuffy",
		Name = "MissFwuffy Glyph",
		PromoCode = "MissFwuffy",
		Type = "Creator Promo"
	},
	["MisterGamer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "TennoForeverGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTennoForever",
		Name = "MisterGamer Glyph",
		PromoCode = "MisterGamer",
		Type = "Creator Promo"
	},
	["MjikThize Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MjikThizeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMjikThize",
		Name = "MjikThize Glyph",
		PromoCode = "MjikThize",
		Type = "Creator Promo"
	},
	["MK3Gaming Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MK3GamingGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMK3Gaming",
		Name = "MK3Gaming Glyph",
		Type = "Creator"
	},
	["Moa Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of a Corpus MOA",
		Image = "MoaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCorpusMoa",
		Name = "Moa Glyph",
		Type = "Uncategorized"
	},
	["MOA Tennobaum Glyph"] = {
		CodexSecret = false,
		Description = "All through the system, the MOAs appear. They bring their masters some holiday cheer.",
		Image = "MOATennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Xmas2021MoaGlyph",
		Name = "MOA Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["Mogamu Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MogamuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorMogamu",
		Name = "Mogamu Glyph",
		PromoCode = "Mogamu",
		Type = "Creator Promo"
	},
	["Monotone Ember Glyph"] = {
		CodexSecret = true,
		Description = "Showcase a Warframe with a pop of color.",
		Image = "MonotoneEmberGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBadgeEmber",
		Name = "Monotone Ember Glyph",
		Type = "Uncategorized"
	},
	["Monotone Kullervo Glyph"] = {
		CodexSecret = true,
		Description = "Showcase a Warframe with a pop of color.",
		Image = "MonotoneKullervoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBadgeKulervo",
		Name = "Monotone Kullervo Glyph",
		Type = "Uncategorized"
	},
	["Monotone Mesa Glyph"] = {
		CodexSecret = true,
		Description = "Showcase a Warframe with a pop of color.",
		Image = "MonotoneMesaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBadgeMesa",
		Name = "Monotone Mesa Glyph",
		Type = "Uncategorized"
	},
	["Monotone Octavia Glyph"] = {
		CodexSecret = true,
		Description = "Showcase a Warframe with a pop of color.",
		Image = "MonotoneOctaviaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBadgeOctavia",
		Name = "Monotone Octavia Glyph",
		Type = "Uncategorized"
	},
	["Monotone Rhino Glyph"] = {
		CodexSecret = true,
		Description = "Showcase a Warframe with a pop of color.",
		Image = "MonotoneRhinoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBadgeRhino",
		Name = "Monotone Rhino Glyph",
		Type = "Uncategorized"
	},
	["Monotone Styanax Glyph"] = {
		CodexSecret = true,
		Description = "Showcase a Warframe with a pop of color.",
		Image = "MonotoneStyanaxGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBadgeStynax",
		Name = "Monotone Styanax Glyph",
		Type = "Uncategorized"
	},
	["Monotone Xaku Glyph"] = {
		CodexSecret = true,
		Description = "Showcase a Warframe with a pop of color.",
		Image = "MonotoneXakuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBadgeXaku",
		Name = "Monotone Xaku Glyph",
		Type = "Uncategorized"
	},
	["Mooha Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MoohaGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMooha",
		Name = "Mooha Glyph",
		Type = "Creator"
	},
	["Moon and Sun Glyph"] = {
		CodexSecret = true,
		Description = "A prize-winning glyph, designed by NaturallySelected.",
		Image = "MoonandSunGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTennogenEpsilon",
		Name = "Moon and Sun Glyph",
		Type = "TennoGen"
	},
	["Moon Crest Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MoonCrestGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyI",
		Name = "Moon Crest Glyph",
		Type = "Uncategorized"
	},
	["More for Mummy Glyph"] = {
		CodexSecret = false,
		Description = "A haunting Glyph for your profile.",
		Image = "MoreforMummyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageChillingGlyphFour",
		Name = "More for Mummy Glyph",
		Type = "Seasonal"
	},
	["Morohime Ichigeki Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile featuring Aoi's Fables & Frontiers character. Created by community artist ZliDe.",
		Image = "MorohimeIchigekiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveAoiBarbarianGlyph",
		Name = "Morohime Ichigeki Glyph",
		Type = "Uncategorized"
	},
	["Mother Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "She’s making a list of Bounties and checking it twice.",
		ExcludeFromCodex = true,
		Image = "MotherTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/XMas20MotherGlyph",
		Name = "Mother Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["Movember Baruuk Community Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A Movember Glyph in full color, created by Community artist UpsideDownSmore.",
		Image = "MovemberBaruukCommunityGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMovemberBaruukBright",
		Name = "Movember Baruuk Community Glyph - Bright",
		Type = { "Movember", "Seasonal" }
	},
	["Movember Baruuk Community Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A Movember Glyph in black and white, created by Community artist UpsideDownSmore.",
		Image = "MovemberBaruukCommunityGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMovemberBaruukBW",
		Name = "Movember Baruuk Community Glyph - Dark",
		Type = { "Movember", "Seasonal" }
	},
	["Movember Glyph"] = {
		CodexSecret = true,
		Description = "Movember Glyph by RetroAlchemist.",
		Image = "MovemberGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageMovember",
		Name = "Movember Glyph",
		Type = { "Movember", "Seasonal" }
	},
	["Mozetas Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MozetasGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMozetas",
		Name = "Mozetas Glyph",
		Type = "Creator"
	},
	["MrMorgenstern Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MrMorgensternW10.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMrMorgenstern",
		Name = "MrMorgenstern Glyph",
		Type = "Creator"
	},
	["MrRoadBlock_ Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "MrRoadBlockGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMrRoadBlock",
		Name = "MrRoadBlock_ Glyph",
		PromoCode = "MrRoadBlock",
		Type = "Creator Promo"
	},
	["MrSteelWar Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MrSteelWarGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMrSteelWar",
		Name = "MrSteelWar Glyph",
		PromoCode = "MrSteelWar",
		Type = "Creator Promo"
	},
	["MrWarframeGuy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MrWarframeGuyGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMrWarframeGuy",
		Name = "MrWarframeGuy Glyph",
		PromoCode = "MrWarframeGuy",
		Type = "Creator Promo"
	},
	["Mummified Loid Glyph"] = {
		CodexSecret = false,
		Description = "Daughter has turned Mother's loyal servant into a mummy this year.",
		Image = "MummifiedLoidGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2021Loid",
		Name = "Mummified Loid Glyph",
		Type = "Seasonal"
	},
	["Murmur Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Murmur faction.",
		Image = "MurmurGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionMurmur",
		Name = "Murmur Glyph",
		Type = "Uncategorized"
	},
	["MuSingTian Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MuSingTianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMuSingTian",
		Name = "MuSingTian Glyph",
		PromoCode = "MuSingTian",
		Type = "Creator Promo"
	},
	["Mylah Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MylahGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageMylah",
		Name = "Mylah Glyph",
		Type = "Creator"
	},
	["Mythic Balance Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "MythicBalanceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyG",
		Name = "Mythic Balance Glyph",
		Type = "Uncategorized"
	},
	-- N
	["N00blshowtek Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "N00blShowtekGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorN00blShowtek",
		Name = "N00blshowtek Glyph",
		PromoCode = "N00blShowtek",
		Type = "Creator Promo"
	},
	["Narin Baridegi Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Narin Baridegi on a bright background.",
		Image = "NarinBaridegiGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNarinAltBright",
		Name = "Narin Baridegi Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Narin Baridegi Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Narin Baridegi on a dark background.",
		Image = "NarinBaridegiGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNarinAltDark",
		Name = "Narin Baridegi Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Narin Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Narin on a bright background.",
		Image = "NarinGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNarinBright",
		Name = "Narin Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Narin Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Narin on a dark background.",
		Image = "NarinGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNarinDark",
		Name = "Narin Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Narmer Eye Glyph"] = {
		CodexSecret = false,
		Description = "Embrace authority with this symbol of Ballas' twisted Narmer plan.",
		ExcludeFromCodex = true,
		Image = "NarmerEyeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/NarmerEyeGlyph",
		Name = "Narmer Eye Glyph",
		Type = "Uncategorized"
	},
	["Nava Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NavaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphStarterPackA",
		Name = "Nava Glyph",
		Type = "Uncategorized"
	},
	["Neavo_0 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NeavoGlyphW12.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNeavo",
		Name = "Neavo_0 Glyph",
		Type = "Creator"
	},
	["Necraloid Glyph"] = {
		CodexSecret = true,
		Description = "Are you as wormed as the others?",
		ExcludeFromCodex = true,
		Image = "NecraloidGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TwitchNecraloidGlyph",
		Name = "Necraloid Glyph",
		Type = "Uncategorized"
	},
	["Necraloid Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "Unfortunately, the Island of Misfit Cephalons was full this cycle.",
		ExcludeFromCodex = true,
		Image = "NecraloidTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/XMas20OtakGlyph",
		Name = "Necraloid Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["Nef Anyo Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Nef Anyo",
		Image = "NefAnyoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCorpusNefAnyo",
		Name = "Nef Anyo Glyph",
		Type = "Uncategorized"
	},
	["Nef Anyo Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting Nef Anyo from the Mashed Warframe music video.",
		Image = "NefAnyoMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedNefAnyo",
		Name = "Nef Anyo Mashed Glyph",
		Type = "Uncategorized"
	},
	["Nekrokrim Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NekrokrimGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNekrokrim",
		Name = "Nekrokrim Glyph",
		Type = "Creator"
	},
	["Nekros Day of the Dead Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NekrosDayoftheDeadGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNekrosCalaca",
		Name = "Nekros Day of the Dead Glyph",
		Type = "Uncategorized"
	},
	["Nekros Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros on a bright background.",
		Image = "NekrosGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosBright",
		Name = "Nekros Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nekros Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros on a dark background.",
		Image = "NekrosGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosDark",
		Name = "Nekros Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nekros in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NekrosinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNekrosAction",
		Name = "Nekros in Action Glyph",
		Type = "Uncategorized"
	},
	["Nekros Irkalla Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros Irkalla.",
		Image = "NekrosIrkallaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosDeluxe",
		Name = "Nekros Irkalla Glyph",
		Type = "Deluxe"
	},
	["Nekros Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros Prime on a bright background.",
		Image = "NekrosPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosPrimeBright",
		Name = "Nekros Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Nekros Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros Prime on a dark background.",
		Image = "NekrosPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosPrimeDark",
		Name = "Nekros Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Nekros Raknis Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros Raknis on a bright background.",
		Image = "NekrosRaknisGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosAraknidBright",
		Name = "Nekros Raknis Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nekros Raknis Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros Raknis on a dark background.",
		Image = "NekrosRaknisGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosAraknidDark",
		Name = "Nekros Raknis Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nekros Shroud Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros Shroud on a bright background.",
		Image = "NekrosShroudGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosShroudBright",
		Name = "Nekros Shroud Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nekros Shroud Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nekros Shroud on a dark background.",
		Image = "NekrosShroudGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNekrosShroudDark",
		Name = "Nekros Shroud Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nelosart Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NelosartGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNelosart",
		Name = "Nelosart Glyph",
		Type = "Creator"
	},
	["Neolyst Natah Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Neolyst Natah for your profile, almost forgotten. Like a dream.",
		Image = "NeolystNatahGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/BabyNatahGlyph",
		Name = "Neolyst Natah Glyph",
		Type = "Uncategorized"
	},
	["NeoNess007 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NeoNessGlyphW5.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNeoNess",
		Name = "NeoNess007 Glyph",
		Type = "Creator"
	},
	["Netra Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "NetraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemNetraGlyph",
		Name = "Netra Glyph",
		Type = "Uncategorized"
	},
	["New Loka Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the New Loka",
		Image = "NewLokaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSyndicateNL",
		Name = "New Loka Glyph",
		Type = "Uncategorized"
	},
	["Nezha Circa Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha Circa on a bright background.",
		Image = "NezhaCircaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaAltBright",
		Name = "Nezha Circa Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nezha Circa Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha Circa on a dark background.",
		Image = "NezhaCircaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaAltDark",
		Name = "Nezha Circa Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nezha Empyrean Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha Empyrean.",
		Image = "NezhaEmpyreanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaDeluxe",
		Name = "Nezha Empyrean Glyph",
		Type = "Deluxe"
	},
	["Nezha Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha on a bright background.",
		Image = "NezhaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaBright",
		Name = "Nezha Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nezha Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha on a dark background.",
		Image = "NezhaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaDark",
		Name = "Nezha Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nezha Jinza Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha Jinza on a bright background.",
		Image = "NezhaJinzaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaAlt2Bright",
		Name = "Nezha Jinza Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nezha Jinza Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha Jinza on a dark background.",
		Image = "NezhaJinzaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaAlt2Dark",
		Name = "Nezha Jinza Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nezha Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha Prime on a bright background.",
		Image = "NezhaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaPrimeBright",
		Name = "Nezha Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Nezha Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nezha Prime on a dark background.",
		Image = "NezhaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNezhaPrimeDark",
		Name = "Nezha Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Nidus Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nidus on a bright background.",
		Image = "NidusGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNidusBright",
		Name = "Nidus Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nidus Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nidus on a dark background.",
		Image = "NidusGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNidusDark",
		Name = "Nidus Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nidus Halftone Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NidusHalftoneGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphComicA",
		Name = "Nidus Halftone Glyph",
		Type = "Uncategorized"
	},
	["Nidus Phryke Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nidus Phryke.",
		Image = "NidusPhrykeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNidusDeluxe",
		Name = "Nidus Phryke Glyph",
		Type = "Deluxe"
	},
	["Nidus Phryke Mutation Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting a fully mutated Nidus Phryke.",
		Image = "NidusPhrykeMutationGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNidusDeluxeMutated",
		Name = "Nidus Phryke Mutation Glyph",
		Type = "Uncategorized"
	},
	["Nidus Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Nidus Prime on a bright background.",
		Image = "NidusPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageNidusPrimeBright",
		Name = "Nidus Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Nidus Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Nidus Prime on a dark background.",
		Image = "NidusPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageNidusPrimeDark",
		Name = "Nidus Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Nidus Prion Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nidus Prion on a bright background.",
		Image = "NidusPrionGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNidusPrionBright",
		Name = "Nidus Prion Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nidus Prion Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nidus Prion on a dark background.",
		Image = "NidusPrionGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNidusPrionDark",
		Name = "Nidus Prion Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nihil Recall Glyph"] = {
		CodexSecret = true,
		Description = "A glyph awarded to those who fought Nihil during Recall: Ten-Zero, designed by Illusive19.",
		ExcludeFromCodex = true,
		Image = "NihilRecallGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TenYearAnniversaryWeek3Glyph",
		Name = "Nihil Recall Glyph",
		Type = "Uncategorized"
	},
	["Nila Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NilaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVitruvianGlyphD",
		Name = "Nila Glyph",
		Type = "Uncategorized"
	},
	["Nokko Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Vik Hayes.",
		Image = "NokkoAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNokkoAccoladeGlyph",
		Name = "Nokko Accolade Glyph",
		Type = "Accolade"
	},
	["Nokko Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nokko on a bright background.",
		Image = "NokkoGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNokkoBright",
		Name = "Nokko Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nokko Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nokko on a dark background.",
		Image = "NokkoGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNokkoDark",
		Name = "Nokko Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nokko Mycorrhiza Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nokko Mycorrhiza on a bright background.",
		Image = "NokkoMycorrhizaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNokkoAltBright",
		Name = "Nokko Mycorrhiza Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nokko Mycorrhiza Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nokko Mycorrhiza on a dark background.",
		Image = "NokkoMycorrhizaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageNokkoAltDark",
		Name = "Nokko Mycorrhiza Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nononom12 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Nononom12Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNononom",
		Name = "Nononom12 Glyph",
		PromoCode = "Nomnom",
		Type = "Creator Promo"
	},
	["Nora Night Catrina Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Nora Night wearing festive face paint.",
		Image = "NoraNightCatrinaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/DOTD2025NoraGlyph",
		Name = "Nora Night Catrina Glyph",
		Type = "Seasonal"
	},
	["Nora Night Frequency Glyph"] = {
		CodexSecret = false,
		Description = "A glyph for all you Dreamers out there.",
		Image = "NoraNightFrequencyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNoraNightA",
		Name = "Nora Night Frequency Glyph",
		Type = "Uncategorized"
	},
	["Nora Night Glyph"] = {
		CodexSecret = false,
		Description = "A glyph depicting Nora Night.",
		Image = "NoraNightGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNoraNightB",
		Name = "Nora Night Glyph",
		Type = "Uncategorized"
	},
	["NoSympathyy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NoSympathyyGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNoSympathyy",
		Name = "NoSympathyy Glyph",
		PromoCode = "NoSympathyy",
		Type = "Creator Promo"
	},
	["Nova Asuri Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Asuri.",
		Image = "NovaAsuriGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaDeluxe",
		Name = "Nova Asuri Glyph",
		Type = "Deluxe"
	},
	["Nova Atomica Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Atomica.",
		ExcludeFromCodex = true,
		Image = "NovaAtomicaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaDeluxeII",
		Name = "Nova Atomica Glyph",
		Type = "Deluxe"
	},
	["Nova Flux Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Flux on a bright background.",
		Image = "NovaFluxGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaAltBright",
		Name = "Nova Flux Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nova Flux Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Flux on a dark background.",
		Image = "NovaFluxGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaAltDark",
		Name = "Nova Flux Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nova Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova on a bright background.",
		Image = "NovaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaBright",
		Name = "Nova Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nova Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova on a dark background.",
		Image = "NovaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaDark",
		Name = "Nova Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nova in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NovainActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNovaAction",
		Name = "Nova in Action Glyph",
		Type = "Uncategorized"
	},
	["Nova Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Prime on a bright background.",
		Image = "NovaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaPrimeBright",
		Name = "Nova Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Nova Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Prime on a dark background.",
		Image = "NovaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaPrimeDark",
		Name = "Nova Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Nova Quantum Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Quantum on a bright background.",
		Image = "NovaQuantumGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaQuantumBright",
		Name = "Nova Quantum Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nova Quantum Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Quantum on a dark background.",
		Image = "NovaQuantumGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaQuantumDark",
		Name = "Nova Quantum Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nova Slipstream Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Slipstream on a bright background.",
		Image = "NovaSlipstreamGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaSlipstreamBright",
		Name = "Nova Slipstream Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nova Slipstream Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nova Slipstream on a dark background.",
		Image = "NovaSlipstreamGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNovaSlipstreamDark",
		Name = "Nova Slipstream Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["np161 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Np161Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagenponesixtyone",
		Name = "np161 Glyph",
		PromoCode = "Np161",
		Type = "Creator Promo"
	},
	["NRDabears Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NRDabearsGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNRDabears",
		Name = "NRDabears Glyph",
		Type = "Creator"
	},
	["Nymphaea Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "NymphaeaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Image2019Twitter",
		Name = "Nymphaea Glyph",
		Type = "Uncategorized"
	},
	["Nyx Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx on a bright background.",
		Image = "NyxGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxBright",
		Name = "Nyx Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nyx Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx on a dark background.",
		Image = "NyxGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxDark",
		Name = "Nyx Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nyx in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NyxinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNyxAction",
		Name = "Nyx in Action Glyph",
		Type = "Uncategorized"
	},
	["Nyx Menticide Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Menticide on a bright background.",
		Image = "NyxMenticideGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxMenticideBright",
		Name = "Nyx Menticide Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nyx Menticide Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Menticide on a dark background.",
		Image = "NyxMenticideGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxMenticideDark",
		Name = "Nyx Menticide Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nyx Nemesis Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Nemesis.",
		Image = "NyxNemesisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxNemesis",
		Name = "Nyx Nemesis Glyph",
		Type = "Uncategorized"
	},
	["Nyx Pasithea Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Pasithea.",
		ExcludeFromCodex = true,
		Image = "NyxPasitheaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxDeluxe",
		Name = "Nyx Pasithea Glyph",
		Type = "Deluxe"
	},
	["Nyx Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Prime on a bright background.",
		Image = "NyxPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxPrimeBright",
		Name = "Nyx Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Nyx Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Prime on a dark background.",
		Image = "NyxPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxPrimeDark",
		Name = "Nyx Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Nyx Prime Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NyxPrimeMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedNyxPrime",
		Name = "Nyx Prime Mashed Glyph",
		Type = "Uncategorized"
	},
	["Nyx Vespa Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Vespa on a bright background.",
		Image = "NyxVespaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxVespaBright",
		Name = "Nyx Vespa Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Nyx Vespa Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Nyx Vespa on a dark background.",
		Image = "NyxVespaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNyxVespaDark",
		Name = "Nyx Vespa Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Nyxx Tv Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "NyxxtvGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageNyxxtv",
		Name = "Nyxx Tv Glyph",
		Type = "Creator"
	},
	-- O
	["Oberon Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Vik Hayes.",
		Image = "OberonAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageOberonAccoladeGlyph",
		Name = "Oberon Accolade Glyph",
		Type = "Accolade"
	},
	["Oberon Feyarch Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon Feyarch.",
		Image = "OberonFeyarchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonDeluxe",
		Name = "Oberon Feyarch Glyph",
		Type = "Deluxe"
	},
	["Oberon Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon on a bright background.",
		Image = "OberonGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonBright",
		Name = "Oberon Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Oberon Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon on a dark background.",
		Image = "OberonGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonDark",
		Name = "Oberon Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Oberon Markhor Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon Markhor on a bright background.",
		Image = "OberonMarkhorGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonMarkhorBright",
		Name = "Oberon Markhor Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Oberon Markhor Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon Markhor on a dark background.",
		Image = "OberonMarkhorGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonMarkhorDark",
		Name = "Oberon Markhor Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Oberon Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OberonMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedOberon",
		Name = "Oberon Mashed Glyph",
		Type = "Uncategorized"
	},
	["Oberon Oryx Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon Oryx on a bright background.",
		Image = "OberonOryxGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonAltBright",
		Name = "Oberon Oryx Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Oberon Oryx Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon Oryx on a dark background.",
		Image = "OberonOryxGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonAltDark",
		Name = "Oberon Oryx Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Oberon Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon Prime on a bright background.",
		Image = "OberonPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonPrimeBright",
		Name = "Oberon Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Oberon Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oberon Prime on a dark background.",
		Image = "OberonPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOberonPrimeDark",
		Name = "Oberon Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Octavia Cadenza Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Octavia Cadenza on a bright background.",
		Image = "OctaviaCadenzaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOctaviaCadenzaBright",
		Name = "Octavia Cadenza Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Octavia Cadenza Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Octavia Cadenza on a dark background.",
		Image = "OctaviaCadenzaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOctaviaCadenzaDark",
		Name = "Octavia Cadenza Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Octavia Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Octavia on a bright background.",
		Image = "OctaviaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOctaviaBright",
		Name = "Octavia Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Octavia Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Octavia on a dark background.",
		Image = "OctaviaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOctaviaDark",
		Name = "Octavia Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Octavia Halftone Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OctaviaHalftoneGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphComicC",
		Name = "Octavia Halftone Glyph",
		Type = "Uncategorized"
	},
	["Octavia in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OctaviainActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageOctaviaAction",
		Name = "Octavia in Action Glyph",
		Type = "Uncategorized"
	},
	["Octavia Iridos In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OctaviaIridosInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageOctaviaActionTwitch",
		Name = "Octavia Iridos In Action Glyph",
		Type = "Uncategorized"
	},
	["Octavia Maestra Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Octavia Maestra.",
		Image = "OctaviaMaestraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOctaviaDeluxe",
		Name = "Octavia Maestra Glyph",
		Type = "Deluxe"
	},
	["Octavia Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Octavia Prime on a bright background.",
		Image = "OctaviaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOctaviaPrimeBright",
		Name = "Octavia Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Octavia Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Octavia Prime on a dark background.",
		Image = "OctaviaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageOctaviaPrimeDark",
		Name = "Octavia Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["OddieOwl Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "OddieOwlGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOddieowl",
		Name = "OddieOwl Glyph",
		PromoCode = "OddieOwl",
		Type = "Creator Promo"
	},
	["Old Gamer 7 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OldGamer7GlyphW13.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOldGamer",
		Name = "Old Gamer 7 Glyph",
		Type = "Creator"
	},
	["OldDirtyDaz Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OldDirtyDazGlyphW13.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOldDirtyDaz",
		Name = "OldDirtyDaz Glyph",
		PromoCode = "BrotherDaz",
		Type = "Creator Promo"
	},
	["OmniVoice Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OmniVoiceGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOmniVoice",
		Name = "OmniVoice Glyph",
		Type = "Creator"
	},
	["OOSIJ Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "OOSIJGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOOSIJ",
		Name = "OOSIJ Glyph",
		PromoCode = "OOSIJ",
		Type = "Creator Promo"
	},
	["Oraxia Chelicera Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oraxia Chelicera on a bright background.",
		Image = "OraxiaCheliceraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageOraxiaAltBright",
		Name = "Oraxia Chelicera Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Oraxia Chelicera Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oraxia Chelicera on a dark background.",
		Image = "OraxiaCheliceraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageOraxiaAltDark",
		Name = "Oraxia Chelicera Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Oraxia Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oraxia on a bright background.",
		Image = "OraxiaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageOraxiaBright",
		Name = "Oraxia Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Oraxia Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Oraxia on a dark background.",
		Image = "OraxiaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageOraxiaDark",
		Name = "Oraxia Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Oraxia In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OraxiaInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/OraxiaActionGlyph",
		Name = "Oraxia In Action Glyph",
		Type = "Uncategorized"
	},
	["Orbital Cathode Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OrbitalCathodeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyC",
		Name = "Orbital Cathode Glyph",
		Type = "Uncategorized"
	},
	["OriginalGamers Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OriginalGamersGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOriginalGamers",
		Name = "OriginalGamers Glyph",
		Type = "Creator"
	},
	["Originalwickedfun Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OriginalWickedfunGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorOriginalWickedfun",
		Name = "Originalwickedfun Glyph",
		PromoCode = "OriginalWickedfun",
		Type = "Creator Promo"
	},
	["Orokin Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Orokin faction.",
		Image = "OrokinGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionOrokin",
		Name = "Orokin Glyph",
		Type = "Uncategorized"
	},
	["Orpheus Deluxe Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "OrpheusDeluxeGlyphW27.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOrpheusDeluxe",
		Name = "Orpheus Deluxe Glyph",
		PromoCode = "OrpheusDeluxe",
		Type = "Creator Promo"
	},
	["Osprey Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of a Corpus Osprey",
		Image = "OspreyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCorpusOsprey",
		Name = "Osprey Glyph",
		Type = "Uncategorized"
	},
	["Ottofyre Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "OttofyreGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOttofyre",
		Name = "Ottofyre Glyph",
		Type = "Creator"
	},
	["Ozku Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "OzkuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageOzku",
		Name = "Ozku Glyph",
		PromoCode = "Ozku",
		Type = "Creator Promo"
	},
	-- P
	["Pammy Jammy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PammyJammyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePammyJammy",
		Name = "Pammy Jammy Glyph",
		PromoCode = "PammyJammy",
		Type = "Creator Promo"
	},
	["Pandaahhhhh Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PandaahhGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePandaahhhhh",
		Name = "Pandaahhhhh Glyph",
		PromoCode = "Pandaahh",
		Type = "Creator Promo"
	},
	["PapaTLion Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PapaTLionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePapaTLion",
		Name = "PapaTLion Glyph",
		PromoCode = "PapaTLion",
		Type = "Creator Promo"
	},
	["Party CD Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PartyCDGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePartyCDGlyph",
		Name = "Party CD Glyph",
		Type = "Uncategorized"
	},
	["Peeking Paragrimm Glyph"] = {
		CodexSecret = false,
		Description = "A haunting Glyph for your profile.",
		Image = "PeekingParagrimmGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageChillingGlyphTwo",
		Name = "Peeking Paragrimm Glyph",
		Type = "Seasonal"
	},
	["Perrin Sequence Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Perrin Sequence",
		Image = "PerrinSequenceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSyndicatePS",
		Name = "Perrin Sequence Glyph",
		Type = "Uncategorized"
	},
	["PH_GLYPH"] = {
		CodexSecret = true,
		Description = "PH_DESCRIPTION: A glyph for your profile. Created by Community artist Searyn.",
		Image = "PH_GLYPH.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePHGlyph",
		Name = "PH_GLYPH",
		Type = "Uncategorized"
	},
	["Pherp Lancer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PherpLancer.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePherpLancer",
		Name = "Pherp Lancer Glyph",
		PromoCode = "PherpLancer",
		Type = "Creator Promo"
	},
	["PhongFu Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PhongFuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePhongFu",
		Name = "PhongFu Glyph",
		Type = "Creator"
	},
	["Pink Shorts Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PinkShortsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMemeShorts",
		Name = "Pink Shorts Glyph",
		Type = "Uncategorized"
	},
	["Pixel Perfect Anna Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting a pixelated Anna Ki.",
		Image = "PixelPerfectAnnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphPixelPerfectC",
		Name = "Pixel Perfect Anna Glyph",
		Type = "Uncategorized"
	},
	["Pixel Perfect Goon Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting a pixelated Goon from the G.O.B.",
		Image = "PixelPerfectGoonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphPixelPerfectD",
		Name = "Pixel Perfect Goon Glyph",
		Type = "Uncategorized"
	},
	["Pixel Perfect Jillian Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting a pixelated Jillian Killian.",
		Image = "PixelPerfectJillianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphPixelPerfectA",
		Name = "Pixel Perfect Jillian Glyph",
		Type = "Uncategorized"
	},
	["Pixel Perfect Lillian Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting a pixelated Lillian Killian.",
		Image = "PixelPerfectLillianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Minigames/MinigameGlyphPixelPerfectB",
		Name = "Pixel Perfect Lillian Glyph",
		Type = "Uncategorized"
	},
	["PixelReboot Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PixelRebootGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePixelReboot",
		Name = "PixelReboot Glyph",
		Type = "Creator"
	},
	["PlagueDirector Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PlagueDirectorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePlagueDirector",
		Name = "PlagueDirector Glyph",
		PromoCode = "PlagueDirector",
		Type = "Creator Promo"
	},
	["Plexi Cosplay Glyph"] = {
		CodexSecret = true,
		Description = "Plexi Cosplay - Official TennoCon Cosplayer Glyph",
		Image = "PlexiCosplayGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePlexiCosplay",
		Name = "Plexi Cosplay Glyph",
		PromoCode = "PlexiCosplay",
		Type = "Creator Promo"
	},
	["PokketNinja Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PokketNinjaGlyphW12.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePokketNinja",
		Name = "PokketNinja Glyph",
		PromoCode = "PokketNinja",
		Type = "Creator Promo"
	},
	["Porongo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PorongoGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePorongo",
		Name = "Porongo Glyph",
		Type = "Creator"
	},
	["Porphi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PorphiGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePorphi",
		Name = "Porphi Glyph",
		Type = "Creator"
	},
	["Postitv Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PostiTVGlyphW19.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePostiTV",
		Name = "Postitv Glyph",
		PromoCode = "PostiTV",
		Type = "Creator Promo"
	},
	["Potato Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PotatoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMemePotato",
		Name = "Potato Glyph",
		Type = "Uncategorized"
	},
	["PrettyPoison105 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PrettyPoisonGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePrettyPoison",
		Name = "PrettyPoison105 Glyph",
		Type = "Creator"
	},
	["Pride Glyph I"] = {
		CodexSecret = true,
		Description = "This Glyph celebrates Pride. Designed by Debbysheen.",
		Image = "PrideGlyphI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePrideCommunity",
		Name = "Pride Glyph I",
		Type = "Uncategorized"
	},
	["Pride Glyph II"] = {
		CodexSecret = true,
		Description = "This Glyph celebrates Pride. Designed by irisillych.",
		Image = "PrideGlyphII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHildrynPrideCommunity",
		Name = "Pride Glyph II",
		Type = "Uncategorized"
	},
	["Pride Glyph III"] = {
		CodexSecret = true,
		Description = "This Glyph celebrates Pride. Designed by NimkeArts.",
		Image = "PrideGlyphIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePrideGlyph",
		Name = "Pride Glyph III",
		Type = "Uncategorized"
	},
	["Pride Glyph IV"] = {
		CodexSecret = true,
		Description = "This Glyph celebrates Pride. Designed by TadaCharly.",
		Image = "PrideGlyphIV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePride2025Glyph",
		Name = "Pride Glyph IV",
		Type = "Uncategorized"
	},
	["Pride Lotus Symbol Glyph"] = {
		CodexSecret = true,
		Description = "This Glyph celebrates Pride.",
		Image = "PrideLotusSymbolGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePrideLotusSymbolGlyph",
		Name = "Pride Lotus Symbol Glyph",
		Type = "Uncategorized"
	},
	["Primed Soon Glyph"] = {
		CodexSecret = true,
		Description = "A glyph releasing Soon (TM), created by Community artist Searyn.",
		Image = "PrimedSoonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePrimedSoonGlyph",
		Name = "Primed Soon Glyph",
		Type = "Uncategorized"
	},
	["Primed_Average Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PrimedAverageGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePrimedAverage",
		Name = "Primed_Average Glyph",
		PromoCode = "PrimedAverage",
		Type = "Creator Promo"
	},
	["Prisma Kavat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting a Prisma Kavat.",
		Image = "PrismaKavatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLowPolyKavat",
		Name = "Prisma Kavat Glyph",
		Type = "Uncategorized"
	},
	["Prisma Kubrow Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph depicting a Prisma Kubrow.",
		Image = "PrismaKubrowGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLowPolyKubrow",
		Name = "Prisma Kubrow Glyph",
		Type = "Uncategorized"
	},
	["Prisma Lotus Glyph"] = {
		CodexSecret = false,
		Description = "From Baro Ki'Teer comes this stylish reimagining of the Lotus' signature symbol.",
		Image = "PrismaLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageBaroTwoIcon",
		Name = "Prisma Lotus Glyph",
		Type = "Baro"
	},
	["Prodman Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ProdmanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMemeProdman",
		Name = "Prodman Glyph",
		Type = "Uncategorized"
	},
	["ProfessorBroman Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ProfessorBromanGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageProfessorBroman",
		Name = "ProfessorBroman Glyph",
		PromoCode = "ProfessorBroman",
		Type = "Creator Promo"
	},
	["Protea Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Anavi_Ivy.",
		Image = "ProteaAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageProteaAccoladeGlyph",
		Name = "Protea Accolade Glyph",
		Type = "Accolade"
	},
	["Protea Caladrius Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea Caladrius.",
		Image = "ProteaCaladriusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageProteaDeluxe",
		Name = "Protea Caladrius Glyph",
		Type = "Deluxe"
	},
	["Protea Caladrius in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ProteaCaladriusinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageProteaDeluxeInAction",
		Name = "Protea Caladrius in Action Glyph",
		Type = "Uncategorized"
	},
	["Protea Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea on a bright background.",
		ExcludeFromCodex = true,
		Image = "ProteaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageProteaBright",
		Name = "Protea Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Protea Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea on a dark background.",
		ExcludeFromCodex = true,
		Image = "ProteaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageProteaDark",
		Name = "Protea Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Protea In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ProteaInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageProteaAction",
		Name = "Protea In Action Glyph",
		Type = "Uncategorized"
	},
	["Protea Mavv Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea Mavv on a bright background.",
		ExcludeFromCodex = true,
		Image = "ProteaMavvGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageProteaAltTwoBright",
		Name = "Protea Mavv Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Protea Mavv Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea Mavv on a dark background.",
		ExcludeFromCodex = true,
		Image = "ProteaMavvGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageProteaAltTwoDark",
		Name = "Protea Mavv Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Protea Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea Prime on a bright background.",
		Image = "ProteaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageProteaPrimeBright",
		Name = "Protea Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Protea Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea Prime on a dark background.",
		Image = "ProteaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageProteaPrimeDark",
		Name = "Protea Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Protea Telema Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea Telema on a bright background.",
		ExcludeFromCodex = true,
		Image = "ProteaTelemaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageProteaAltBright",
		Name = "Protea Telema Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Protea Telema Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Protea Telema on a dark background.",
		ExcludeFromCodex = true,
		Image = "ProteaTelemaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageProteaAltDark",
		Name = "Protea Telema Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Pumpkin O' Deth Glyph"] = {
		CodexSecret = false,
		Description = "A cheery, glowing grin to light your nights. With deth, naturally.",
		Image = "PumpkinO'DethGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2021Pumpkin",
		Name = "Pumpkin O' Deth Glyph",
		Type = "Seasonal"
	},
	["Punch_l1ne Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "PunchL1neGlyphW25.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePunchL1ne",
		Name = "Punch_l1ne Glyph",
		Type = "Creator"
	},
	["Purkinje Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PurkinjeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePurkinje",
		Name = "Purkinje Glyph",
		PromoCode = "Purkinje",
		Type = "Creator Promo"
	},
	["PurpleFlurp Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PurpleFlurpGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePurpleFlurp",
		Name = "PurpleFlurp Glyph",
		PromoCode = "PurpleFlurp",
		Type = "Creator Promo"
	},
	["Pyrah Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "PyrahGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePyrah",
		Name = "Pyrah Glyph",
		PromoCode = "Pyrah",
		Type = "Creator Promo"
	},
	["PyrrhicSerenity Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "PyrrhicserenityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePyrrhicSerenity",
		Name = "PyrrhicSerenity Glyph",
		PromoCode = "PyrrhicSerenity",
		Type = "Creator Promo"
	},
	-- Q
	["Qorvex Basilica Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Qorvex Basilica.",
		Image = "QorvexBasilicaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageQorvexDeluxe",
		Name = "Qorvex Basilica Glyph",
		Type = "Deluxe"
	},
	["Qorvex Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Qorvex on a bright background.",
		Image = "QorvexGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageQorvexBright",
		Name = "Qorvex Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Qorvex Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Qorvex on a dark background.",
		Image = "QorvexGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageQorvexDark",
		Name = "Qorvex Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Qorvex Raxpart Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Qorvex Raxpart on a bright background.",
		Image = "QorvexRaxpartGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageQorvexAltBright",
		Name = "Qorvex Raxpart Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Qorvex Raxpart Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Qorvex Raxpart on a dark background.",
		Image = "QorvexRaxpartGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageQorvexAltDark",
		Name = "Qorvex Raxpart Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["QuadlyStop Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "QuadlyStopGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageQuadlyStop",
		Name = "QuadlyStop Glyph",
		Type = "Creator"
	},
	["QueenMisrule Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "QueenMisruleGlyphW25.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageQueenMisrule",
		Name = "QueenMisrule Glyph",
		PromoCode = "QueenMisrule",
		Type = "Creator Promo"
	},
	["Quincy Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Carl Tabora.",
		Image = "QuincyAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageQuincyAccoladeGlyph",
		Name = "Quincy Accolade Glyph",
		Type = "Accolade"
	},
	["Quincy Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Quincy, the Cyte-09 protoframe!",
		Image = "QuincyPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelQuincy",
		Name = "Quincy Pixel Glyph",
		Type = "Uncategorized"
	},
	["Quiteshallow Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "QuiteShallowGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorQuiteShallow",
		Name = "Quiteshallow Glyph",
		PromoCode = "QuiteShallow",
		Type = "Creator Promo"
	},
	["Qynchou Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "QynchouGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageQynchou",
		Name = "Qynchou Glyph",
		Type = "Creator"
	},
	-- R
	["Rageypoo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RageyPooGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRagey",
		Name = "Rageypoo Glyph",
		Type = "Creator"
	},
	["RagingTerror Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RagingTerrorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRagingTerror",
		Name = "RagingTerror Glyph",
		PromoCode = "RagingTerror",
		Type = "Creator Promo"
	},
	["Rahetalius Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RahetaliusGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRahetalius",
		Name = "Rahetalius Glyph",
		PromoCode = "Rahetalius",
		Type = "Creator Promo"
	},
	["Rahny Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RahnyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRahny",
		Name = "Rahny Glyph",
		PromoCode = "Rahny",
		Type = "Creator Promo"
	},
	["Railjack In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RailjackInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRailjackInAction",
		Name = "Railjack In Action Glyph",
		Type = "Uncategorized"
	},
	["RainbowWaffles Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RainbowWafflesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRainbowWaffles",
		Name = "RainbowWaffles Glyph",
		PromoCode = "RainbowWaffles",
		Type = "Creator Promo"
	},
	["Random Surge Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RandomSurgeGlyphW12.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRandomSurge",
		Name = "Random Surge Glyph",
		Type = "Creator"
	},
	["RavenN Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RaVeNZGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRavenZ",
		Name = "RavenN Glyph",
		Type = "Creator"
	},
	["Raw Steel Clan Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RawSteelClanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRawSteelClan",
		Name = "Raw Steel Clan Glyph",
		Type = "Creator"
	},
	["Rebecca Weress Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RebeccaWeressGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRebeccaWeress",
		Name = "Rebecca Weress Glyph",
		Type = "Creator"
	},
	["ReclaimJoey Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ReclaimJoeyGlyphW17.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageReclaimJoey",
		Name = "ReclaimJoey Glyph",
		Type = "Creator"
	},
	["Red Veil Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Red Veil",
		Image = "RedVeilGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSyndicateRV",
		Name = "Red Veil Glyph",
		Type = "Uncategorized"
	},
	["Reddit Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RedditGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageReddit",
		Name = "Reddit Glyph",
		Type = "Creator"
	},
	["Redx Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RedXW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRedX",
		Name = "Redx Glyph",
		Type = "Creator"
	},
	["Registered Loser Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to signify your status, created by Community artist Searyn.",
		Image = "RegisteredLoserGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageRegisteredLoserGlyph",
		Name = "Registered Loser Glyph",
		Type = "Uncategorized"
	},
	["Regor Recall Glyph"] = {
		CodexSecret = true,
		Description = "A glyph awarded to those who fought Tyl Regor during Recall: Ten-Zero.",
		ExcludeFromCodex = true,
		Image = "RegorRecallGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TenYearAnniversaryWeek5Glyph",
		Name = "Regor Recall Glyph",
		Type = "Uncategorized"
	},
	["Relentless Zen Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RelentlessZenGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRelentlessZen",
		Name = "Relentless Zen Glyph",
		PromoCode = "RelentlessZen",
		Type = "Creator Promo"
	},
	["Relli5000 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Relli5000W7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRelli",
		Name = "Relli5000 Glyph",
		Type = "Creator"
	},
	["RetroAlchemist Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RetroAlchemistGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRetroAlchemist",
		Name = "RetroAlchemist Glyph",
		Type = "Creator"
	},
	["Revenant Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Revenant on a bright background.",
		Image = "RevenantGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRevenantBright",
		Name = "Revenant Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Revenant Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Revenant on a dark background.",
		Image = "RevenantGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRevenantDark",
		Name = "Revenant Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Revenant In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RevenantInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageRevenantAction",
		Name = "Revenant In Action Glyph",
		Type = "Uncategorized"
	},
	["Revenant Mephisto Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Revenant Mephisto.",
		ExcludeFromCodex = true,
		Image = "RevenantMephistoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRevenantDeluxe",
		Name = "Revenant Mephisto Glyph",
		Type = "Deluxe"
	},
	["Revenant Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Revenant Prime on a bright background.",
		Image = "RevenantPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageRevenantPrimeBright",
		Name = "Revenant Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Revenant Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Revenant Prime on a dark background.",
		Image = "RevenantPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageRevenantPrimeDark",
		Name = "Revenant Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Revenant Vania Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Revenant Vania on a bright background.",
		Image = "RevenantVaniaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRevenantAltHelmBright",
		Name = "Revenant Vania Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Revenant Vania Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Revenant Vania on a dark background.",
		Image = "RevenantVaniaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRevenantAltHelmDark",
		Name = "Revenant Vania Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Revengal21 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RevengalGlyphW21.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRevengal",
		Name = "Revengal21 Glyph",
		Type = "Creator"
	},
	["ReyGanso Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ReyGansoGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageReyGanso",
		Name = "ReyGanso Glyph",
		PromoCode = "ReyGanso",
		Type = "Creator Promo"
	},
	["Rhino Deathwatch Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Deathwatch.",
		Image = "RhinoDeathwatchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageRhinoDeluxeTwo",
		Name = "Rhino Deathwatch Glyph",
		Type = "Uncategorized"
	},
	["Rhino Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Rhino Warframe.",
		Image = "RhinoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem4",
		Name = "Rhino Glyph",
		Type = "Uncategorized"
	},
	["Rhino Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino on a bright background.",
		Image = "RhinoGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoBright",
		Name = "Rhino Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Rhino Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino on a dark background.",
		Image = "RhinoGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoDark",
		Name = "Rhino Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Rhino Heirloom Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that celebrates Rhino's legacy.",
		Image = "RhinoHeirloomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/HeirloomRhinoGlyph",
		Name = "Rhino Heirloom Glyph",
		Type = "Uncategorized"
	},
	["Rhino in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RhinoinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageRhinoAction",
		Name = "Rhino in Action Glyph",
		Type = "Uncategorized"
	},
	["Rhino Noggle Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RhinoNoggleGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageRhinoChibi",
		Name = "Rhino Noggle Glyph",
		Type = "Uncategorized"
	},
	["Rhino Palatine Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Palatine.",
		Image = "RhinoPalatineGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoDeluxe",
		Name = "Rhino Palatine Glyph",
		Type = "Deluxe"
	},
	["Rhino Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Prime on a bright background.",
		Image = "RhinoPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoPrimeBright",
		Name = "Rhino Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Rhino Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Prime on a dark background.",
		Image = "RhinoPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoPrimeDark",
		Name = "Rhino Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Rhino Thrak Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Thrak on a bright background.",
		Image = "RhinoThrakGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoThrakBright",
		Name = "Rhino Thrak Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Rhino Thrak Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Thrak on a dark background.",
		Image = "RhinoThrakGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoThrakDark",
		Name = "Rhino Thrak Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Rhino Vanguard Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Vanguard on a bright background.",
		Image = "RhinoVanguardGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoVanguardBright",
		Name = "Rhino Vanguard Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Rhino Vanguard Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Rhino Vanguard on a dark background.",
		Image = "RhinoVanguardGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageRhinoVanguardDark",
		Name = "Rhino Vanguard Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["RickunPrime Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RickunPrimeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRickunPrime",
		Name = "RickunPrime Glyph",
		Type = "Creator"
	},
	["Ride The Wave Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "RideTheWaveGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphYareliComic",
		Name = "Ride The Wave Glyph",
		Type = "Uncategorized"
	},
	["Riesling Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RieslingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRiesling",
		Name = "Riesling Glyph",
		PromoCode = "Riesling",
		Type = "Creator Promo"
	},
	["RIKENZ Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RIKENZGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRIKENZ",
		Name = "RIKENZ Glyph",
		Type = "Creator"
	},
	["Rippz0r Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Rippz0rGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRippz0r",
		Name = "Rippz0r Glyph",
		PromoCode = "Rippz0r",
		Type = "Creator Promo"
	},
	["Ris Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemRisGlyph",
		Name = "Ris Glyph",
		Type = "Uncategorized"
	},
	["Ritens Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RitensGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRitens",
		Name = "Ritens Glyph",
		PromoCode = "Ritens",
		Type = "Creator Promo"
	},
	["RLCGaming Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RLCGamingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRLCGaming",
		Name = "RLCGaming Glyph",
		PromoCode = "JustRLC",
		Type = "Creator Promo"
	},
	["Roathe Mistletoe Community Glyph"] = {
		CodexSecret = true,
		Description = "A glyph featuring Roathe and a Mistletoe. Art by EleanorGrootch.",
		Image = "RoatheMistletoeCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageRoatheMistletoeGlyph",
		Name = "Roathe Mistletoe Community Glyph",
		Type = "Uncategorized"
	},
	["RoboMythos Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RoboMythos.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRoboMythos",
		Name = "RoboMythos Glyph",
		PromoCode = "RoboMythos",
		Type = "Creator Promo"
	},
	["Rotting Naberus Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive Naberus glyph.",
		Image = "RottingNaberusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHalloween2020B",
		Name = "Rotting Naberus Glyph",
		Type = "Uncategorized"
	},
	["Roy Gaming Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RoyGamingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRoyGaming",
		Name = "Roy Gaming Glyph",
		Type = "Creator"
	},
	["RoyalPrat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RoyalPratGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRoyalPrat",
		Name = "RoyalPrat Glyph",
		PromoCode = "RoyalPrat",
		Type = "Creator Promo"
	},
	["Rundas Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "RundasGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRundas",
		Name = "Rundas Glyph",
		Type = "Creator"
	},
	["RustyFin Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "RustyFinGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageRustyFin",
		Name = "RustyFin Glyph",
		PromoCode = "RustyFin",
		Type = "Creator Promo"
	},
	-- S
	["S0lstep Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "S0lstepGlyphW6.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageS0lstep",
		Name = "S0lstep Glyph",
		Type = "Creator"
	},
	["SabaiGuy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SabaiGuyGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSabaiGuy",
		Name = "SabaiGuy Glyph",
		Type = "Creator"
	},
	["Sabuuchi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SabuuchiGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSabuuchi",
		Name = "Sabuuchi Glyph",
		Type = "Creator"
	},
	["Samat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SamatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVitruvianGlyphE",
		Name = "Samat Glyph",
		Type = "Uncategorized"
	},
	["Sanguina Kallisti Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile featuring Eleanor's Fables & Frontiers character. Created by community artist ZliDe.",
		Image = "SanguinaKallistiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveEleanorWarlockGlyph",
		Name = "Sanguina Kallisti Glyph",
		Type = "Uncategorized"
	},
	["Sapcaddy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "SapcaddyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Conservation/AvatarImageVenusFish",
		Name = "Sapcaddy Glyph",
		Type = "Uncategorized"
	},
	["Sapmatic Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SapmaticGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSapmatic",
		Name = "Sapmatic Glyph",
		PromoCode = "Sapmatic",
		Type = "Creator Promo"
	},
	["Sarah Tsang Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SarahTsangGlyphW21.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSarahTsang",
		Name = "Sarah Tsang Glyph",
		PromoCode = "SarahTsang",
		Type = "Creator Promo"
	},
	["Sargas Ruk Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Sargas Ruk",
		Image = "SargasRukGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageGrineerSargusRuk",
		Name = "Sargas Ruk Glyph",
		Type = "Uncategorized"
	},
	["Saryn Chlora Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn Chlora on a bright background.",
		Image = "SarynChloraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynChloraBright",
		Name = "Saryn Chlora Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Saryn Chlora Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn Chlora on a dark background.",
		Image = "SarynChloraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynChloraDark",
		Name = "Saryn Chlora Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Saryn Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn on a bright background.",
		Image = "SarynGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynBright",
		Name = "Saryn Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Saryn Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn on a dark background.",
		Image = "SarynGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynDark",
		Name = "Saryn Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Saryn Hemlock Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn Hemlock on a bright background.",
		Image = "SarynHemlockGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynHemlockBright",
		Name = "Saryn Hemlock Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Saryn Hemlock Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn Hemlock on a dark background.",
		Image = "SarynHemlockGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynHemlockDark",
		Name = "Saryn Hemlock Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Saryn in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SaryninActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageSarynAction",
		Name = "Saryn in Action Glyph",
		Type = "Uncategorized"
	},
	["Saryn Orphid Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn Orphid.",
		Image = "SarynOrphidGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynDeluxe",
		Name = "Saryn Orphid Glyph",
		Type = "Deluxe"
	},
	["Saryn Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn Prime on a bright background.",
		Image = "SarynPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynPrimeBright",
		Name = "Saryn Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Saryn Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Saryn Prime on a dark background.",
		Image = "SarynPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSarynPrimeDark",
		Name = "Saryn Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Sassy Lotus Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Lotus. Ignore your original objective, Tenno. Created by Community artist Searyn.",
		Image = "SassyLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageSassyLotusGlyph",
		Name = "Sassy Lotus Glyph",
		Type = "Uncategorized"
	},
	["Saturn Six Bar Discord Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "SaturnSixBarDiscordGlyphW26.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSaturnSixBarDiscord",
		Name = "Saturn Six Bar Discord Glyph",
		Type = "Creator"
	},
	["Save Popcorn Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "SavePopcornGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/SavePopcornGlyph",
		Name = "Save Popcorn Glyph",
		Type = "Uncategorized"
	},
	["Scaldra Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Scaldra faction.",
		Image = "ScaldraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionScaldra",
		Name = "Scaldra Glyph",
		Type = "Uncategorized"
	},
	["Scallion Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ScallionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageScallion",
		Name = "Scallion Glyph",
		PromoCode = "Scallion",
		Type = "Creator Promo"
	},
	["Scarab Varna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ScarabVarnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageInarosScarabs",
		Name = "Scarab Varna Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Condrix I Glyph"] = {
		CodexSecret = true,
		Description = "Earned through ground assaults against the Sentient Condrix during Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearCondrixIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearGroundI",
		Name = "Scarlet Spear Condrix I Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Condrix II Glyph"] = {
		CodexSecret = true,
		Description = "Earned through ground assaults against the Sentient Condrix during Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearCondrixIIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearGroundII",
		Name = "Scarlet Spear Condrix II Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Condrix III Glyph"] = {
		CodexSecret = true,
		Description = "Earned through ground assaults against the Sentient Condrix during Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearCondrixIIIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearGroundIII",
		Name = "Scarlet Spear Condrix III Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Murex I Glyph"] = {
		CodexSecret = true,
		Description = "Earned through Railjack raids against the Sentient Murex during Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearMurexIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearSpaceI",
		Name = "Scarlet Spear Murex I Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Murex II Glyph"] = {
		CodexSecret = true,
		Description = "Earned through Railjack raids against the Sentient Murex during Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearMurexIIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearSpaceII",
		Name = "Scarlet Spear Murex II Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Murex III Glyph"] = {
		CodexSecret = true,
		Description = "Earned through Railjack raids against the Sentient Murex during Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearMurexIIIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearSpaceIII",
		Name = "Scarlet Spear Murex III Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Operations I Glyph"] = {
		CodexSecret = true,
		Description = "Awarded for exemplary performance in Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearOperationsIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearOperationI",
		Name = "Scarlet Spear Operations I Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Operations II Glyph"] = {
		CodexSecret = true,
		Description = "Awarded for exemplary performance in Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearOperationsIIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearOperationII",
		Name = "Scarlet Spear Operations II Glyph",
		Type = "Uncategorized"
	},
	["Scarlet Spear Operations III Glyph"] = {
		CodexSecret = true,
		Description = "Awarded for exemplary performance in Operation Scarlet Spear.",
		ExcludeFromCodex = true,
		Image = "ScarletSpearOperationsIIIGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ScarletSpear/ImageScarletSpearOperationIII",
		Name = "Scarlet Spear Operations III Glyph",
		Type = "Uncategorized"
	},
	["ScarletMoon Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ScarletMoonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageScarletMoon",
		Name = "ScarletMoon Glyph",
		PromoCode = "ScarletMoon",
		Type = "Creator Promo"
	},
	["ScrubbPupp Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "AlthaniGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageAlthani",
		Name = "ScrubbPupp Glyph",
		Type = "Creator"
	},
	["Sealsdie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SealsdieGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSealsdie",
		Name = "Sealsdie Glyph",
		Type = "Creator"
	},
	["Searyn Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SearynGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSearyn",
		Name = "Searyn Glyph",
		PromoCode = "Searyn",
		Type = "Creator Promo"
	},
	["Secriot_McFly Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Secriot_McFlyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSecriotMcFly",
		Name = "Secriot_McFly Glyph",
		Type = "Creator"
	},
	["Seleste Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SelesteGlyphW17.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSeleste",
		Name = "Seleste Glyph",
		Type = "Creator"
	},
	["Send More Dax Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "SendMoreDaxGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019GhoulGrave",
		Name = "Send More Dax Glyph",
		Type = "Seasonal"
	},
	["Sentinel Spooks Glyph"] = {
		CodexSecret = false,
		Description = "A haunting Glyph for your profile.",
		Image = "SentinelSpooksGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageChillingGlyphThree",
		Name = "Sentinel Spooks Glyph",
		Type = "Seasonal"
	},
	["Serafim_PT Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SerafimPTGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSerafimPT",
		Name = "Serafim_PT Glyph",
		Type = "Creator"
	},
	["SerdarSari Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "BBSChainWardenGlyphW6.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageBBSChainWarden",
		Name = "SerdarSari Glyph",
		PromoCode = "SerdarSari",
		Type = "Creator Promo"
	},
	["SerganIkari Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SerganIkariGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSerganlkari",
		Name = "SerganIkari Glyph",
		Type = "Creator"
	},
	["Sevagoth Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Anavi_Ivy.",
		Image = "SevagothAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageSevagothAccoladeGlyph",
		Name = "Sevagoth Accolade Glyph",
		Type = "Accolade"
	},
	["Sevagoth Glaukus Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sevagoth Glaukus.",
		Image = "SevagothGlaukusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageSevagothDeluxe",
		Name = "Sevagoth Glaukus Glyph",
		Type = "Deluxe"
	},
	["Sevagoth Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sevagoth on a bright background.",
		ExcludeFromCodex = true,
		Image = "SevagothGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWraithBright",
		Name = "Sevagoth Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Sevagoth Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sevagoth on a dark background.",
		ExcludeFromCodex = true,
		Image = "SevagothGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWraithDark",
		Name = "Sevagoth Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Sevagoth In Action Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "SevagothInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageSevagothAction",
		Name = "Sevagoth In Action Glyph",
		Type = "Uncategorized"
	},
	["Sevagoth Lucifuge Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sevagoth Lucifuge on a bright background.",
		ExcludeFromCodex = true,
		Image = "SevagothLucifugeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWraithAltBright",
		Name = "Sevagoth Lucifuge Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Sevagoth Lucifuge Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sevagoth Lucifuge on a dark background.",
		ExcludeFromCodex = true,
		Image = "SevagothLucifugeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWraithAltDark",
		Name = "Sevagoth Lucifuge Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Sevagoth Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sevagoth Prime on a bright background.",
		Image = "SevagothPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageSevagothPrimeBright",
		Name = "Sevagoth Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Sevagoth Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sevagoth Prime on a dark background.",
		Image = "SevagothPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageSevagothPrimeDark",
		Name = "Sevagoth Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["ShadowFoxx086 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ShadowFoxx086GlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShadowFoxx",
		Name = "ShadowFoxx086 Glyph",
		Type = "Creator"
	},
	["Shadows of the Dead Glyph"] = {
		CodexSecret = false,
		Description = "A haunting Glyph for your profile.",
		Image = "ShadowsoftheDeadGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageChillingGlyphOne",
		Name = "Shadows of the Dead Glyph",
		Type = "Seasonal"
	},
	["Shanksy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ShanksyGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShanksy",
		Name = "Shanksy Glyph",
		Type = "Creator"
	},
	["Sharlazard Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "SharlazardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSharlazard",
		Name = "Sharlazard Glyph",
		PromoCode = "Sharlazard",
		Type = "Creator Promo"
	},
	["Shenpai Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ShenpaiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShenpai",
		Name = "Shenpai Glyph",
		PromoCode = "Shenpai",
		Type = "Creator Promo"
	},
	["ShenZhao Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ShenzhaoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShenzhao",
		Name = "ShenZhao Glyph",
		PromoCode = "ShenZhao",
		Type = "Creator Promo"
	},
	["SherpaRage Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SherpaRageGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSherpaRage",
		Name = "SherpaRage Glyph",
		PromoCode = "Sherpa",
		Type = "Creator Promo"
	},
	["ShinobiFufu Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ShinobiFufuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShinobiFufu",
		Name = "ShinobiFufu Glyph",
		Type = "Creator"
	},
	["ShiroKosha Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ShiroKosha.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShiroKosha",
		Name = "ShiroKosha Glyph",
		PromoCode = "ShiroKosha",
		Type = "Creator Promo"
	},
	["Shul Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ShulGamingGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShulGaming",
		Name = "Shul Glyph",
		PromoCode = "Shul",
		Type = "Creator Promo"
	},
	["Shy_AnaBanana Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ShyAnaBananaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageShyAnaBanana",
		Name = "Shy_AnaBanana Glyph",
		PromoCode = "Shy_AnaBanana",
		Type = "Creator Promo"
	},
	["SiejoUmbra Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "SiejoUmbraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSiejoUmbra",
		Name = "SiejoUmbra Glyph",
		PromoCode = "SiejoUmbra",
		Type = "Creator Promo"
	},
	["SilentMashiko Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SilentMashikoGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSilentMashiko",
		Name = "SilentMashiko Glyph",
		PromoCode = "SilentMashiko",
		Type = "Creator Promo"
	},
	["Sillfix Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "SillfixGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSillfix",
		Name = "Sillfix Glyph",
		PromoCode = "SillFix",
		Type = "Creator Promo"
	},
	["SilverShadowFR Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SilverShadowGlyphW5.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWarframeFR",
		Name = "SilverShadowFR Glyph",
		Type = "Creator"
	},
	["Silvervale Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SilvervaleGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSilvervale",
		Name = "Silvervale Glyph",
		PromoCode = "Silvervale",
		Type = "Creator Promo"
	},
	["Singing Lotus Community Glyph"] = {
		CodexSecret = true,
		Description = "A motherly hum, a celestial tune. Created by community artist cyanfacade.",
		Image = "SingingLotusCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageSingingLotusGlyph",
		Name = "Singing Lotus Community Glyph",
		Type = "Uncategorized"
	},
	["Sirius & Orion Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sirius & Orion on a bright background.",
		Image = "Sirius&OrionGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageSiriusOrionBright",
		Name = "Sirius & Orion Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Sirius & Orion Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Sirius & Orion on a dark background.",
		Image = "Sirius&OrionGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageSiriusOrionDark",
		Name = "Sirius & Orion Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ski Gauss Glyph"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "SkiGaussGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphSkiGauss",
		Name = "Ski Gauss Glyph",
		Type = "Uncategorized"
	},
	["Skillup Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SkillUpGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSkillUp",
		Name = "Skillup Glyph",
		PromoCode = "SkillUp",
		Type = "Creator Promo"
	},
	["SlapstickLogic Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SlapsticklogicGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSlapsticklogic",
		Name = "SlapstickLogic Glyph",
		Type = "Creator"
	},
	["Slimetime Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "SlimetimeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019SlimeLoki",
		Name = "Slimetime Glyph",
		Type = "Seasonal"
	},
	["Slivarito Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SlivaritoGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSlivarito",
		Name = "Slivarito Glyph",
		Type = "Creator"
	},
	["Slycker Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SlyckerGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSlycker",
		Name = "Slycker Glyph",
		Type = "Creator"
	},
	["Smashley Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SmashleyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSmashley",
		Name = "Smashley Glyph",
		Type = "Creator"
	},
	["Smettbonia Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SmettboniaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSmettbonia",
		Name = "Smettbonia Glyph",
		PromoCode = "Smettbonia",
		Type = "Creator Promo"
	},
	["Smoodie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SmoodieGlyphW16.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSmoodie",
		Name = "Smoodie Glyph",
		PromoCode = "Smoodie",
		Type = "Creator Promo"
	},
	["Sn0wRC Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Sn0wRCGlyphW22.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSn0wRC",
		Name = "Sn0wRC Glyph",
		PromoCode = "Sn0wRC",
		Type = "Creator Promo"
	},
	["sNeewer4 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VgwfrGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVGWFR",
		Name = "sNeewer4 Glyph",
		Type = "Creator"
	},
	["SnootyDeath Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SnootyDeathGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSnootyDeath",
		Name = "SnootyDeath Glyph",
		PromoCode = "SnootyDeath",
		Type = "Creator Promo"
	},
	["Snowlit Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SnowlitGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorSnowLit",
		Name = "Snowlit Glyph",
		Type = "Uncategorized"
	},
	["Solstice Glyph I"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "SolsticeGlyphI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2016A",
		Name = "Solstice Glyph I",
		Type = "Uncategorized"
	},
	["Solstice Glyph II"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "SolsticeGlyphII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2016B",
		Name = "Solstice Glyph II",
		Type = "Uncategorized"
	},
	["Solstice Glyph III"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "SolsticeGlyphIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2016C",
		Name = "Solstice Glyph III",
		Type = "Uncategorized"
	},
	["Solstice Glyph IV"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "SolsticeGlyphIV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2016D",
		Name = "Solstice Glyph IV",
		Type = "Uncategorized"
	},
	["Solunar Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SolunarGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyB",
		Name = "Solunar Glyph",
		Type = "Uncategorized"
	},
	["Son Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "All through the Drift, not a creature was stirring, not even a Predasite.",
		ExcludeFromCodex = true,
		Image = "SonTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/XMas20SonGlyph",
		Name = "Son Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["Sooty Kubrow Varna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SootyKubrowVarnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageKubrowKawaii3",
		Name = "Sooty Kubrow Varna Glyph",
		Type = "Uncategorized"
	},
	["Sp00nerism Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Sp00nerismGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSp00nerism",
		Name = "Sp00nerism Glyph",
		Type = "Creator"
	},
	["SpaceBeastX Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SpacebeastxGlyphW8.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSpacebeastx",
		Name = "SpaceBeastX Glyph",
		Type = "Creator"
	},
	["SpaceWaifu Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "SpaceWaifuGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSpaceWaifu",
		Name = "SpaceWaifu Glyph",
		PromoCode = "SpaceWaifu",
		Type = "Creator Promo"
	},
	["Spandy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "SpandyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSpandy",
		Name = "Spandy Glyph",
		PromoCode = "Spandy",
		Type = "Creator Promo"
	},
	["SpecialEffect Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing the SpecialEffect charity.",
		Image = "SpecialEffectGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageSpecialEffectGlyph",
		Name = "SpecialEffect Glyph",
		Type = "Uncategorized"
	},
	["Spectral Tide Glyph"] = {
		CodexSecret = false,
		Description = "A symbol of the energy that ebbs and flows through all Tenno.",
		Image = "SpectralTideGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Login650Glyph",
		Name = "Spectral Tide Glyph",
		Type = "Uncategorized"
	},
	["SpiritualJedi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SpiritualJediGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSpiritualJedi",
		Name = "SpiritualJedi Glyph",
		Type = "Creator"
	},
	["Stalker In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "StalkerInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStalkerAction",
		Name = "Stalker In Action Glyph",
		Type = "Uncategorized"
	},
	["Stalker Mashed Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "StalkerMashedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMashedStalker",
		Name = "Stalker Mashed Glyph",
		Type = "Uncategorized"
	},
	["StallordD Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "StallordDGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageStallordD",
		Name = "StallordD Glyph",
		Type = "Creator"
	},
	["Star Days Amir Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist 4MORI4N",
		Image = "StarDaysAmirGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAmirValentine",
		Name = "Star Days Amir Glyph",
		Type = "Uncategorized"
	},
	["Star Days Aoi Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist 4MORI4N",
		Image = "StarDaysAoiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageAoiValentine",
		Name = "Star Days Aoi Glyph",
		Type = "Uncategorized"
	},
	["Star Days Arthur Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist 4MORI4N",
		Image = "StarDaysArthurGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageArthurValentine",
		Name = "Star Days Arthur Glyph",
		Type = "Uncategorized"
	},
	["Star Days Cervulite Pat Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph by TadaCharly.",
		Image = "StarDaysCervulitePatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStarDaysCervulitePat",
		Name = "Star Days Cervulite Pat Glyph",
		Type = "Uncategorized"
	},
	["Star Days Deimos Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysDeimosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2021Deimos",
		Name = "Star Days Deimos Glyph",
		Type = "Uncategorized"
	},
	["Star Days Eleanor Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist 4MORI4N",
		Image = "StarDaysEleanorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageEleanorValentine",
		Name = "Star Days Eleanor Glyph",
		Type = "Uncategorized"
	},
	["Star Days Gauss Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysGaussGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2021Gauss",
		Name = "Star Days Gauss Glyph",
		Type = "Uncategorized"
	},
	["Star Days Grineer Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysGrineerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2022Grineer",
		Name = "Star Days Grineer Glyph",
		Type = "Uncategorized"
	},
	["Star Days Gyre Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysGyreGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2023Gyre",
		Name = "Star Days Gyre Glyph",
		Type = "Uncategorized"
	},
	["Star Days Helminth Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysHelminthGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2021Helminth",
		Name = "Star Days Helminth Glyph",
		Type = "Uncategorized"
	},
	["Star Days Kavat Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysKavatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2023Kavat",
		Name = "Star Days Kavat Glyph",
		Type = "Uncategorized"
	},
	["Star Days Lavos Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysLavosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2021Lavos",
		Name = "Star Days Lavos Glyph",
		Type = "Uncategorized"
	},
	["Star Days Lettie Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist 4MORI4N",
		Image = "StarDaysLettieGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLettieValentine",
		Name = "Star Days Lettie Glyph",
		Type = "Uncategorized"
	},
	["Star Days Lyon Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist DarikaArt.",
		Image = "StarDaysLyonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStarDaysLyonGlyph",
		Name = "Star Days Lyon Glyph",
		Type = "Uncategorized"
	},
	["Star Days Marie Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist DarikaArt.",
		Image = "StarDaysMarieGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStarDaysStarDaysMarieGlyph",
		Name = "Star Days Marie Glyph",
		Type = "Uncategorized"
	},
	["Star Days Necramech Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysNecramechGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2021Mech",
		Name = "Star Days Necramech Glyph",
		Type = "Uncategorized"
	},
	["Star Days Ordis Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysOrdisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2022Ordis",
		Name = "Star Days Ordis Glyph",
		Type = "Uncategorized"
	},
	["Star Days Qorvex Heart Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph by TadaCharly.",
		Image = "StarDaysQorvexHeartGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStarDaysQorvexHeart",
		Name = "Star Days Qorvex Heart Glyph",
		Type = "Uncategorized"
	},
	["Star Days Quincy Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist 4MORI4N",
		Image = "StarDaysQuincyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageQuincyValentine",
		Name = "Star Days Quincy Glyph",
		Type = "Uncategorized"
	},
	["Star Days Roathe Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created for Star Days by Community Artist DarikaArt.",
		Image = "StarDaysRoatheGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStarDaysRoatheGlyph",
		Name = "Star Days Roathe Glyph",
		Type = "Uncategorized"
	},
	["Star Days Ticker Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysTickerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2023Ticker",
		Name = "Star Days Ticker Glyph",
		Type = "Uncategorized"
	},
	["Star Days Yareli Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph.",
		Image = "StarDaysYareliGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValentine2022Yareli",
		Name = "Star Days Yareli Glyph",
		Type = "Uncategorized"
	},
	["Starfinder Society Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate the launch of Starfinder x Warframe: Operation Orias with this glyph.",
		Image = "StarfinderSocietyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageStarfinderSocietyGlyph",
		Name = "Starfinder Society Glyph",
		Type = "Uncategorized"
	},
	["Steel Meridian Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Steel Meridian",
		Image = "SteelMeridianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageSyndicateSM",
		Name = "Steel Meridian Glyph",
		Type = "Uncategorized"
	},
	["Stinkeye Naberus Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive Naberus glyph.",
		Image = "StinkeyeNaberusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageHalloween2020A",
		Name = "Stinkeye Naberus Glyph",
		Type = "Uncategorized"
	},
	["Stormcrown Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "StormcrownGlyphW17.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageStormcrown",
		Name = "Stormcrown Glyph",
		Type = "Creator"
	},
	["Str8opticroyal Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "Str8opticroyalGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageStr8opticroyal",
		Name = "Str8opticroyal Glyph",
		PromoCode = "Str8opticroyal",
		Type = "Creator Promo"
	},
	["StreamingDownUnder Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "StreamingDownUnderGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageStreamingDownUnder",
		Name = "StreamingDownUnder Glyph",
		Type = "Creator"
	},
	["Strippin Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "StrippinGlyphW13.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageStrippin",
		Name = "Strippin Glyph",
		PromoCode = "Strippin",
		Type = "Creator Promo"
	},
	["StrongArmy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "StrongArmyGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageStrongArmy",
		Name = "StrongArmy Glyph",
		Type = "Creator"
	},
	["StudioCyen Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "StudioCyenGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageStudioCyen",
		Name = "StudioCyen Glyph",
		PromoCode = "StudioCyen",
		Type = "Creator Promo"
	},
	["Styanax Agogean Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax Agogean on a bright background.",
		Image = "StyanaxAgogeanGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxAltCBright",
		Name = "Styanax Agogean Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Styanax Agogean Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax Agogean on a dark background.",
		Image = "StyanaxAgogeanGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxAltCDark",
		Name = "Styanax Agogean Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Styanax Gerousic Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax Gerousic on a bright background.",
		Image = "StyanaxGerousicGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxAltDBright",
		Name = "Styanax Gerousic Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Styanax Gerousic Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax Gerousic on a dark background.",
		Image = "StyanaxGerousicGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxAltDDark",
		Name = "Styanax Gerousic Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Styanax Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax on a bright background.",
		Image = "StyanaxGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxBright",
		Name = "Styanax Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Styanax Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax on a dark background.",
		Image = "StyanaxGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxDark",
		Name = "Styanax Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Styanax In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "StyanaxInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageStyanaxInAction",
		Name = "Styanax In Action Glyph",
		Type = "Uncategorized"
	},
	["Styanax Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Styanax Prime on a bright background.",
		Image = "StyanaxPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageStyanaxPrimeBright",
		Name = "Styanax Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Styanax Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Styanax Prime on a dark background.",
		Image = "StyanaxPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageStyanaxPrimeDark",
		Name = "Styanax Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Styanax Synmora Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax Synmora on a bright background.",
		Image = "StyanaxSynmoraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxAltBBright",
		Name = "Styanax Synmora Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Styanax Synmora Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax Synmora on a dark background.",
		Image = "StyanaxSynmoraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxAltBDark",
		Name = "Styanax Synmora Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Styanax Tonatiuh Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Styanax Tonatiuh.",
		Image = "StyanaxTonatiuhGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageStyanaxDeluxe",
		Name = "Styanax Tonatiuh Glyph",
		Type = "Deluxe"
	},
	["SummerYuko Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "SummerYukoGlyphW24.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSummerYuko",
		Name = "SummerYuko Glyph",
		Type = "Creator"
	},
	["Summit1G Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Summit1GGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSummit1G",
		Name = "Summit1G Glyph",
		Type = "Creator"
	},
	["Sun Crest Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "SunCrestGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyJ",
		Name = "Sun Crest Glyph",
		Type = "Uncategorized"
	},
	["Suplex Kubrow Glyph"] = {
		CodexSecret = true,
		Description = "That's the bottom line 'cause Kubrow said so.",
		Image = "SuplexKubrowGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageDogDays2024Glyph",
		Name = "Suplex Kubrow Glyph",
		Type = "Seasonal"
	},
	["Surprise Ivara Glyph"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "SurpriseIvaraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphSurpriseIvara",
		Name = "Surprise Ivara Glyph",
		Type = "Uncategorized"
	},
	-- T
	["Tacticalpotato Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TacticalPotatoGlyphNew.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorTacticalPotato",
		Name = "Tacticalpotato Glyph",
		PromoCode = "TacticalPotato",
		Type = "Creator Promo"
	},
	["Tagfer Sketch Glyph"] = {
		CodexSecret = false,
		Description = "Present Loid's Tagfer sketch as a Glyph for all to see.",
		ExcludeFromCodex = true,
		Image = "TagferSketchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Events/EventGlyphCaviaTagfer",
		Name = "Tagfer Sketch Glyph",
		Type = "Event"
	},
	["Tanchan Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TanchanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorTanchan",
		Name = "Tanchan Glyph",
		PromoCode = "Tanchan",
		Type = "Creator Promo"
	},
	["Tau Bloom Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile, emblematic of your dedication to uncovering the true history of Tau.",
		Image = "TauBloomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/OldPeaceTeaserGlyph",
		Name = "Tau Bloom Glyph",
		Type = "Uncategorized"
	},
	["Tavier Corsair Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TavierCorsairGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTavierCorsair",
		Name = "Tavier Corsair Glyph",
		Type = "Creator"
	},
	["TBG Karu Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "TBGKaruGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTBGKaru",
		Name = "TBG Karu Glyph",
		PromoCode = "TBGKaru",
		Type = "Creator Promo"
	},
	["TCN Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TCNGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTCN",
		Name = "TCN Glyph",
		Type = "Creator"
	},
	["Teawrex Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TeawrexGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTeawrex",
		Name = "Teawrex Glyph",
		PromoCode = "Teawrex",
		Type = "Creator Promo"
	},
	["Techrot Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to represent the Techrot faction.",
		Image = "TechrotGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Factions/GlyphFactionTechrot",
		Name = "Techrot Glyph",
		Type = "Uncategorized"
	},
	["Temple Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Temple on a bright background.",
		Image = "TempleGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageTempleBright",
		Name = "Temple Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Temple Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Temple on a dark background.",
		Image = "TempleGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageTempleDark",
		Name = "Temple Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Temple Horns Glyph"] = {
		CodexSecret = true,
		Description = "A rocking Glyph for your profile.",
		Image = "TempleHornsGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/TempleSupporterGlyph",
		Name = "Temple Horns Glyph",
		Type = "Uncategorized"
	},
	["Temple Rockett Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Temple Rockett on a bright background.",
		Image = "TempleRockettGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageTempleAltBright",
		Name = "Temple Rockett Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Temple Rockett Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Temple Rockett on a dark background.",
		Image = "TempleRockettGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageTempleAltDark",
		Name = "Temple Rockett Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Ten Year Glyph"] = {
		CodexSecret = false,
		Description = "Display this Glyph in celebration of Warframe's tenth year.",
		Image = "TenYearGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2023MerchGlyph",
		Name = "Ten Year Glyph",
		Type = "Uncategorized"
	},
	["Tenno Defton Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TdeftonGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTdefton",
		Name = "Tenno Defton Glyph",
		Type = "Creator"
	},
	["Tenno Help Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoHelpGlyphW27.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTennoHelp",
		Name = "Tenno Help Glyph",
		Type = "Creator"
	},
	["Tenno Refractal Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TennoRefractalGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphMuckneyF",
		Name = "Tenno Refractal Glyph",
		Type = "Uncategorized"
	},
	["Tenno Translator Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TennoTranslatorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennoTranslator",
		Name = "Tenno Translator Glyph",
		Type = "Uncategorized"
	},
	["TennoBen Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TennoBen.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTennoBen",
		Name = "TennoBen Glyph",
		PromoCode = "TennoBen",
		Type = "Creator Promo"
	},
	["TennoCon 2017 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2017Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2017Glyph",
		Name = "TennoCon 2017 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2018 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2018Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2018Glyph",
		Name = "TennoCon 2018 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2019 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2019Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2019Glyph",
		Name = "TennoCon 2019 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2019 Grineer Security Glyph"] = {
		CodexSecret = false,
		Description = "Given to those who complete the TennoCon 2019 game activity.",
		ExcludeFromCodex = true,
		Image = "TennoCon2019GrineerSecurityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Gamification2019Glyph",
		Name = "TennoCon 2019 Grineer Security Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2019 Sanctuary Showcase Glyph"] = {
		CodexSecret = false,
		Description = "Given to those attending the Sanctuary Showcase gameshow at TennoCon 2019.",
		Image = "TennoCon2019SanctuaryShowcaseGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2019SimarisGlyph",
		Name = "TennoCon 2019 Sanctuary Showcase Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2020 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2020Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2020Glyph",
		Name = "TennoCon 2020 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2021 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2021Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2021Glyph",
		Name = "TennoCon 2021 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2021 Merch Glyph"] = {
		CodexSecret = false,
		Description = "Bonus item for purchasing the TennoCon 2021 Merch Pack.",
		Image = "TennoCon2021MerchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2021MerchGlyph",
		Name = "TennoCon 2021 Merch Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2022 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2022Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2022Glyph",
		Name = "TennoCon 2022 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2022 Merch Glyph"] = {
		CodexSecret = false,
		Description = "Bonus item for purchasing the TennoCon 2022 Merch Pack.",
		ExcludeFromCodex = true,
		Image = "TennoCon2022MerchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2022MerchGlyph",
		Name = "TennoCon 2022 Merch Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2023 - Best In Show Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning Best in Show in the TennoCon 2023 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2023-BestInShowAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2023BestInShowAwardGlyph",
		Name = "TennoCon 2023 - Best In Show Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2023 - Floofy Cuteness Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Floofy Cuteness Award in the TennoCon 2023 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2023-FloofyCutenessAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2023CutenessAwardGlyph",
		Name = "TennoCon 2023 - Floofy Cuteness Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2023 - Master Teasonai Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Master Teasonai Award in the TennoCon 2023 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2023-MasterTeasonaiAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2023BestPetAwardGlyph",
		Name = "TennoCon 2023 - Master Teasonai Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2023 - Ordis Punny Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Ordis Punny Award in the TennoCon 2023 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2023-OrdisPunnyAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2023FunniestAwardGlyph",
		Name = "TennoCon 2023 - Ordis Punny Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2023 - Solaris Workmanship Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Solaris Workmanship Award in the TennoCon 2023 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2023-SolarisWorkmanshipAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2023BestWorkmanshipAwardGlyph",
		Name = "TennoCon 2023 - Solaris Workmanship Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2023 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2023Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2023Glyph",
		Name = "TennoCon 2023 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2024 - Floofy Cuteness Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Floofy Cuteness Award in the TennoCon 2024 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2024-FloofyCutenessAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2024CutenessAwardGlyph",
		Name = "TennoCon 2024 - Floofy Cuteness Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2024 - Master Teasonai Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Master Teasonai Award in the TennoCon 2024 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2024-MasterTeasonaiAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2024BestPetAwardGlyph",
		Name = "TennoCon 2024 - Master Teasonai Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2024 - Ordis Punny Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Ordis Punny Award in the TennoCon 2024 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2024-OrdisPunnyAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2024FunniestAwardGlyph",
		Name = "TennoCon 2024 - Ordis Punny Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2024 - Orokin Gold Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Orokin Gold Award in the TennoCon 2024 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2024-OrokinGoldAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2024BestInShowAwardGlyph",
		Name = "TennoCon 2024 - Orokin Gold Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2024 - Solaris Workmanship Award Glyph"] = {
		CodexSecret = false,
		Description = "Congratulations on winning the Solaris Workmanship Award in the TennoCon 2024 Cosplay Contest!",
		ExcludeFromCodex = true,
		Image = "TennoCon2024-SolarisWorkmanshipAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2024BestWorkmanshipAwardGlyph",
		Name = "TennoCon 2024 - Solaris Workmanship Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2024 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TennoCon2024Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2024Glyph",
		Name = "TennoCon 2024 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2025 - 1st Place Glyph"] = {
		CodexSecret = true,
		Description = "Awarded to the first place cosplayer at TennoCon 2025.",
		Image = "TennoCon2025-1stPlaceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2025FirstPlaceAwardGlyph",
		Name = "TennoCon 2025 - 1st Place Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2025 - 2nd Place Glyph"] = {
		CodexSecret = true,
		Description = "Awarded to the second place cosplayer at TennoCon 2025.",
		Image = "TennoCon2025-2ndPlaceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2025SecondPlaceAwardGlyph",
		Name = "TennoCon 2025 - 2nd Place Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2025 - 3rd Place Glyph"] = {
		CodexSecret = true,
		Description = "Awarded to the third place cosplayer at TennoCon 2025.",
		Image = "TennoCon2025-3rdPlaceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2025ThirdPlaceAwardGlyph",
		Name = "TennoCon 2025 - 3rd Place Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2025 Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created to celebrate ten years of TennoCon in 2025.",
		Image = "TennoCon2025Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2025Glyph",
		Name = "TennoCon 2025 Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - 1st Place Glyph"] = {
		CodexSecret = true,
		Description = "Awarded to the first place cosplayer at TennoCon 2026.",
		Image = "TennoCon2026-1stPlaceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026FirstPlaceAwardGlyph",
		Name = "TennoCon 2026 - 1st Place Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - 2nd Place Glyph"] = {
		CodexSecret = true,
		Description = "Awarded to the second place cosplayer at TennoCon 2026.",
		Image = "TennoCon2026-2ndPlaceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026SecondPlaceAwardGlyph",
		Name = "TennoCon 2026 - 2nd Place Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - 3rd Place Glyph"] = {
		CodexSecret = true,
		Description = "Awarded to the third place cosplayer at TennoCon 2026.",
		Image = "TennoCon2026-3rdPlaceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026ThirdPlaceAwardGlyph",
		Name = "TennoCon 2026 - 3rd Place Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - Bombastic Performance Award Glyph"] = {
		CodexSecret = true,
		Description = "This award recognizes a Cosplay with an outstanding on-stage performance.",
		Image = "TennoCon2026-BombasticPerformanceAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026BombasticAwardGlyph",
		Name = "TennoCon 2026 - Bombastic Performance Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - Lotus' Choice Award Glyph"] = {
		CodexSecret = true,
		Description = "This award recognizes a Cosplay chosen by judges as a strong overall entry.",
		Image = "TennoCon2026-Lotus'ChoiceAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026LotusChoiceAwardGlyph",
		Name = "TennoCon 2026 - Lotus' Choice Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - Orokin Gold Award Glyph"] = {
		CodexSecret = true,
		Description = "This award is for a person who created an exceptional Cosplay in the non-competitive category.",
		Image = "TennoCon2026-OrokinGoldAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026OrokinGoldAwardGlyph",
		Name = "TennoCon 2026 - Orokin Gold Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - Ostron Ingenuity Award Glyph"] = {
		CodexSecret = true,
		Description = "This award recognizes creative use of materials and interpretation of the Cosplay's subject matter!",
		Image = "TennoCon2026-OstronIngenuityAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026OstronIngenuityAwardGlyph",
		Name = "TennoCon 2026 - Ostron Ingenuity Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 - Solaris Worksmanship Award Glyph"] = {
		CodexSecret = true,
		Description = "This award recognizes a Cosplay with primo workmanship. ",
		Image = "TennoCon2026-SolarisWorksmanshipAwardGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026BestWorkmanshipAwardGlyph",
		Name = "TennoCon 2026 - Solaris Worksmanship Award Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 Community Art Showcase Glyph"] = {
		CodexSecret = true,
		Description = "Thank you for your contributions to the TennoCon 2026 Community Art Showcase. ",
		Image = "TennoCon2026CommunityArtShowcaseGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026CommunityArtShowcaseGlyph",
		Name = "TennoCon 2026 Community Art Showcase Glyph",
		Type = "TennoCon"
	},
	["TennoCon 2026 Glyph"] = {
		CodexSecret = true,
		Description = "A glyph created to celebrate eleven years of TennoCon.",
		Image = "TennoCon2026Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2026Glyph",
		Name = "TennoCon 2026 Glyph",
		Type = "TennoCon"
	},
	["TennoCon CRT Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "TennoConCRTGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2024GlyphAlt",
		Name = "TennoCon CRT Glyph",
		Type = "TennoCon"
	},
	["TennoGen Decennial Glyph"] = {
		CodexSecret = true,
		Description = "A glyph celebrating ten years of TennoGen artistry. ",
		Image = "TennoGenDecennialGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTennoGen10Year",
		Name = "TennoGen Decennial Glyph",
		Type = "Creator"
	},
	["TennoGen Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TennoGenGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTennoGen",
		Name = "TennoGen Glyph",
		Type = "Creator"
	},
	["TennoTrivia 2020 Glyph"] = {
		CodexSecret = false,
		Description = "Given to those attending TennoTrivia at TennoCon 2020.",
		Image = "TennoTrivia2020Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TennoCon2020SimarisGlyph",
		Name = "TennoTrivia 2020 Glyph",
		Type = "Uncategorized"
	},
	["TennoVIP 2025 Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for VIP Tenno.",
		Image = "TennoVIP2025Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennoVIP2Glyph",
		Name = "TennoVIP 2025 Glyph",
		Type = "Uncategorized"
	},
	["TennoVIP East Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for VIP Tenno.",
		Image = "TennoVIPEastGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennoVIP",
		Name = "TennoVIP East Glyph",
		Type = "Uncategorized"
	},
	["TennoVIP Glyph 2026"] = {
		CodexSecret = true,
		Description = "A Glyph for VIP Tenno.",
		Image = "TennoVIPGlyph2026.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennoVIP2026Glyph",
		Name = "TennoVIP Glyph 2026",
		Type = "Uncategorized"
	},
	["TennoVIP Xi'an 2026 Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for VIP Tenno.",
		Image = "TennoVIPXi'an2026Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTennoVIPXian2026Glpyh",
		Name = "TennoVIP Xi'an 2026 Glyph",
		Type = "Uncategorized"
	},
	["Teshin Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TeshinGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTeshinVed",
		Name = "Teshin Glyph",
		Type = "Uncategorized"
	},
	["The Beast Glyph"] = {
		CodexSecret = true,
		Description = "A prize-winning glyph, designed by Dynline.",
		Image = "TheBeastGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTennogenDynline",
		Name = "The Beast Glyph",
		Type = "TennoGen"
	},
	["The Fablemaster Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile featuring Amir's Fables & Frontiers character. Created by community artist ZliDe.",
		Image = "TheFablemasterGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveAmirArcaneTricksterGlyph",
		Name = "The Fablemaster Glyph",
		Type = "Uncategorized"
	},
	["The Hekholder Glyph"] = {
		CodexSecret = true,
		Description = "Its creator deeply regrets having come up with it in the first place.\r\n\r\nFrom an ill-fated Fables & Frontiers adventure.",
		Image = "TheHekholderGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveHekHolderGlyph",
		Name = "The Hekholder Glyph",
		Type = "Uncategorized"
	},
	["The Jackal Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of the Jackal",
		Image = "TheJackalGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageCorpusJackal",
		Name = "The Jackal Glyph",
		Type = "Uncategorized"
	},
	["The Lotus Glyph"] = {
		CodexSecret = true,
		Description = "A prize-winning glyph, designed by Inkary.",
		Image = "TheLotusGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTennogenInkary",
		Name = "The Lotus Glyph",
		Type = "TennoGen"
	},
	["The Noodlecube Glyph"] = {
		CodexSecret = true,
		Description = "It's jiggly. It's square. It didn't even have time to make an appearance, but we love its little face anyway.\r\n\r\nFrom an ill-fated Fables & Frontiers adventure.",
		Image = "TheNoodlecubeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveNoodleCubeGlyph",
		Name = "The Noodlecube Glyph",
		Type = "Uncategorized"
	},
	["The Orodragon Glyph"] = {
		CodexSecret = true,
		Description = "Big. Red. Has the turning radius of a 1967 Cross Unyvers 500.\r\n\r\nFrom an ill-fated Fables & Frontiers adventure. ",
		Image = "TheOrodragonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightwaveOroDragonGlyph",
		Name = "The Orodragon Glyph",
		Type = "Uncategorized"
	},
	["The Stalker Glyph"] = {
		CodexSecret = true,
		Description = "A prize-winning glyph, designed by Sharksteeth.",
		Image = "TheStalkerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTennogenSharksteeth",
		Name = "The Stalker Glyph",
		Type = "TennoGen"
	},
	["TheDorTip Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TheDorTipGlyphW10.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTheDorTip",
		Name = "TheDorTip Glyph",
		Type = "Creator"
	},
	["TheGamio Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "TheGamioGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTheGamio",
		Name = "TheGamio Glyph",
		PromoCode = "TheGamio",
		Type = "Creator Promo"
	},
	["TheLadyEgo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TheLadyEgoGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTheLadyEgo",
		Name = "TheLadyEgo Glyph",
		Type = "Creator"
	},
	["ThePandaN8 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Thepanda8Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageThePandaNEight",
		Name = "ThePandaN8 Glyph",
		PromoCode = "Thepanda8",
		Type = "Creator Promo"
	},
	["TheReaperHunter Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TheReaperHunterGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTheReaperHunter",
		Name = "TheReaperHunter Glyph",
		Type = "Creator"
	},
	["Thrax Tennobaum Glyph"] = {
		CodexSecret = true,
		Description = "By royal order of his majesty Dominus Thrax, all shall have a merry Tennobaum.",
		Image = "ThraxTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Xmas2023ThraxGlyph",
		Name = "Thrax Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["Threshcone Varna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ThreshconeVarnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageThreshconeKawaii",
		Name = "Threshcone Varna Glyph",
		Type = "Uncategorized"
	},
	["Tiberon Obsidian Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TiberonObsidianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageDrakeRifle",
		Name = "Tiberon Obsidian Glyph",
		Type = "Uncategorized"
	},
	["TinBears Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TinBearsGlyphW22.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTinBears",
		Name = "TinBears Glyph",
		PromoCode = "TinBears",
		Type = "Creator Promo"
	},
	["TioMario Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TioMarioGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTioMario",
		Name = "TioMario Glyph",
		PromoCode = "TioMario",
		Type = "Creator Promo"
	},
	["TioRamon Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TioRamonGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTioRamon",
		Name = "TioRamon Glyph",
		PromoCode = "TioRamon",
		Type = "Creator Promo"
	},
	["Titania Aurai Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Titania Aurai on a bright background.",
		Image = "TitaniaAuraiGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTitaniaAltBright",
		Name = "Titania Aurai Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Titania Aurai Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TitaniaAuraiGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTitaniaAltDark",
		Name = "Titania Aurai Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Titania Donann Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Titania Donann.",
		Image = "TitaniaDonannGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageTitaniaDeluxeII",
		Name = "Titania Donann Glyph",
		Type = "Deluxe"
	},
	["Titania Empress Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Titania Empress.",
		ExcludeFromCodex = true,
		Image = "TitaniaEmpressGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTitaniaDeluxe",
		Name = "Titania Empress Glyph",
		Type = "Deluxe"
	},
	["Titania Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Titania on a bright background.",
		Image = "TitaniaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTitaniaBright",
		Name = "Titania Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Titania Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Titania on a dark background.",
		Image = "TitaniaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTitaniaDark",
		Name = "Titania Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Titania Prime Glyph - Bright"] = {
		CodexSecret = false,
		Description = "A glyph depicting Titania Prime on a bright background.",
		Image = "TitaniaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTitaniaPrimeBright",
		Name = "Titania Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Titania Prime Glyph - Dark"] = {
		CodexSecret = false,
		Description = "A glyph depicting Titania Prime on a dark background.",
		Image = "TitaniaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTitaniaPrimeDark",
		Name = "Titania Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Toasted TV Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ToastedTVGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageToastedTV",
		Name = "Toasted TV Glyph",
		Type = "Creator"
	},
	["Top Hat & Monocle Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TophatMonocleGlyphW25.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageSzczebrzeszyniarz",
		Name = "Top Hat & Monocle Glyph",
		Type = "Creator"
	},
	["Torkie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TorkieGlyphW18.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTorkie",
		Name = "Torkie Glyph",
		Type = "Creator"
	},
	["TotalN3wb Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TotalN3wbGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageDayTotalN3wb",
		Name = "TotalN3wb Glyph",
		PromoCode = "TotalN3wb",
		Type = "Creator Promo"
	},
	["Toyou Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ToYouGlyphW5.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageToYou",
		Name = "Toyou Glyph",
		Type = "Creator"
	},
	["TrainsyTV Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TrainsyTvGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTrainsyTv",
		Name = "TrainsyTV Glyph",
		Type = "Creator"
	},
	["Transfigure Glyph"] = {
		CodexSecret = true,
		Description = "A prize-winning glyph, designed by Fabpsi.",
		Image = "TransfigureGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTennogenFabpsi",
		Name = "Transfigure Glyph",
		Type = "TennoGen"
	},
	["Trash Frame Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "TrashFrameGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTrashFrame",
		Name = "Trash Frame Glyph",
		PromoCode = "TrashFrame",
		Type = "Creator Promo"
	},
	["Triburos Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TriburosGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTriburos",
		Name = "Triburos Glyph",
		PromoCode = "Triburos",
		Type = "Creator Promo"
	},
	["Trick Or Ballas Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "TrickOrBallasGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019TrickOrBalas",
		Name = "Trick Or Ballas Glyph",
		Type = "Seasonal"
	},
	["Trinity Aura Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity Aura on a bright background.",
		Image = "TrinityAuraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityAuraBright",
		Name = "Trinity Aura Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Trinity Aura Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity Aura on a dark background.",
		Image = "TrinityAuraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityAuraDark",
		Name = "Trinity Aura Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Trinity Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Trinity Warframe.",
		Image = "TrinityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem3",
		Name = "Trinity Glyph",
		Type = "Uncategorized"
	},
	["Trinity Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity on a bright background.",
		Image = "TrinityGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityBright",
		Name = "Trinity Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Trinity Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity on a dark background.",
		Image = "TrinityGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityDark",
		Name = "Trinity Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Trinity in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TrinityinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTrinityAction",
		Name = "Trinity in Action Glyph",
		Type = "Uncategorized"
	},
	["Trinity Meridian Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity Meridian on a bright background.",
		Image = "TrinityMeridianGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityMeridianBright",
		Name = "Trinity Meridian Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Trinity Meridian Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity Meridian on a dark background.",
		Image = "TrinityMeridianGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityMeridianDark",
		Name = "Trinity Meridian Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Trinity Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity Prime on a bright background.",
		Image = "TrinityPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityPrimeBright",
		Name = "Trinity Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Trinity Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity Prime on a dark background.",
		Image = "TrinityPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityPrimeDark",
		Name = "Trinity Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Trinity Strega Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Trinity Strega.",
		Image = "TrinityStregaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrinityDeluxe",
		Name = "Trinity Strega Glyph",
		Type = "Deluxe"
	},
	["Trys_mj Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TrysmjGlyphW22.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTrysmj",
		Name = "Trys_mj Glyph",
		Type = "Creator"
	},
	["Twila Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TwilaGlyphW26.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTwila",
		Name = "Twila Glyph",
		PromoCode = "Twila",
		Type = "Creator Promo"
	},
	["TyFighter559 Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "TyFighterGlyphW15.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTyFighter",
		Name = "TyFighter559 Glyph",
		Type = "Creator"
	},
	["Tygastripe Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "TygastripeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTygastripe",
		Name = "Tygastripe Glyph",
		Type = "Creator"
	},
	["Tyl Regor Genes Glyph"] = {
		CodexSecret = true,
		Description = "A glyph of Tyl Regor sporting a new look. He finally got his jeans. Created by Community artist Searyn.",
		Image = "TylRegorGenesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageTylRegorGenesGlyph",
		Name = "Tyl Regor Genes Glyph",
		Type = "Uncategorized"
	},
	-- U
	["Umbra in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "UmbrainActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageUmbraAction",
		Name = "Umbra in Action Glyph",
		Type = "Uncategorized"
	},
	["Uncle Cat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "UncleCatGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageUncleCat",
		Name = "Uncle Cat Glyph",
		Type = "Creator"
	},
	["Unreal Tournament Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "UnrealTournamentGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageUnrealTournament",
		Name = "Unreal Tournament Glyph",
		Type = "Uncategorized"
	},
	["UnrealYuki Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "UnrealYukiGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageUnrealYuki",
		Name = "UnrealYuki Glyph",
		PromoCode = "UnrealYuki",
		Type = "Creator Promo"
	},
	["UpsideDownSmore Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "UpsideDownSmoreGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageUpsideDownSmore",
		Name = "UpsideDownSmore Glyph",
		PromoCode = "UpsideDownSmore",
		Type = "Creator Promo"
	},
	["UreiFen Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "UreiFenGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageUreiFen",
		Name = "UreiFen Glyph",
		PromoCode = "UreiFen",
		Type = "Creator Promo"
	},
	["Uriel Asmodion Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Uriel Asmodion on a bright background.",
		Image = "UrielAsmodionGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageUrielAltBright",
		Name = "Uriel Asmodion Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Uriel Asmodion Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Uriel Asmodion on a dark background.",
		Image = "UrielAsmodionGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageUrielAltDark",
		Name = "Uriel Asmodion Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Uriel Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Uriel on a bright background.",
		Image = "UrielGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageUrielBright",
		Name = "Uriel Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Uriel Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Uriel on a dark background.",
		Image = "UrielGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageUrielDark",
		Name = "Uriel Glyph - Dark",
		Type = "Warframe - Dark"
	},
	-- V
	["Vala Community Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by FrostyNovaPrime.",
		ExcludeFromCodex = true,
		Image = "ValaCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValaCommunity",
		Name = "Vala Community Glyph",
		Type = "Uncategorized"
	},
	["Valkyr Bastet Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr Bastet on a bright background.",
		Image = "ValkyrBastetGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrBastetBright",
		Name = "Valkyr Bastet Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Valkyr Bastet Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr Bastet on a dark background.",
		Image = "ValkyrBastetGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrBastetDark",
		Name = "Valkyr Bastet Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Valkyr Carnivex Glyph"] = {
		CodexSecret = false,
		Description = "A glyph depicting Valkyr Carnivex.",
		Image = "ValkyrCarnivexGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageValkyrDeluxeB",
		Name = "Valkyr Carnivex Glyph",
		Type = "Uncategorized"
	},
	["Valkyr Gersemi Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr Gersemi.",
		Image = "ValkyrGersemiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrDeluxe",
		Name = "Valkyr Gersemi Glyph",
		Type = "Deluxe"
	},
	["Valkyr Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr on a bright background.",
		Image = "ValkyrGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrBright",
		Name = "Valkyr Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Valkyr Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr on a dark background.",
		Image = "ValkyrGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrDark",
		Name = "Valkyr Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Valkyr Heirloom Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that celebrates Valkyr's legacy.",
		Image = "ValkyrHeirloomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/HeirloomValkyrGlyph",
		Name = "Valkyr Heirloom Glyph",
		Type = "Uncategorized"
	},
	["Valkyr in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ValkyrinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageValkyrAction",
		Name = "Valkyr in Action Glyph",
		Type = "Uncategorized"
	},
	["Valkyr Kara Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr Kara on a bright background.",
		Image = "ValkyrKaraGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrKaraBright",
		Name = "Valkyr Kara Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Valkyr Kara Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr Kara on a dark background.",
		Image = "ValkyrKaraGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrKaraDark",
		Name = "Valkyr Kara Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Valkyr Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr Prime on a bright background.",
		Image = "ValkyrPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrPrimeBright",
		Name = "Valkyr Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Valkyr Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Valkyr Prime on a dark background.",
		Image = "ValkyrPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageValkyrPrimeDark",
		Name = "Valkyr Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Vamppy Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VamppireGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVamppire",
		Name = "Vamppy Glyph",
		PromoCode = "Vamppire",
		Type = "Creator Promo"
	},
	["Vanthesque Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "VanthesqueGlyphW24.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVanthesque",
		Name = "Vanthesque Glyph",
		Type = "Creator"
	},
	["Vanva Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VanvaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVitruvianGlyphB",
		Name = "Vanva Glyph",
		Type = "Uncategorized"
	},
	["Varlinator Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VarlinatorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVarlinator",
		Name = "Varlinator Glyph",
		PromoCode = "Varlinator",
		Type = "Creator Promo"
	},
	["Vash Cowaii Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VashCowaiiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVashCowaii",
		Name = "Vash Cowaii Glyph",
		PromoCode = "VashCowaii",
		Type = "Creator Promo"
	},
	["Vashka Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VashkaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVashka",
		Name = "Vashka Glyph",
		Type = "Creator"
	},
	["Vauban Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Anavi_Ivy.",
		Image = "VaubanAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVaubanAccoladeGlyph",
		Name = "Vauban Accolade Glyph",
		Type = "Accolade"
	},
	["Vauban Armistice Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Armistice on a bright background.",
		Image = "VaubanArmisticeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperSoldierBright",
		Name = "Vauban Armistice Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Vauban Armistice Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Armistice on a dark background.",
		Image = "VaubanArmisticeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperSoldierDark",
		Name = "Vauban Armistice Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Vauban Citadel Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Citadel.",
		Image = "VaubanCitadelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVaubanDeluxe",
		Name = "Vauban Citadel Glyph",
		Type = "Deluxe"
	},
	["Vauban Esprit Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Esprit on a bright background.",
		Image = "VaubanEspritGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperAltBright",
		Name = "Vauban Esprit Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Vauban Esprit Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Esprit on a dark background.",
		Image = "VaubanEspritGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperAltDark",
		Name = "Vauban Esprit Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Vauban Gambit Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Gambit on a bright background.",
		Image = "VaubanGambitGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperGambitBright",
		Name = "Vauban Gambit Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Vauban Gambit Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Gambit on a dark background.",
		Image = "VaubanGambitGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperGambitDark",
		Name = "Vauban Gambit Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Vauban Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban on a bright background.",
		Image = "VaubanGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperBright",
		Name = "Vauban Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Vauban Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban on a dark background.",
		Image = "VaubanGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTrapperDark",
		Name = "Vauban Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Vauban Heirloom Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that celebrates Vauban's legacy.",
		Image = "VaubanHeirloomGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/HeirloomVaubanGlyph",
		Name = "Vauban Heirloom Glyph",
		Type = "Uncategorized"
	},
	["Vauban Heirloom Tondo Glyph"] = {
		CodexSecret = true,
		Description = "A glyph that immortalizes Vauban’s legacy.",
		ExcludeFromCodex = true,
		Image = "VaubanHeirloomTondoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/HeirloomVaubanGlyphSumo",
		Name = "Vauban Heirloom Tondo Glyph",
		Type = "Uncategorized"
	},
	["Vauban in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VaubaninActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVaubanAction",
		Name = "Vauban in Action Glyph",
		Type = "Uncategorized"
	},
	["Vauban Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Prime on a bright background.",
		Image = "VaubanPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVaubanPrimeBright",
		Name = "Vauban Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Vauban Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Vauban Prime on a dark background.",
		Image = "VaubanPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVaubanPrimeDark",
		Name = "Vauban Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["VecToR Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VecToRGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVecToR",
		Name = "VecToR Glyph",
		Type = "Creator"
	},
	["Velimir Pixel Glyph"] = {
		CodexSecret = true,
		Description = "Celebrate 1999's distinctive screen style with this glyph portraying Velimir, the Frost protoframe!",
		Image = "VelimirPixelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImagePixelVelimir",
		Name = "Velimir Pixel Glyph",
		Type = "Uncategorized"
	},
	["Venters Burn Warning Glyph"] = {
		CodexSecret = true,
		Description = "Designer Glyph by renowned fantasy artist and Frost-main, Pete Venters.",
		Image = "VentersBurnWarningGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerVentersEmber",
		Name = "Venters Burn Warning Glyph",
		Type = "Uncategorized"
	},
	["Venters Disco Ball o'Death Glyph"] = {
		CodexSecret = true,
		Description = "Designer Glyph by renowned fantasy artist and Frost-main, Pete Venters.",
		Image = "VentersDiscoBallo'DeathGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerVentersMirage",
		Name = "Venters Disco Ball o'Death Glyph",
		Type = "Uncategorized"
	},
	["Venters Face-Blasting Stream Glyph"] = {
		CodexSecret = true,
		Description = "Designer Glyph by renowned fantasy artist and Frost-main, Pete Venters.",
		Image = "VentersFace-BlastingStreamGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerVentersRegor",
		Name = "Venters Face-Blasting Stream Glyph",
		Type = "Uncategorized"
	},
	["Venters Glistening Magnificence Glyph"] = {
		CodexSecret = true,
		Description = "Designer Glyph by renowned fantasy artist and Frost-main, Pete Venters.",
		Image = "VentersGlisteningMagnificenceGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerVentersHek",
		Name = "Venters Glistening Magnificence Glyph",
		Type = "Uncategorized"
	},
	["Venters Headbanger Glyph"] = {
		CodexSecret = true,
		Description = "Designer Glyph by renowned fantasy artist and Frost-main, Pete Venters.",
		Image = "VentersHeadbangerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerVentersAtlas",
		Name = "Venters Headbanger Glyph",
		Type = "Uncategorized"
	},
	["Venters Shocker Glyph"] = {
		CodexSecret = true,
		Description = "Designer Glyph by renowned fantasy artist and Frost-main, Pete Venters.",
		Image = "VentersShockerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphDesignerVentersVolt",
		Name = "Venters Shocker Glyph",
		Type = "Uncategorized"
	},
	["Veridos Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VeridosGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Conservation/AvatarImageEidolonGem",
		Name = "Veridos Glyph",
		Type = "Uncategorized"
	},
	["Vernoc Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VernocGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVernoc",
		Name = "Vernoc Glyph",
		PromoCode = "Vernoc",
		Type = "Creator Promo"
	},
	["Veroz73 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Veroz73Glyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVeroz",
		Name = "Veroz73 Glyph",
		Type = "Creator"
	},
	["Verv Loki Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VervLokiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageLokiActionTwitch",
		Name = "Verv Loki Glyph",
		Type = "Uncategorized"
	},
	["Veso-R Tennobaum Glyph"] = {
		CodexSecret = false,
		Description = "The look of a Nutcracker for a skilled Corpus Tech hacker.",
		Image = "Veso-RTennobaumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Xmas2021NutcorpusGlyph",
		Name = "Veso-R Tennobaum Glyph",
		Type = "Uncategorized"
	},
	["ViceroyCyndr Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ViceroyCyndr.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageViceroyCyndr",
		Name = "ViceroyCyndr Glyph",
		PromoCode = "ViceroyCyndr",
		Type = "Creator Promo"
	},
	["VikHayes Partner Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VikHayesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCleoNaturin",
		Name = "VikHayes Partner Glyph",
		PromoCode = "VikHayes",
		Type = "Creator Promo"
	},
	["Vladislava Lynx Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VladislavaLynxGlyphW9.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVladislavaLynx",
		Name = "Vladislava Lynx Glyph",
		Type = "Creator"
	},
	["Vnorberto Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VnorbertoGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVnorberto",
		Name = "Vnorberto Glyph",
		Type = "Creator"
	},
	["Void Angel Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VoidAngelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVoidAngelBaro",
		Name = "Void Angel Glyph",
		Type = "Baro"
	},
	["Void Mirror Glyph"] = {
		CodexSecret = true,
		Description = "Few dare venture through the mirror, fewer still talk of what they saw on the other side.",
		ExcludeFromCodex = true,
		Image = "VoidMirrorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphErisTennocon2020Gate",
		Name = "Void Mirror Glyph",
		Type = "TennoCon"
	},
	["Void Moon Glyph"] = {
		CodexSecret = true,
		Description = "Locked in constant battle, this monster brings darkness to Deimos every day, a cruel parody of night.",
		ExcludeFromCodex = true,
		Image = "VoidMoonGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageGlyphErisTennocon2020Bird",
		Name = "Void Moon Glyph",
		Type = "TennoCon"
	},
	["VoidFissureBR Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VoidFissureBRGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVoidFissureBR",
		Name = "VoidFissureBR Glyph",
		PromoCode = "VoidFissureBR",
		Type = "Creator Promo"
	},
	["Voidrig In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VoidrigInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVoidrigAction",
		Name = "Voidrig In Action Glyph",
		Type = "Uncategorized"
	},
	["Voli Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VoliGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVoli",
		Name = "Voli Glyph",
		PromoCode = "Voli",
		Type = "Creator Promo"
	},
	["Volkeris Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VolkerisGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVolkeris",
		Name = "Volkeris Glyph",
		Type = "Creator"
	},
	["Volt Electrolyst Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Electrolyst.",
		Image = "VoltElectrolystGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageVoltDeluxeB",
		Name = "Volt Electrolyst Glyph",
		Type = "Uncategorized"
	},
	["Volt Glyph"] = {
		CodexSecret = true,
		Description = "Glyph portraying the Volt Warframe.",
		Image = "VoltGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageItem2",
		Name = "Volt Glyph",
		Type = "Uncategorized"
	},
	["Volt Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt on a bright background.",
		Image = "VoltGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltBright",
		Name = "Volt Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Volt Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt on a dark background.",
		Image = "VoltGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltDark",
		Name = "Volt Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Volt in Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VoltinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVoltAction",
		Name = "Volt in Action Glyph",
		Type = "Uncategorized"
	},
	["Volt Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Prime on a bright background.",
		Image = "VoltPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltPrimeBright",
		Name = "Volt Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Volt Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Prime on a dark background.",
		Image = "VoltPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltPrimeDark",
		Name = "Volt Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Volt Proto Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Proto.",
		Image = "VoltProtoGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltDeluxe",
		Name = "Volt Proto Glyph",
		Type = "Deluxe"
	},
	["Volt Pulse Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Pulse on a bright background.",
		Image = "VoltPulseGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltPulseBright",
		Name = "Volt Pulse Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Volt Pulse Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Pulse on a dark background.",
		Image = "VoltPulseGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltPulseDark",
		Name = "Volt Pulse Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Volt Storm Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Storm on a bright background.",
		Image = "VoltStormGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltStormBright",
		Name = "Volt Storm Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Volt Storm Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Volt Storm on a dark background.",
		Image = "VoltStormGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageVoltStormDark",
		Name = "Volt Storm Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["VoltTheHero Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VoltTheHeroGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVoltTheHero",
		Name = "VoltTheHero Glyph",
		PromoCode = "VoltTheHero",
		Type = "Creator Promo"
	},
	["Vome Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "VomeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemVomeGlyph",
		Name = "Vome Glyph",
		Type = "Uncategorized"
	},
	["Vome-Fass Glyph"] = {
		CodexSecret = true,
		Description = "The heart of Deimos, twined around with the twin wyrms Vome and Fass. Who can say for how long their bitter, murderous rivalry will last?",
		ExcludeFromCodex = true,
		Image = "Vome-FassGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TwinSnakesGlyph",
		Name = "Vome-Fass Glyph",
		Type = "Uncategorized"
	},
	["Vor Recall Glyph"] = {
		CodexSecret = true,
		Description = "A glyph awarded to those who fought Captain Vor during Recall: Ten-Zero.",
		ExcludeFromCodex = true,
		Image = "VorRecallGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/TenYearAnniversaryWeek1Glyph",
		Name = "Vor Recall Glyph",
		Type = "Uncategorized"
	},
	["Vor Varna Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VorVarnaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageVorKawaii",
		Name = "Vor Varna Glyph",
		Type = "Uncategorized"
	},
	["VorticoSeline75 Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VorticoselineGlyphW20.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageVorticoseline",
		Name = "VorticoSeline75 Glyph",
		Type = "Creator"
	},
	["Voruna Anukas Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Voruna Anukas on a bright background.",
		Image = "VorunaAnukasGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageVorunaAltBright",
		Name = "Voruna Anukas Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Voruna Anukas Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Voruna Anukas on a dark background.",
		Image = "VorunaAnukasGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageVorunaAltDark",
		Name = "Voruna Anukas Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Voruna Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Voruna on a bright background.",
		Image = "VorunaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageVorunaBright",
		Name = "Voruna Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Voruna Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Voruna on a dark background.",
		Image = "VorunaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageVorunaDark",
		Name = "Voruna Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Voruna In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VorunaInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/VorunaActionGlyph",
		Name = "Voruna In Action Glyph",
		Type = "Uncategorized"
	},
	["Voruna Medeina Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Voruna Medeina.",
		Image = "VorunaMedeinaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageVorunaDeluxe",
		Name = "Voruna Medeina Glyph",
		Type = "Deluxe"
	},
	["Voruna Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Voruna Prime on a bright background.",
		Image = "VorunaPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageVorunaPrimeBright",
		Name = "Voruna Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Voruna Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Voruna Prime on a dark background.",
		Image = "VorunaPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageVorunaPrimeDark",
		Name = "Voruna Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Voruna Prime Massacre Glyph"] = {
		CodexSecret = true,
		Description = "The Ghoulsaw isn't necessary, but it is a lot of fun. A glyph for your profile.",
		Image = "VorunaPrimeMassacreGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2026VorunaGlyph",
		Name = "Voruna Prime Massacre Glyph",
		Type = "Seasonal"
	},
	["VVhite Angel Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "VVhite AngelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorVVhiteAngel",
		Name = "VVhite Angel Glyph",
		PromoCode = "VVhiteAngel",
		Type = "Creator Promo"
	},
	-- W
	["WalterDV Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "WalterDVGlyphW27.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWalterDV",
		Name = "WalterDV Glyph",
		PromoCode = "WalterDV",
		Type = "Creator Promo"
	},
	["Wanderbots Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WanderbotsGlyphW14.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWanderbots",
		Name = "Wanderbots Glyph",
		PromoCode = "Wanderbots",
		Type = "Creator Promo"
	},
	["Warframe Community Discord Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WarframeCommunityDiscordGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageCommunityDiscord",
		Name = "Warframe Community Discord Glyph",
		Type = "Creator"
	},
	["Warframe Creator Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WarframeCreatorGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePartnerUpdated",
		Name = "Warframe Creator Glyph",
		Type = "Creator"
	},
	["Warframe Madness Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WarframeMadnessNewGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWarframeMadness",
		Name = "Warframe Madness Glyph",
		PromoCode = "VAMP6X6X6X",
		Type = "Creator Promo"
	},
	["Warframe Mobile Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "WarframeMobileGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageExcaliburMobile",
		Name = "Warframe Mobile Glyph",
		Type = "Uncategorized"
	},
	["Warframe Partner Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WarframePartnerGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePartner",
		Name = "Warframe Partner Glyph",
		Type = "Creator"
	},
	["Warframe Partner Mug Glyph"] = {
		CodexSecret = true,
		Description = "An exclusive Glyph for Warframe Partners far away.",
		Image = "WarframePartnerMugGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagePartnerMug",
		Name = "Warframe Partner Mug Glyph",
		Type = "Creator"
	},
	["Warframe Runway Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "WarframeRunwayGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWarframeRunway",
		Name = "Warframe Runway Glyph",
		Type = "Creator"
	},
	["Warframe Wiki Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "WarframeWikiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageTennoChronicler",
		Name = "Warframe Wiki Glyph",
		Type = "Creator"
	},
	["Warframe x Madrinas Glyph"] = {
		CodexSecret = true,
		Description = "Stay hydrated, Tenno!",
		Image = "WarframexMadrinasGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageMadrinas",
		Name = "Warframe x Madrinas Glyph",
		Type = "Uncategorized"
	},
	["WarframeFanChannel Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WarframeFanChannelGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWarframeFanChannel",
		Name = "WarframeFanChannel Glyph",
		Type = "Creator"
	},
	["WarframeFlo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WarframeFloGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWarframeFlo",
		Name = "WarframeFlo Glyph",
		Type = "Creator"
	},
	["WarframeReliquary Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WarframeReliquaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWarframeReliquary",
		Name = "WarframeReliquary Glyph",
		Type = "Creator"
	},
	["WD_Tortoise Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "Wd_tortoiseGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWDTortoise",
		Name = "WD_Tortoise Glyph",
		PromoCode = "Tortoise",
		Type = "Creator Promo"
	},
	["WealWest Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WealwestGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWealWest",
		Name = "WealWest Glyph",
		PromoCode = "WealWest",
		Type = "Creator Promo"
	},
	["Werefested Glyph"] = {
		CodexSecret = true,
		Description = "A morbidly festive glyph.",
		Image = "WerefestedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/Halloween2019Werefested",
		Name = "Werefested Glyph",
		Type = "Seasonal"
	},
	["Whiskey Cat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WhiskeyCatGlyphW11.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWhiskeyCat",
		Name = "Whiskey Cat Glyph",
		Type = "Creator"
	},
	["WidescreenJohn Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "WidescreenJohnGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWidescreenJohn",
		Name = "WidescreenJohn Glyph",
		PromoCode = "WideScreenJohn",
		Type = "Creator Promo"
	},
	["Winter Glyph I"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinterB2016A",
		Name = "Winter Glyph I",
		Type = "Uncategorized"
	},
	["Winter Glyph II"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinterB2016B",
		Name = "Winter Glyph II",
		Type = "Uncategorized"
	},
	["Winter Glyph III"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinterB2016C",
		Name = "Winter Glyph III",
		Type = "Uncategorized"
	},
	["Winter Glyph IV"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphIV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinterB2016D",
		Name = "Winter Glyph IV",
		Type = "Uncategorized"
	},
	["Winter Glyph IX"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphIX.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2017B",
		Name = "Winter Glyph IX",
		Type = "Uncategorized"
	},
	["Winter Glyph V"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinterB2016E",
		Name = "Winter Glyph V",
		Type = "Uncategorized"
	},
	["Winter Glyph VI"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphVI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinterB2016F",
		Name = "Winter Glyph VI",
		Type = "Uncategorized"
	},
	["Winter Glyph VII"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphVII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinterB2016G",
		Name = "Winter Glyph VII",
		Type = "Uncategorized"
	},
	["Winter Glyph VIII"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphVIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2017A",
		Name = "Winter Glyph VIII",
		Type = "Uncategorized"
	},
	["Winter Glyph X"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphX.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2017C",
		Name = "Winter Glyph X",
		Type = "Uncategorized"
	},
	["Winter Glyph XI"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2017D",
		Name = "Winter Glyph XI",
		Type = "Uncategorized"
	},
	["Winter Glyph XII"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2017E",
		Name = "Winter Glyph XII",
		Type = "Uncategorized"
	},
	["Winter Glyph XIII"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2017F",
		Name = "Winter Glyph XIII",
		Type = "Uncategorized"
	},
	["Winter Glyph XIV"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXIV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2018A",
		Name = "Winter Glyph XIV",
		Type = "Uncategorized"
	},
	["Winter Glyph XV"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXV.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2018B",
		Name = "Winter Glyph XV",
		Type = "Uncategorized"
	},
	["Winter Glyph XVI"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXVI.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2018C",
		Name = "Winter Glyph XVI",
		Type = "Uncategorized"
	},
	["Winter Glyph XVII"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXVII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2018D",
		Name = "Winter Glyph XVII",
		Type = "Uncategorized"
	},
	["Winter Glyph XVIII"] = {
		CodexSecret = true,
		Description = "A festive glyph.",
		Image = "WinterGlyphXVIII.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWinter2018E",
		Name = "Winter Glyph XVIII",
		Type = "Uncategorized"
	},
	["Wisp Accolade Glyph"] = {
		CodexSecret = true,
		Description = "A glyph representing a feat of strength by community artist Vik Hayes.",
		Image = "WispAccoladeGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageWispAccoladeGlyph",
		Name = "Wisp Accolade Glyph",
		Type = "Accolade"
	},
	["Wisp Gaoth Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wisp Gaoth on a bright background.",
		Image = "WispGaothGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWispAltBright",
		Name = "Wisp Gaoth Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Wisp Gaoth Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wisp Gaoth on a dark background.",
		Image = "WispGaothGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWispAltDark",
		Name = "Wisp Gaoth Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Wisp Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wisp on a bright background.",
		Image = "WispGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWispBright",
		Name = "Wisp Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Wisp Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wisp on a dark background.",
		Image = "WispGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWispDark",
		Name = "Wisp Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Wisp Motes Glyph"] = {
		CodexSecret = true,
		Description = "An adorable glyph depicting Wisp's Motes.",
		ExcludeFromCodex = true,
		Image = "WispMotesGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWispChibi",
		Name = "Wisp Motes Glyph",
		Type = "Uncategorized"
	},
	["Wisp Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wisp Prime on a bright background.",
		Image = "WispPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageWispPrimeBright",
		Name = "Wisp Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Wisp Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wisp Prime on a dark background.",
		Image = "WispPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageWispPrimeDark",
		Name = "Wisp Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Wisp Somnium Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wisp Somnium.",
		Image = "WispSomniumGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageWispDeluxe",
		Name = "Wisp Somnium Glyph",
		Type = "Deluxe"
	},
	["Wobbzie Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WobbzieGlyphW4.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWobbzie",
		Name = "Wobbzie Glyph",
		Type = "Creator"
	},
	["Wolf of Saturn Six Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting the Wolf of Saturn Six on a bright background.",
		Image = "WolfofSaturnSixGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWolfBright",
		Name = "Wolf of Saturn Six Glyph - Bright",
		Type = "Nightwave"
	},
	["Wolf of Saturn Six Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting the Wolf of Saturn Six on a dark background.",
		Image = "WolfofSaturnSixGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWolfDark",
		Name = "Wolf of Saturn Six Glyph - Dark",
		Type = "Nightwave"
	},
	["Woxli Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "WoxliGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageWoxli",
		Name = "Woxli Glyph",
		PromoCode = "Woxli",
		Type = "Creator Promo"
	},
	["Wukong Dasheng Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Dasheng on a bright background.",
		Image = "WukongDashengGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMonkeyKingAltBright",
		Name = "Wukong Dasheng Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Wukong Dasheng Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Dasheng on a dark background.",
		Image = "WukongDashengGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMonkeyKingAltDark",
		Name = "Wukong Dasheng Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Wukong Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong on a bright background.",
		Image = "WukongGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMonkeyKingBright",
		Name = "Wukong Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Wukong Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong on a dark background.",
		Image = "WukongGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMonkeyKingDark",
		Name = "Wukong Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Wukong Macak Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Macak on a bright background.",
		Image = "WukongMacakGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMonkeyKingMacakBright",
		Name = "Wukong Macak Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Wukong Macak Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Macak on a dark background.",
		Image = "WukongMacakGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageMonkeyKingMacakDark",
		Name = "Wukong Macak Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Wukong Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Prime on a bright background.",
		Image = "WukongPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWukongPrimeBright",
		Name = "Wukong Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Wukong Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Prime on a dark background.",
		Image = "WukongPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWukongPrimeDark",
		Name = "Wukong Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Wukong Qitian Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Qitian.",
		Image = "WukongQitianGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageWukongDeluxeB",
		Name = "Wukong Qitian Glyph",
		Type = "Uncategorized"
	},
	["Wukong Samadhi Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Wukong Samadhi.",
		ExcludeFromCodex = true,
		Image = "WukongSamadhiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWukongDeluxe",
		Name = "Wukong Samadhi Glyph",
		Type = "Deluxe"
	},
	["Wukong Samadhi In Action Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "WukongSamadhiInActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageWukongDeluxeVED",
		Name = "Wukong Samadhi In Action Glyph",
		Type = "Uncategorized"
	},
	["Wukong Stone Monarch Glyph"] = {
		CodexSecret = true,
		Description = "Born from stone, now immortalized by it in this profile glyph. ",
		Image = "WukongStoneMonarchGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageWukongDeluxeBSupporter",
		Name = "Wukong Stone Monarch Glyph",
		Type = "Uncategorized"
	},
	-- X
	["X3lp Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "X3lpGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageX3lp",
		Name = "X3lp Glyph",
		Type = "Creator"
	},
	["Xaku Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Xaku on a bright background.",
		ExcludeFromCodex = true,
		Image = "XakuGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrokenFrameBright",
		Name = "Xaku Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Xaku Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Xaku on a dark background.",
		ExcludeFromCodex = true,
		Image = "XakuGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrokenFrameDark",
		Name = "Xaku Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Xaku in Action Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "XakuinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageXakuAction",
		Name = "Xaku in Action Glyph",
		Type = "Uncategorized"
	},
	["Xaku Kagura Glyph"] = {
		CodexSecret = false,
		Description = "A glyph depicting Xaku Kagura.",
		Image = "XakuKaguraGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageXakuDeluxe",
		Name = "Xaku Kagura Glyph",
		Type = "Deluxe"
	},
	["Xaku Kintsu Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Xaku Kintsu on a bright background.",
		ExcludeFromCodex = true,
		Image = "XakuKintsuGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrokenFrameAltBright",
		Name = "Xaku Kintsu Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Xaku Kintsu Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Xaku Kintsu on a dark background.",
		ExcludeFromCodex = true,
		Image = "XakuKintsuGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageBrokenFrameAltDark",
		Name = "Xaku Kintsu Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Xaku Mended Glyph"] = {
		CodexSecret = false,
		Description = "A designer glyph depicting Xaku Kagura.",
		Image = "XakuMendedGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageXakuDeluxeKintsugi",
		Name = "Xaku Mended Glyph",
		Type = "Uncategorized"
	},
	["Xaku Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Xaku Prime on a bright background.",
		Image = "XakuPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageXakuPrimeBright",
		Name = "Xaku Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Xaku Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Xaku Prime on a dark background.",
		Image = "XakuPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageXakuPrimeDark",
		Name = "Xaku Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Xaku Raya Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile, showing the Xaku Raya Helmet.",
		Image = "XakuRayaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageNightaveCosmos",
		Name = "Xaku Raya Glyph",
		Type = "Uncategorized"
	},
	["Xaku Spellcast Glyph"] = {
		CodexSecret = false,
		Description = "Unleash fear with skeletal Xaku.",
		Image = "XakuSpellcastGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageHalloween2024XakuGlyph",
		Name = "Xaku Spellcast Glyph",
		Type = "Seasonal"
	},
	["XandyPants Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "XandyPantsGlyphW6.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageXandyPants",
		Name = "XandyPants Glyph",
		Type = "Creator"
	},
	["Xata Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "XataGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/RequiemXataGlyph",
		Name = "Xata Glyph",
		Type = "Uncategorized"
	},
	["Xenogelion Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "XenogelionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageCreatorXenogelion",
		Name = "Xenogelion Glyph",
		PromoCode = "Xenogelion",
		Type = "Creator Promo"
	},
	["XiaoGuang Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "XiaoGuang.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageXiaoGuang",
		Name = "XiaoGuang Glyph",
		PromoCode = "XiaoGuang",
		Type = "Creator Promo"
	},
	["Xiarose Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "XiaRoseGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageXiaRose",
		Name = "Xiarose Glyph",
		Type = "Creator"
	},
	["xOGxSkeezy Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "XOGxSkeezyGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagexOGxSkeezy",
		Name = "xOGxSkeezy Glyph",
		Type = "Creator"
	},
	["XXVampixx Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "XxVampixxGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageXxVampixx",
		Name = "XXVampixx Glyph",
		PromoCode = "XxVampixx",
		Type = "Creator Promo"
	},
	-- Y
	["Yantzi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "YantziGlyphW10.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageYantzi",
		Name = "Yantzi Glyph",
		Type = "Creator"
	},
	["Yareli Community Glyph"] = {
		CodexSecret = true,
		Description = "A designer Glyph created by Joriale.",
		ExcludeFromCodex = true,
		Image = "YareliCommunityGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageYareliCommunity",
		Name = "Yareli Community Glyph",
		Type = "Uncategorized"
	},
	["Yareli Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Yareli on a bright background.",
		Image = "YareliGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageYareliBright",
		Name = "Yareli Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Yareli Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Yareli on a dark background.",
		Image = "YareliGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageYareliDark",
		Name = "Yareli Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Yareli in Action Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		Image = "YareliinActionGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageYareliAction",
		Name = "Yareli in Action Glyph",
		Type = "Uncategorized"
	},
	["Yareli Pandea Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Yareli Pandea.",
		ExcludeFromCodex = true,
		Image = "YareliPandeaGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageYareliDeluxe",
		Name = "Yareli Pandea Glyph",
		Type = "Deluxe"
	},
	["Yareli Physalia Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Yareli Physalia on a bright background.",
		Image = "YareliPhysaliaGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageYareliAltBright",
		Name = "Yareli Physalia Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Yareli Physalia Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Yareli Physalia on a dark background.",
		Image = "YareliPhysaliaGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Warframes/ImageYareliAltDark",
		Name = "Yareli Physalia Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Yareli Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Yareli Prime on a bright background.",
		Image = "YareliPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageYareliPrimeBright",
		Name = "Yareli Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Yareli Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Yareli Prime on a dark background.",
		Image = "YareliPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Primes/ImageYareliPrimeDark",
		Name = "Yareli Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Year Eight Anniversary Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to commemorate eight years of Warframe.",
		ExcludeFromCodex = true,
		Image = "YearEightAnniversaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageEightYearAnniversary",
		Name = "Year Eight Anniversary Glyph",
		Type = "Uncategorized"
	},
	["Year Eleven Anniversary Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to commemorate eleven years of Warframe.",
		ExcludeFromCodex = true,
		Image = "YearElevenAnniversaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageElevenYearAnniversary",
		Name = "Year Eleven Anniversary Glyph",
		Type = "Uncategorized"
	},
	["Year Nine Anniversary Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to commemorate nine years of Warframe.",
		ExcludeFromCodex = true,
		Image = "YearNineAnniversaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageNineYearAnniversary",
		Name = "Year Nine Anniversary Glyph",
		Type = "Uncategorized"
	},
	["Year Ten Anniversary Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to commemorate ten years of Warframe.",
		ExcludeFromCodex = true,
		Image = "YearTenAnniversaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTenYearAnniversary",
		Name = "Year Ten Anniversary Glyph",
		Type = "Uncategorized"
	},
	["Year Thirteen Anniversary Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to commemorate thirteen years of Warframe.",
		ExcludeFromCodex = true,
		Image = "YearThirteenAnniversaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageThirteenYearAnniversary",
		Name = "Year Thirteen Anniversary Glyph",
		Type = "Uncategorized"
	},
	["Year Twelve Anniversary Glyph"] = {
		CodexSecret = true,
		Description = "A glyph to commemorate twelve years of Warframe.",
		ExcludeFromCodex = true,
		Image = "YearTwelveAnniversaryGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageTwelveYearAnniversary",
		Name = "Year Twelve Anniversary Glyph",
		Type = "Uncategorized"
	},
	["Yisi Glyph"] = {
		CodexSecret = false,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "YisiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/Seasonal/AvatarImageCNY2025SnakeGlyphB",
		Name = "Yisi Glyph",
		Type = "Seasonal"
	},
	["YourLuckyClover Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "YourLuckyCloverGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageYourLuckyClover",
		Name = "YourLuckyClover Glyph",
		PromoCode = "YourLuckyClover",
		Type = "Creator Promo"
	},
	-- Z
	["Zakguo Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ZakguoGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZakguo",
		Name = "Zakguo Glyph",
		Type = "Creator"
	},
	["Zanagoth Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ZanagothGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZanagoth",
		Name = "Zanagoth Glyph",
		Type = "Creator"
	},
	["Zariman Comradery Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ZarimanComraderyGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageZarimanLogo",
		Name = "Zariman Comradery Glyph",
		Type = "Uncategorized"
	},
	["Zariman Glyph"] = {
		CodexSecret = true,
		Description = "Represent the Zariman spirit of comradery and ingenuity.",
		ExcludeFromCodex = true,
		Image = "ZarimanGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/AvatarImageZarimanSupporterPackGlyph",
		Name = "Zariman Glyph",
		Type = "Uncategorized"
	},
	["Zarionis Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ZarionisGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZarionis",
		Name = "Zarionis Glyph",
		PromoCode = "Zarionis",
		Type = "Creator Promo"
	},
	["Zephyr Cierzo Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr Cierzo on a bright background.",
		Image = "ZephyrCierzoGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrCierzoBright",
		Name = "Zephyr Cierzo Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Zephyr Cierzo Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr Cierzo on a dark background.",
		Image = "ZephyrCierzoGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrCierzoDark",
		Name = "Zephyr Cierzo Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Zephyr Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr on a bright background.",
		Image = "ZephyrGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrBright",
		Name = "Zephyr Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Zephyr Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr on a dark background.",
		Image = "ZephyrGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrDark",
		Name = "Zephyr Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Zephyr Harrier Glyph"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr Harrier.",
		Image = "ZephyrHarrierGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrDeluxe",
		Name = "Zephyr Harrier Glyph",
		Type = "Deluxe"
	},
	["Zephyr Prime Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr Prime on a bright background.",
		Image = "ZephyrPrimeGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrPrimeBright",
		Name = "Zephyr Prime Glyph - Bright",
		Type = "Prime - Bright"
	},
	["Zephyr Prime Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr Prime on a dark background.",
		Image = "ZephyrPrimeGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrPrimeDark",
		Name = "Zephyr Prime Glyph - Dark",
		Type = "Prime - Dark"
	},
	["Zephyr Tengu Glyph - Bright"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr Cierzo on a bright background.",
		Image = "ZephyrTenguGlyph-Bright.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrTenguBright",
		Name = "Zephyr Tengu Glyph - Bright",
		Type = "Warframe - Bright"
	},
	["Zephyr Tengu Glyph - Dark"] = {
		CodexSecret = true,
		Description = "A glyph depicting Zephyr Tengu on a dark background.",
		Image = "ZephyrTenguGlyph-Dark.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/ImageZephyrTenguDark",
		Name = "Zephyr Tengu Glyph - Dark",
		Type = "Warframe - Dark"
	},
	["Zexiontat Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ZexiontatGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZexiontat",
		Name = "Zexiontat Glyph",
		Type = "Creator"
	},
	["Zioa Vessel Glyph"] = {
		CodexSecret = true,
		Description = "A glyph for your profile depicting the Zioa Vessel.",
		Image = "ZioaVesselGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/VesselFemaleGlyph",
		Name = "Zioa Vessel Glyph",
		Type = "Uncategorized"
	},
	["zKoichi Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ZkoichiGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImagezKoichi",
		Name = "zKoichi Glyph",
		PromoCode = "Zkoichi",
		Type = "Creator Promo"
	},
	["ZliDe Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ZliDe.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZliDe",
		Name = "ZliDe Glyph",
		PromoCode = "ZliDe",
		Type = "Creator Promo"
	},
	["Zopney Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ZopneyGlyphW7.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZopney",
		Name = "Zopney Glyph",
		Type = "Creator"
	},
	["Zotbot Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		Image = "ZotbotGlyphW12.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZotbot",
		Name = "Zotbot Glyph",
		Type = "Creator"
	},
	["Zxpfer Glyph"] = {
		CodexSecret = true,
		Description = "A Glyph for your profile.",
		ExcludeFromCodex = true,
		Image = "ZxpferGlyph.png",
		InternalName = "/Lotus/Types/StoreItems/AvatarImages/FanChannel/AvatarImageZxpfer",
		Name = "Zxpfer Glyph",
		PromoCode = "Zxpfer",
		Type = "Creator Promo"
	},
}
```

