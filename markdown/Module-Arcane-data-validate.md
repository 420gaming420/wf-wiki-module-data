---
title: "Module:Arcane/data/validate"
wiki_url: "https://wiki.warframe.com/w/Module/Arcane/data/validate"
wiki_timestamp: "2026-12-30T06:36:18Z"
---

*Documentation for this module may be created at [Module:Arcane/data/validate/doc](/w/Module:Arcane/data/validate/doc?action=edit&redlink=1 "Module:Arcane/data/validate/doc (page does not exist)")*

```lua
local p = {}

local ArcaneData = mw.loadData('Module:Arcane/data')
local Table = require('Module:Table')

local DATA_TABLE = ArcaneData['Arcanes']

local REQUIRED_KEYS = {
	'Description',
	'DescriptionPlain',
	'Dissolution',
	'Icon',
	'Image',
	'Introduced',
	'IsRefreshable',
	'Link',
	'MaxRank',
	'Name',
	'Rarity',
	'Type'
}

local DATA_TYPE_MAP = {
	_IgnoreEntry = 'boolean',
	CodexSecret = 'boolean',
	CompatibilityTags = 'table',
	Description = 'string',
	DescriptionPlain = 'string',
	Dissolution = 'number',
	Icon = 'string',
	Image = 'string',
	IncompatibilityTags = 'table',
	InternalName = 'string',
	Introduced = 'string',
	IsRefreshable = 'boolean',
	Link = 'string',
	MaxRank = 'number',
	Name = 'string',
	Rarity = 'string',
	Type = 'string',
	UpgradeTypes = 'table'
}

--- Checks if each Arcane entry has the required keys.
--	@function		p.checkRequiredKeysExist
--	@param			{table} frame Frame object
--	@return			{string} Wikitext of list of Arcanes without certain required keys
function p.checkRequiredKeysExist(frame)
	local errors = { 'p.checkRequiredKeysExist(frame): There are a total of %d key-value errors' }
	for entryName, dataEntry in Table.skpairs(DATA_TABLE) do
		if (not dataEntry['_IgnoreEntry']) then
			for _, requiredKey in ipairs(REQUIRED_KEYS) do
				if (dataEntry[requiredKey] == nil) then
					local errorMsg = '# "[[%s]]" is missing %s'
					table.insert(errors, string.format(errorMsg, entryName, requiredKey))
				end
			end
		end
	end
	errors[1] = string.format(errors[1], #errors - 1)
	return frame:preprocess(table.concat(errors, '\n'))
end

--- Checks if each Arcane entry has correct data types for its key-value pairs.
--	@function		p.validateDataTypes
--	@param			{table} frame Frame object
--	@return			{string} Wikitext of list of Arcanes with invalid data type values for certain keys
function p.validateDataTypes(frame)
	local errors = { 'p.validateDataTypes(frame): There are a total of %d key-value errors' }
	for entryName, dataEntry in Table.skpairs(DATA_TABLE) do
		if (not dataEntry['_IgnoreEntry']) then
			for key, value in pairs(dataEntry) do
				if (DATA_TYPE_MAP[key] == nil) then
					table.insert(errors, '# '..entryName..' contains an unsupported key '..key..'')
				elseif (type(value) ~= DATA_TYPE_MAP[key]) then
					local errorMsg = '# "[[%s]]" contains a %s type instead of a %s type for %s'
					table.insert(errors, string.format(errorMsg, entryName, type(value), DATA_TYPE_MAP[key], key))
				end
			end
		end
	end
	errors[1] = string.format(errors[1], #errors - 1)
	return frame:preprocess(table.concat(errors, '\n'))
end

--- Checks if each Arcane image name is in the proper format. Valid image file name formats: ArcaneName.png
--	@function		p.checkImageNames
--	@param			{table} frame Frame object
--	@return			{string} Wikitext of list of Arcanes with image names that do not follow image naming scheme
function p.checkImageNames(frame)
	local errors = { 'p.checkImageName(frame): There are a total of %d image names that do not follow image naming scheme ArcaneName.png' }
	for entryName, dataEntry in Table.skpairs(DATA_TABLE) do
		if (not dataEntry['_IgnoreEntry']) then
			local imageName = dataEntry['Image']
			local entryNameInFile = string.gsub(entryName, '%s', '')	-- Removing whitespaces in name
			local imageNameWithNoEnding = string.gsub(imageName, '%.png', '')
			-- First check if image file is a .png then validate file name
			if (string.find(imageName, '%.png') == nil or entryNameInFile ~= imageNameWithNoEnding) then
				local errorMsg = '# "[[%s]]": "[[:File:%s|%s]]"'
				table.insert(errors, string.format(errorMsg, entryName, imageName, imageName))
			end
		end
	end
	errors[1] = string.format(errors[1], #errors - 1)
	return frame:preprocess(table.concat(errors, '\n'))
end

return p
```

