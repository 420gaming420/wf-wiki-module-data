local UserData = require('Module:Cosmetics/userdata')

-- general cosmetics
local AnimationSetData = require('Module:Cosmetics/data/animationset')
local ArmorData = require('Module:Cosmetics/data/armor')
local AuxiliaryData = require('Module:Cosmetics/data/auxiliary')
local EmblemData = require('Module:Cosmetics/data/emblem')
local EphemeraData = require('Module:Cosmetics/data/ephemera')
local SignaData = require('Module:Cosmetics/data/signa')
local SyandanaData = require('Module:Cosmetics/data/syandana')
local TextureData = require('Module:Cosmetics/data/texture') -- voidshell
local WarframeHelmetData = require('Module:Cosmetics/data/warframehelmet')
local WarframeSkinData = require('Module:Cosmetics/data/warframeskin')

local TennoGenData = require('Module:TennoGen/data')
local SigilData = require('Module:Sigils/data')

-- weapon cosmetics
local HolsterData = require('Module:Cosmetics/data/holster')
local SugatraData = require('Module:Cosmetics/data/sugatra')
local ParazonSkinData = require('Module:Cosmetics/data/parazonskin')
local WeaponSkinData = require('Module:Cosmetics/data/weaponskin')

-- companion cosmetics
local EmotionModuleData = require('Module:Cosmetics/data/emotionmodule') -- moa
local GeneMaskingKitData = require('Module:Cosmetics/data/genemaskingkit')
local KubrowArmorData = require('Module:Cosmetics/data/kubrowarmor')
local KubrowCollarData = require('Module:Cosmetics/data/kubrowcollar')
local KavatArmorData = require('Module:Cosmetics/data/kavatarmor')
local MoaSkinData = require('Module:Cosmetics/data/moaskin')
local PatternData = require('Module:Cosmetics/data/pattern')
local SentinelArmorData = require('Module:Cosmetics/data/sentinelarmor') -- mask, wing, tail
local SentinelSkinData = require('Module:Cosmetics/data/sentinelskin')

-- operator/drifter customization and cosmetics
local FaceData = require('Module:Cosmetics/data/face') -- face, head, hair, beard
local FacialAccessoryData = require('Module:Cosmetics/data/facialaccessory')
local TransferenceSuitData = require('Module:Cosmetics/data/transferencesuit')
local VisageInkData = require('Module:Cosmetics/data/visageink')

-- landing craft cosmetics
local LandingCraftLiveryData = require('Module:Cosmetics/data/landingcraftlivery')
local SumdaliData = require('Module:Cosmetics/data/sumdali')

-- vehicle cosmetics
local ArchwingSkinData = require('Module:Cosmetics/data/archwingskin')
local KDriveSkinData = require('Module:Cosmetics/data/kdriveskin')
local ScrawlData = require('Module:Cosmetics/data/scrawl')
local NecramechSkinData = require('Module:Cosmetics/data/necramechskin')
local RailjackSkinData = require('Module:Cosmetics/data/railjackskin')
local KaitheData = require('Module:Cosmetics/data/kaithe')
local AtomicycleLiveryData = require('Module:Cosmetics/data/atomicyclelivery')

-- lotus customization
local LotusSkinData = require('Module:Cosmetics/data/lotusskin')

-- kahl cosmetics
local KahlArmorData = require('Module:Cosmetics/data/kahlarmor')

-- uncategorized cosmetics 
local UncategorizedData = require('Module:Cosmetics/data/uncategorized')

-- Compile all data from horizontal partition into one table
local ExternalPartitions = {
	AnimationSetData,
	ArmorData,
	AuxiliaryData,
    EmblemData,
    EphemeraData,
    SignaData,
    SyandanaData,
	TextureData,
	WarframeHelmetData,
	WarframeSkinData,
	
	TennoGenData,
	SigilData,

	HolsterData,
	SugatraData,
	ParazonSkinData,
	WeaponSkinData,
    
	EmotionModuleData,
    GeneMaskingKitData,
	KubrowArmorData,
	KubrowCollarData,
	KavatArmorData,
	MoaSkinData,
	PatternData,
	SentinelArmorData,
	SentinelSkinData,

    FaceData,
	FacialAccessoryData,
	TransferenceSuitData,
    VisageInkData,

	LandingCraftLiveryData,
	SumdaliData,

	ArchwingSkinData,
	KDriveSkinData,
	ScrawlData,
	NecramechSkinData,
	RailjackSkinData,
	KaitheData,
	AtomicycleLiveryData,
	
	LotusSkinData,
	KahlArmorData,
	UncategorizedData
}

local CosmeticsData = {
	Users = UserData,
	Cosmetics = {}
}

for _, data in ipairs(ExternalPartitions) do
    for key, value in pairs(data) do
        CosmeticsData.Cosmetics[key] = value
    end
end

local tempVariants = {}
for user, entry in pairs(CosmeticsData.Users) do
	-- Filling in the User of Cosmetic based on Entry (aka creating reverse indexes based on Cosmetic type)
	-- e.g. creating CosmeticData["Skin"]["Users"] = [ { Name = "Ash", Type = "Warframe" }, { Name = "Braton", Type = "Weapon" } ]
	for _, part in pairs(entry.Equipments) do
		for _, name in ipairs(part) do
			local cosmetic = CosmeticsData.Cosmetics[name]
			-- Retry lookup with every word capitalized (fixes lowercase conjunctions like "of" or "the")
			if not cosmetic then cosmetic = CosmeticsData.Cosmetics[name:gsub('%f[%w%p](%l)', function(l) return l:upper() end)] end
			if cosmetic then
				cosmetic.Users = cosmetic.Users or {}
				local userData = {
					Type = entry.Type, -- Type used for Tooltips. e.g. { "Ash", "Warframe" }
					Name = user,
					Variants = (type(entry.Variants) == 'table' and entry.Variants[1]) and entry.Variants or nil,
					ExcludeWeaponTypeSkins = entry.ExcludeWeaponTypeSkins or nil -- For weapons that cannot use generic rifle/shotgun/pistol etc. skins
				}
				cosmetic.Users[#cosmetic.Users + 1] = userData
			end
		end
	end

	if entry.Variants then
		for _, name in ipairs(entry.Variants) do
			if not CosmeticsData.Users[name] then
				tempVariants[name] = entry
			end
		end
	end
end

for name, entry in pairs(tempVariants) do
	CosmeticsData.Users[name] = entry
end

return CosmeticsData
