--- Display CSS color variables of [[Module:MediaWiki.css]] into a human readable page
local okhsl = require("Module:Color/okhsl")

local p = {}

local function toOKHSL(hex)
	return okhsl._convertHex(hex)
end

local function trim(s)
	return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function isHexColor(value)
	return value:match("^#%x%x%x$")
		or value:match("^#%x%x%x%x$")
		or value:match("^#%x%x%x%x%x%x$")
		or value:match("^#%x%x%x%x%x%x%x%x$")
end

local function resolveColor(name, variables, seen)
	if seen[name] then
		return nil
	end
	seen[name] = true

	local value = variables[name]
	if not value then
		return nil
	end

	-- Resolve simple var(--name) references, including chains.
	local referencedName = value:match("^var%(%s*(--[%w_-]+)%s*%)$")
	if referencedName then
		return resolveColor(referencedName, variables, seen)
	end

	if isHexColor(value) then
		return value
	end

	return nil
end

local function commentTitle(comment)
	comment = comment:gsub("^/%*", ""):gsub("%*/$", "")

	local title
	for line in (comment .. "\n"):gmatch("(.-)\n") do
		line = trim(line)

		-- Ignore decorative separator lines.
		if line ~= "" and line:match("[%w]") then
			title = line
		end
	end

	return title
end

local function renderPaletteCard(sectionItems, name, variables)
	local color = resolveColor(name, variables, {})
	local card = sectionItems:tag("table")
		:addClass("wikitable")
		:addClass("css-palette__card")

	local row = card:tag("tr")

	local swatchCell = row:tag("td")
	if color then
		swatchCell:tag("span")
			:addClass("css-palette__swatch")
			:css("background-color", color)
			:attr("aria-hidden", "true")
	else
		swatchCell:tag("span")
			:addClass("css-palette__swatch--empty")
			:attr("aria-hidden", "true")
	end

	local details = row:tag("td")
	details:tag("code")
		:addClass("css-palette__name")
		:wikitext(mw.text.nowiki(name))

	if color then
		details:tag("br")
		details:tag("code"):wikitext(mw.text.nowiki(color))

		local okhslValue = toOKHSL(color)
		if okhslValue then
			details:tag("br")
			details:tag("code")
				:wikitext(mw.text.nowiki(tostring(okhslValue)))
		end
	end
end

function p.render()
	local title = mw.title.new("MediaWiki:Common.css")
	local css = title and title:getContent()

	if not css then
		return error("Could not read MediaWiki:Common.css.")
	end

	local variables = {}
	local sections = {}
	local sectionOrder = {}
	local currentSection = "Other"

	-- Only display CSS variables w/ "--" prefix
	local function addDeclarations(text, section)
		for name, value in text:gmatch("(%-%-[%w_-]+)%s*:%s*([^;{}]+)%s*;") do
			name = trim(name)
			value = trim(value)
	
			if name:sub(1, 2) == "--" and value ~= "" then
				variables[name] = value
	
				if not sections[section] then
					sections[section] = {}
					table.insert(sectionOrder, section)
				end
	
				table.insert(sections[section], name)
			end
		end
	end

	-- Read declarations between comments. Meaningful comment titles set
	-- the section for subsequent declarations; decorative comments are ignored.
	local position = 1
	while position <= #css do
		local commentStart = css:find("/%*", position)

		if not commentStart then
			addDeclarations(css:sub(position), currentSection)
			break
		end

		addDeclarations(css:sub(position, commentStart - 1), currentSection)

		local commentEnd = css:find("%*/", commentStart + 2)
		if not commentEnd then
			break
		end

		local comment = css:sub(commentStart, commentEnd + 1)
		local heading = commentTitle(comment)

		if heading then
			currentSection = heading
		end

		position = commentEnd + 2
	end

	if #sectionOrder == 0 then
		return "No CSS custom properties found in MediaWiki:Common.css."
	end

	local root = mw.html.create("div"):addClass("css-palette")

	for index, section in ipairs(sectionOrder) do
		root:tag("h2"):wikitext(mw.text.nowiki(section))

		local names = sections[section]
		table.sort(names, function(a, b)
			return a:lower() < b:lower()
		end)

		local sectionItems = root:tag("div"):addClass("css-palette__section")

		for _, name in ipairs(names) do
			renderPaletteCard(sectionItems, name, variables)
		end
	end

	return tostring(root)
end

return p
