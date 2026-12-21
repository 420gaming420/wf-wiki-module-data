---	'''Cosmetics''' stores all cosmetic skin items in [[WARFRAME]].<br />
--	
--	
--	@module		cosmetics
--	@alias		p
--	@author		[[User:Cephalon Scientia|Cephalon Scientia]]
--	@image		
--	@require	[[Module:Cosmetics/data]]
--	@require	[[Module:Warframes/data]]
--	@require	[[Module:Weapons/data]]
--	@require	[[Module:Companions/data]]
--	@require	[[Module:Delay]]
--	@release	beta
--	

local p = {}

local Delay = require([[Module:Delay]])
-- Looking into item types to determine cosmetic compatibility
local WarframeData = Delay.require([[Module:Warframes/data]])
local WeaponData = Delay.require([[Module:Weapons/data]])
local CompanionData = Delay.require([[Module:Companions/data]])
local CosmeticData = Delay.require([[Module:Cosmetics/data]])

local function getWarframeData(itemName)
    for _, data in pairs(WarframeData) do
        local val = data[itemName]
        if val then
            return val
        end
    end
end

function p.buildSkinGallery(frame)
    local itemName = frame.args["name"] and mw.text.decode(frame.args["name"]) or ""
	local userType = CosmeticData["Users"][itemName] and CosmeticData["Users"][itemName]["Type"] or nil

	local itemObject
	if userType == "Weapon" then
		itemObject = WeaponData[itemName]
	elseif userType == "Companion" then
		itemObject = CompanionData["Companions"][itemName]
	elseif userType ~= "Weapon Class" then
		itemObject = getWarframeData(itemName) or WeaponData[itemName] or CompanionData["Companions"][itemName]
	end

	local itemType = itemObject and (itemObject["Class"] or itemObject["Type"]) or nil	-- Class is used in Weapon data; Type is used in rest
	local ExcludeWeaponTypeSkins = CosmeticData["Users"][itemName] and CosmeticData["Users"][itemName]["ExcludeWeaponTypeSkins"] or nil
	if itemType == "Glaive" or itemType == "Machete" or itemType == "Nikana" then itemType = itemType .. ' (Weapon Type)' end
	if ExcludeWeaponTypeSkins then itemType = nil end
    local skins = CosmeticData["Users"][itemName] and 
    		CosmeticData["Users"][itemName]["Equipments"]["Skin"] or {};
	
	-- Adding shared skins
	local classSkins = itemName ~= itemType and CosmeticData["Users"][itemType] and 
			CosmeticData["Users"][itemType]["Equipments"]["Skin"] or {}
	-- table merge
	for _, skinName in ipairs(classSkins) do
	    table.insert(skins, skinName)
	end
	
    if next(skins) == nil then
        return "No skins found for item: " .. itemName
    end

    local result = {}
    local galleryLineTemplate = "%s|link=%s|alt=%s image|[[%s|%s]]"
    table.insert(result, "<gallery>")
    for _, skinName in ipairs(skins) do
    	local skinObject = CosmeticData["Cosmetics"][skinName]
        local SkinType = CosmeticData["Cosmetics"][skinName] and CosmeticData["Cosmetics"][skinName]["SkinType"] or ""
		local skinTemplateType = frame.args["type"] and mw.text.decode(frame.args["type"]) or "" -- Input param "type" from Template:SkinGallery
		local line = skinObject and galleryLineTemplate:format( 
        	skinObject.Image, skinObject.Link, skinObject.Name, skinObject.Link, skinObject.Name) or
        	("UnidentifiedItem.png|[[%s]] does not exist in [[Module:Cosmetics/data]]"):format(skinName)
        if skinTemplateType ~= "" and string.lower(skinTemplateType) == string.lower(SkinType) then table.insert(result, line) end
		if skinTemplateType == "" then table.insert(result, line) end
	end
    table.insert(result, "</gallery>")
	
	if (itemType and skins[itemType] ~= nil) then
		table.insert(result, itemType.."-compatible skins")
		table.insert(result, "<gallery>")
		for _, skinName in ipairs(skins) do
			local skinObject = CosmeticData["Cosmetics"][itemType]
			local line = galleryLineTemplate:format(
        		skinObject.Image, skinObject.Link, skinObject.Name, skinObject.Link, skinObject.Name)
			table.insert(result, line)
		end
		table.insert(result, "</gallery>")
	end
	
    return frame:preprocess(table.concat(result, "\n"))
end

function p.buildAttachmentGallery(frame)
    local attachmentType = frame.args["name"] or ""
    local attachmentList = CosmeticData["Users"][attachmentType] and
    		CosmeticData["Users"][attachmentType]["Equipments"][attachmentType] or nil

    if not attachmentList then
        return "No cosmetic items found for type: " .. itemName
    end

    local result = {}
    table.insert(result, "<gallery>")
	for _, attachmentName in ipairs(attachmentList) do
	    local attachmentObject = CosmeticData["Cosmetics"][attachmentName]
	    if not attachmentObject then
	        table.insert(result, "<!-- missing cosmetic entry: " .. tostring(attachmentName) .. " -->")
	    elseif not (attachmentObject.Image and attachmentObject.Link and attachmentObject.Name) then
	        table.insert(result, "<!-- incomplete data for: " .. tostring(attachmentName) .. " (Image=" .. tostring(attachmentObject.Image) .. ", Link=" .. tostring(attachmentObject.Link) .. ", Name=" .. tostring(attachmentObject.Name) .. ") -->")
	    else
	        local line = string.format("%s|link=%s|alt=%s image|[[%s|%s]]", attachmentObject.Image, attachmentObject.Link, attachmentObject.Name, attachmentObject.Link, attachmentObject.Name)
	        table.insert(result, line)
	    end
	end
    table.insert(result, "</gallery>")

    return frame:preprocess(table.concat(result, "\n"))
end

return p
