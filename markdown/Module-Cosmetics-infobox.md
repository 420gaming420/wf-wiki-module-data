---
title: "Module:Cosmetics/infobox"
wiki_url: "https://wiki.warframe.com/w/Module/Cosmetics/infobox"
wiki_timestamp: "2026-12-02T11:21:10Z"
---

*Documentation for this module may be created at [Module:Cosmetics/infobox/doc](/w/Module:Cosmetics/infobox/doc?action=edit&redlink=1 "Module:Cosmetics/infobox/doc (page does not exist)")*

```lua
---	'''Cosmetics/infobox''' builds the infobox on cosmetic pages and adds the 
--	appropriate category pages.  

--
--	@module		cosmetics
--	@alias		p
--	@author		[[User:Twilight053|Twilight053]]
--  @author		[[User:Cephalon Scientia|Cephalon Scientia]]
--	@image		
--	@require	[[Module:Cosmetics/data]]
--	@require	[[Module:TextIcons]]
--	@require	[[Module:Tooltips]]
--	@require	[[Module:InfoboxBuilder]]
--	@require	[[Module:Vendors]]
--	@require	[[Module:Version]]
--	@release	stable

local Args = require('Module:Arguments');
local CosmeticData = require([[Module:Cosmetics/data]])
local TextIcons = require([[Module:TextIcons]])
local Tooltips = require ([[Module:Tooltips]])
local InfoboxBuilder = require([[Module:InfoboxBuilder]])
local Vendor = require([[Module:Vendors]])
local Baro = require([[Module:Baro]])
local Version = require([[Module:Version]])

local function override(arg)
	return arg and arg..'[[Category:InfoboxOverride]]'
end

return {
buildInfobox = function(frame)
	local args = Args.getArgs(frame);
	local name = mw.text.decode(args['Name'])
	local cosmeticData = CosmeticData.Cosmetics[name]
	if cosmeticData == nil then
		error('buildInfobox(frame): "'..name..'" does not exist in [[Module:Cosmetics/data]]')
	end

	local description = TextIcons.getIcon(cosmeticData.Description,{class='icon'})
	
	-- Assemble applies to data.
	local appliesTo
	if cosmeticData.Users then
		local users = {}
		for _, data in ipairs(cosmeticData.Users) do
			local user
			local userName = data.Name
			local userType = data.Type
			userName = (userName == 'Armor') and 'Armor (Cosmetic)' or userName
			userType = (userType == 'Archwing' or userType == 'Necramech') and 'Warframe' or userType
			
			if userType == 'Warframe' or userType == 'Weapon' or userType == 'Companion' then
				user = Tooltips.full(userName, userType .. 's')
			else
				user = '[[' .. userName .. ']]'
			end
			
			if data.Variants then
				local variants = {}
				for i, variantEquipName in ipairs (data.Variants) do
					local variant = variantEquipName:gsub('[-%s]*' .. userName:gsub('([%(%)%-])','%%%1') .. '[-%s]*', '')
					if userType == 'Warframe' or userType == 'Weapon' or userType == 'Companion' then
						variants[i] = Tooltips.full({ variantEquipName, userType .. 's', r=variant })
					else
						variants[i] = '[[' .. variantEquipName .. '|' .. variant .. ']]'
					end
				end
				user = user .. ' (' .. table.concat(variants, ', ') .. ')'
			end
			table.insert(users, user)
		end
		table.sort(users, function(a, b)
			local aLink, bLink = (a:sub(1, 2) == '[['), (b:sub(1, 2) == '[[')
			if aLink ~= bLink then return aLink end
			return a < b
		end)
		appliesTo = table.concat(users, '  
')
	end
	
	-- Assemble tennogen data.
	local showTennoGenInformation = false
	if (cosmeticData.Artists ~= nil or
		cosmeticData.SteamLink ~= nil or
		cosmeticData.Round ~= nil or
		cosmeticData.PcPrice ~= nil or
		cosmeticData.ConsolePrice ~= nil
	) then
		showTennoGenInformation = true;
	end
	
	-- Assemble vendor source data.
	local showVendorSources = false
	local vendorStr = Vendor._buildVendorSourceStrings(name)
	local baroStr = Baro._buildBaroSourceStrings(name)
	if (vendorStr ~= "" or baroStr ~= "") then
		showVendorSources = true
	end

	local helmetImage = args.Helmet or cosmeticData.HelmetImage
	if not helmetImage and (cosmeticData.Type == 'Skin' or cosmeticData.Type == 'Deluxe' or cosmeticData.Type == 'Necramech Skin') then
		local helmetName, count = name:gsub('Skin$', 'Helmet')
		helmetImage = count > 0 and (CosmeticData.Cosmetics[helmetName] or {}).Image
	end
	
	-- Build Infobox.
	local Infobox = InfoboxBuilder('WARFRAME Wiki:L10n/general.json', 'WARFRAME Wiki:L10n/meta.json')
		:title(name..'[[Category:Cosmetics]]')
		:image(helmetImage and { {image=cosmeticData.Image,label='Portrait'}, {image=helmetImage,label='Helmet'} }
			or cosmeticData.Image
			or 'Panel.png')
		:group()
			:caption('Tradable', cosmeticData.Tradable and "[[File:TradableIcon.png|x32px|class=icon dark-invert]] [[Trading|Tradeable]][[Category:Tradeable Cosmetics]]" or "[[Trading|Untradeable]][[Category:Untradeable Cosmetics]]")
		:done()
		
		:group():header('Description')
			:caption('Description', description)
		:done()

		:group():header('%s', 'general-information')
			:row('Type', '%s', cosmeticData.Type..'[[Category:'..cosmeticData.Type..'s]]', 'type')
			:srow(nil, 'Applies To', 'applies_to', args.Usage or appliesTo)
			:srow(nil, 'Includes', 'includes', args.Includes)
			:row('Introduced', '%s', cosmeticData.Introduced and Version._getVersionLink(cosmeticData.Introduced)..Version._getVersionCategory(cosmeticData.Introduced), 'introduced')
			:row('SellPrice', '%s', '[[File:Credits64.png|x20px|link=Credits]] '..(cosmeticData.SellPrice and cosmeticData.SellPrice or 'Cannot Sell'), 'sell-price')
		:done()
		
	if (showTennoGenInformation) then
		Infobox:group():header('TennoGen Information'..'[[Category:TennoGen]]')
			:srow('Artists', 'Artists', 'artists', table.concat(cosmeticData.Artists or {}, ", "))
			:srow('SteamPage', 'Steam Page', 'steam_page', (cosmeticData.SteamLink and '['..cosmeticData.SteamLink..' Link]' or ''))
			:srow('Round', '[[TennoGen]] Round', 'round', (cosmeticData.Round and cosmeticData.Round or ''))
			:srow('PcPrice', 'PC Price', 'pc_price', (cosmeticData.PcPrice and cosmeticData.PcPrice or ''))
			:srow('ConsolePrice', 'Console Price', 'console_price', (cosmeticData.ConsolePrice and '[[File:Platinum64.png|x20px|link=Platinum]] '..(cosmeticData.ConsolePrice) or ''))
		:done()
	end

	if (showVendorSources) then
		Infobox:group():header('%s', 'vendor-sources')
			:_row():addClass('tabber-borderless'):wikitext(frame:callParserFunction('#tag:tabber',
				((vendorStr ~= '') and '|-|Vendors='..vendorStr..'\n' or '')..
				((baroStr ~= '') and '|-|Baro Ki\'Teer='..baroStr..'\n' or '')
			))
		:done()
	end

	Infobox:group():header('%s', 'maintenance')
		:caption('UpdateInfoboxData', '[[Module:Cosmetics/data|📝 %s]]', 'update-infobox-data')
	:done()
	
	return Infobox
end
}
```

