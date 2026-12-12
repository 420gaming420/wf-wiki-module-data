---
title: "Module:DamageTypes/infobox"
wiki_url: "https://wiki.warframe.com/w/Module/DamageTypes/infobox"
wiki_timestamp: "2026-12-12T02:40:15Z"
---

*Documentation for this module may be created at [Module:DamageTypes/infobox/doc](/w/Module:DamageTypes/infobox/doc?action=edit&redlink=1 "Module:DamageTypes/infobox/doc (page does not exist)")*

```lua
local InfoboxBuilder = require([[Module:InfoboxBuilder]])
local Tooltips = require([[Module:Tooltips]])
local DamageData = mw.loadData([[Module:DamageTypes/data]])
local Version = require([[Module:Version]])

local function addHealthModifiers(infobox, healthType)
	local modifiers = DamageData.total
		and DamageData.total[healthType]

	infobox:group():header('Damage Type Effectiveness')

	if not modifiers then
		infobox:row('Debug', 'No total modifiers for ' .. healthType)
		infobox:done()
		return
	end

	for _, entry in ipairs(DamageData.dictionary.Health) do
		local damageType = entry[1]
		local value = modifiers[damageType]

		local display
		if value == nil then
			display = '—'
		elseif value == 0 then
			display = 'N/A'
		else
			display = ('%+d%%'):format(value)
		end

		infobox:row(damageType, display)
	end

	infobox:done()
end

return {
	buildHealthTypeInfobox = function(frame)
		local name = mw.text.decode(frame.args.Name or '')
		if name == '' then
			error('buildHealthTypeInfobox(frame): missing Name argument')
		end

		local healthTypeData = DamageData.Health[name]
		if healthTypeData == nil then
			error('buildHealthTypeInfobox(frame): "' .. name
				.. '" does not exist in [[Module:DamageTypes/data]]')
		end

		local Infobox = InfoboxBuilder(
			'WARFRAME Wiki:L10n/general.json',
			'WARFRAME Wiki:L10n/meta.json'
		)
			:title(healthTypeData.Name or name)
			:image(healthTypeData.Image or 'Panel.png')
		
		addHealthModifiers(Infobox, name)
		
		Infobox:group():header('%s', 'general-information')
			:row('Type', healthTypeData.Type)
			:row('Faction', healthTypeData.Faction
				and table.concat(healthTypeData.Faction, ', '))
			:row('Internal Name', healthTypeData.InternalName)
			:row('Introduced', '%s',
				healthTypeData.Introduced
					and Version._getVersionLink(healthTypeData.Introduced)
						.. Version._getVersionCategory(healthTypeData.Introduced),
				'introduced')
			:done()
		
		Infobox:group():header('Appearance')
			:row('Color', healthTypeData.Color)
			:row('Dark mode color', healthTypeData.DarkModeColor)
			:row('CSS text color class', healthTypeData.CSSTextColorClass)
			:done()
		
		Infobox:group():header('%s', 'maintenance')
			:caption('UpdateInfoboxData',
				'[[Module:DamageTypes/data|📝 %s]]',
				'update-infobox-data')
			:done()
		
		return Infobox
	end
}
```

