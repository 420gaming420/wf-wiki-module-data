--- '''Glyphs''' stores [[Glyph]] information and generates categorized Glyph galleries.<br/>
--
-- On this Wiki, Glyphs is used in:
-- * [[Glyph]]
--
--  @module 	glyphs
--  @alias		p
--  @author 	[[User:Akzani|Akzani]]
--  @require	[[Module:Table]]
--  @require	[[Module:Glyphs/data]]
--	

-- To-Do: Add MarketPrice and Platinum icon overlay to Gallery

local p = {}

local Table = require [[Module:Table]]
local GlyphData = mw.loadData [[Module:Glyphs/data]]

--- Generates a Promo Code redemption link.
-- @param Entry Glyph data entry
-- @return Wikitext link or empty string
local function getPromoCodeLink(Entry)
	local promoCode = Entry.PromoCode

	if promoCode == nil or promoCode == "" then
		return ""
	end

	assert(type(promoCode) == "string", "Invalid PromoCode")

	local encodedCode = mw.uri.encode(promoCode, "QUERY")

	return ('<br/>[https://warframe.com/promocode?code=%s %s]'):format(encodedCode, promoCode)
end

--- Generates a gallery entry for a Glyph.
-- @param Entry Glyph data entry
-- @return Gallery entry
local function buildGalleryEntry(Entry)
	assert(type(Entry) == "table", "Invalid Glyph data entry")
	assert(type(Entry.Image) == "string" and Entry.Image ~= "", "Missing or invalid Image")
	assert(type(Entry.Name) == "string" and Entry.Name ~= "", "Missing or invalid Name")

	local promoLink = getPromoCodeLink(Entry)

	return ('<div class="glyphBox">' .. '<div class="glyphBoxContainer">' .. '[[File:%s|130px|link=]]' .. '</div>' .. "'''%s'''" .. '%s' .. '</div>'):format(
			Entry.Image,
			Entry.Name,
			promoLink
		)
end

--- Builds a gallery for a specific Glyph category.
-- Generates a gallery containing Glyphs assigned to the specified category.
--
-- @function buildGlyphGallery
-- @param frame {table} Scribunto frame containing the requested Glyph category.
-- @return {string} Generated Glyph gallery in wikitext.
function p.buildGlyphGallery(frame)
	local glyphType = frame.args.type or frame.args[1]

	assert(type(glyphType) == "string" and glyphType ~= "", "Missing Glyph category")

	local style = frame:extensionTag('templatestyles','', {src = 'Template:GlyphBox/style.css'})

	local gallery = {style, '<div class="glyphGallery">'}

    -- Orders Glyph entries alphabetically.
	for _, Entry in Table.skpairs(GlyphData) do
		if type(Entry) == "table" then
			local matchesType = false

			if type(Entry.Type) == "table" then
				for _, category in ipairs(Entry.Type) do
					if category == glyphType then
						matchesType = true
						break
					end
				end
			elseif Entry.Type == glyphType then
				matchesType = true
			end

			if matchesType then
				table.insert(gallery, buildGalleryEntry(Entry))
			end
		end
	end

	table.insert(gallery, '</div>')

	return frame:preprocess(table.concat(gallery, "\n"))
end

return p
