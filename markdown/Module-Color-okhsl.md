---
title: "Module:Color/okhsl"
wiki_url: "https://wiki.warframe.com/w/Module/Color/okhsl"
wiki_timestamp: "2026-12-06T04:46:39Z"
---

*Documentation for this module may be created at [Module:Color/okhsl/doc](/w/Module:Color/okhsl/doc?action=edit&redlink=1 "Module:Color/okhsl/doc (page does not exist)")*

```lua
---	Hex code to Okhsl converter for use on [[Color Palettes]], [[Template:ColorPickerOkhsl]], and [[Template:ColorPickerOkhslHorizontal]]
--	Requires no dependencies
--	Ported to Scribunto Lua using GPT-6 Luna from https://gist.github.com/facelessuser/f1d8563aa3a636c47a95a95371d1eb3c
--	Further reading on Okhsl: https://bottosson.github.io/posts/colorpicker/
--	
--	Licenses
--	
--	Oklab translation script license
--	Translation to/from Oklab is licenced under MIT by the original author, all
--	other code also licensed under MIT: Copyright (c) 2021 Isaac Muse.
--	
--	Oklab license
--	Copyright (c) 2021 Björn Ottosson
--	Permission is hereby granted, free of charge, to any person obtaining a copy of
--	this software and associated documentation files (the "Software"), to deal in
--	the Software without restriction, including without limitation the rights to
--	use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies
--	of the Software, and to permit persons to whom the Software is furnished to do
--	so, subject to the following conditions:
--	The above copyright notice and this permission notice shall be included in all
--	copies or substantial portions of the Software.
--	THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
--	IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
--	FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
--	AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
--	LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
--	OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
--	SOFTWARE.

local p = {}

---	Clamp a number to an inclusive range.
--	@param x number Value to clamp.
--	@param lo number Lower bound.
--	@param hi number Upper bound.
--	@return number clamped Value within the range.
local function clamp(x, lo, hi)
	return math.max(lo, math.min(hi, x))
end

---	Calculate the two-argument arctangent, with a fallback for Lua versions
--	that do not provide `math.atan2`.
--	@param y number Y coordinate.
--	@param x number X coordinate.
--	@return number angle Angle in radians.
local function atan2(y, x)
	if math.atan2 then
		return math.atan2(y, x)
	end
	if x > 0 then return math.atan(y / x) end
	if x < 0 and y >= 0 then return math.atan(y / x) + math.pi end
	if x < 0 and y < 0 then return math.atan(y / x) - math.pi end
	if x == 0 and y > 0 then return math.pi / 2 end
	if x == 0 and y < 0 then return -math.pi / 2 end
	return 0
end

---	Convert an sRGB channel value from gamma-encoded to linear light.
--	@param x number Normalized sRGB channel, from 0 to 1.
--	@return number linear Linear-light channel value.
local function srgbToLinear(x)
	if x <= 0.04045 then
		return x / 12.92
	end
	return ((x + 0.055) / 1.055) ^ 2.4
end

--- Convert linear RGB values to Oklab.
--	@param r number Linear red channel.
--	@param g number Linear green channel.
--	@param b number Linear blue channel.
--	@return number L Oklab lightness.
--	@return number a Oklab green–red axis.
--	@return number bLab Oklab blue–yellow axis.
local function linearRgbToOklab(r, g, b)
	local l = 0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b
	local m = 0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b
	local s = 0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b

	l = (l < 0 and -((-l) ^ (1 / 3))) or (l ^ (1 / 3))
	m = (m < 0 and -((-m) ^ (1 / 3))) or (m ^ (1 / 3))
	s = (s < 0 and -((-s) ^ (1 / 3))) or (s ^ (1 / 3))

	return
		0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
		1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
		0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s
end

--- Convert Oklab values to linear RGB.
--	@param L number Oklab lightness.
--	@param a number Oklab green–red axis.
--	@param bLab number Oklab blue–yellow axis.
--	@return number r Linear red channel.
--	@return number g Linear green channel.
--	@return number b Linear blue channel.
local function oklabToLinearRgb(L, a, bLab)
	local l_ = L + 0.3963377774 * a + 0.2158037573 * bLab
	local m_ = L - 0.1055613458 * a - 0.0638541728 * bLab
	local s_ = L - 0.0894841775 * a - 1.2914855480 * bLab

	local l, m, s = l_ ^ 3, m_ ^ 3, s_ ^ 3

	return
		4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
		-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
		-0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s
end

---	Check whether an Oklab color lies inside the linear sRGB gamut.
--	@param L number Oklab lightness.
--	@param C number Oklab chroma.
--	@param aDir number Hue direction on the Oklab a axis.
--	@param bDir number Hue direction on the Oklab b axis.
--	@return boolean inGamut True if the converted RGB channels are in gamut.
local function inGamut(L, C, aDir, bDir)
	local r, g, b = oklabToLinearRgb(L, C * aDir, C * bDir)
	local eps = 1e-9

	return r >= -eps and r <= 1 + eps
	   and g >= -eps and g <= 1 + eps
	   and b >= -eps and b <= 1 + eps
end

---	Find the maximum in-gamut chroma for a given lightness and hue.
--	@param L number Oklab lightness.
--	@param aDir number Hue direction on the Oklab a axis.
--	@param bDir number Hue direction on the Oklab b axis.
--	@return number maxC Maximum in-gamut chroma found by binary search.
local function maxChroma(L, aDir, bDir)
	local lo, hi = 0, 0.5

	for _ = 1, 24 do
		local mid = (lo + hi) / 2
		if inGamut(L, mid, aDir, bDir) then
			lo = mid
		else
			hi = mid
		end
	end

	return lo
end

---	Apply the OKHSL toe curve to Oklab lightness.
--	@param x number Oklab lightness.
--	@return number lightness Toe-adjusted lightness.
local function toe(x)
	local k1, k2 = 0.206, 0.03
	local k3 = (1 + k1) / (1 + k2)

	return 0.5 * (
		k3 * x - k1
		+ math.sqrt((k3 * x - k1) ^ 2 + 4 * k2 * k3 * x)
	)
end

---	Estimate the lower, middle, and maximum chroma values for an OKHSL hue.
--	@param L number Oklab lightness.
--	@param aDir number Hue direction on the Oklab a axis.
--	@param bDir number Hue direction on the Oklab b axis.
--	@return number c0 Lower chroma transition value.
--	@return number cMid Middle chroma transition value.
--	@return number cMax Maximum in-gamut chroma at the given lightness.
local function getChromaValues(L, aDir, bDir)
	-- Approximate the hue's gamut cusp by maximizing chroma over lightness.
	local left, right = 0.001, 0.999
	local ratio = 0.618033988749895
	local x1 = right - ratio * (right - left)
	local x2 = left + ratio * (right - left)
	local y1 = maxChroma(x1, aDir, bDir)
	local y2 = maxChroma(x2, aDir, bDir)

	for _ = 1, 20 do
		if y1 < y2 then
			left, x1, y1 = x1, x2, y2
			x2 = left + ratio * (right - left)
			y2 = maxChroma(x2, aDir, bDir)
		else
			right, x2, y2 = x2, x1, y1
			x1 = right - ratio * (right - left)
			y1 = maxChroma(x1, aDir, bDir)
		end
	end

	local cuspL = (left + right) / 2
	local cuspC = maxChroma(cuspL, aDir, bDir)
	local cMax = maxChroma(L, aDir, bDir)

	local sMax = cuspC / cuspL
	local tMax = cuspC / (1 - cuspL)
	local k = cMax / math.min(L * sMax, (1 - L) * tMax)

	-- Smooth approximation for the middle of the saturation curve.
	local sMid = 0.11516993 + 1 / (
		7.44778970 + 4.15901240 * bDir
		+ aDir * (
			-2.19557347 + 1.75198401 * bDir
			+ aDir * (
				-2.13704948 - 10.02301043 * bDir
				+ aDir * (-4.24894561 + 5.38770819 * bDir + 4.69891013 * aDir)
			)
		)
	)

	local tMid = 0.11239642 + 1 / (
		1.61320320 - 0.68124379 * bDir
		+ aDir * (
			0.40370612 + 0.90148123 * bDir
			+ aDir * (
				-0.27087943 + 0.61223990 * bDir
				+ aDir * (0.00299215 - 0.45399568 * bDir - 0.14661872 * aDir)
			)
		)
	)

	local ca = L * sMid
	local cb = (1 - L) * tMid
	local cMid = 0

	if ca > 0 and cb > 0 then
		cMid = 0.9 * k * (
			1 / (1 / ca ^ 4 + 1 / cb ^ 4)
		) ^ 0.25
	end

	ca = L * 0.4
	cb = (1 - L) * 0.8

	local c0 = 0
	if ca > 0 and cb > 0 then
		c0 = math.sqrt(1 / (1 / ca ^ 2 + 1 / cb ^ 2))
	end

	return c0, cMid, cMax
end

---	Convert a 3-, 4-, 6-, or 8-digit hexadecimal sRGB color to formatted OKHSL values.
--	For 8-digit hex values, we will ignore the transparency and drop the last 2 digits.
--	@param hex string Hex color, optionally prefixed with `#`.
--	@return string|nil result Formatted hue, saturation, and lightness, or nil if invalid.
function p._convertHex(hex)
	hex = tostring(hex or ""):gsub("^%s+", ""):gsub("%s+$", "")
	hex = hex:gsub("^#", "")

	if #hex == 3 or #hex == 4 then
		-- Expand #RGB or #RGBA; ignore alpha in #RGBA.
		hex = hex:sub(1, 1):rep(2)
			.. hex:sub(2, 2):rep(2)
			.. hex:sub(3, 3):rep(2)
	elseif #hex == 8 then
		-- Keep RRGGBB; ignore the final AA transparency byte.
		hex = hex:sub(1, 6)
	end
	
	if not hex:match("^%x%x%x%x%x%x$") then
		return nil
	end

	local r = srgbToLinear(tonumber(hex:sub(1, 2), 16) / 255)
	local g = srgbToLinear(tonumber(hex:sub(3, 4), 16) / 255)
	local b = srgbToLinear(tonumber(hex:sub(5, 6), 16) / 255)

	local L, a, labB = linearRgbToOklab(r, g, b)
	local C = math.sqrt(a * a + labB * labB)

	if C < 1e-7 or L <= 0 or L >= 1 then
		return string.format("—, 0.0%%, %.1f%%", toe(L) * 100)
	end

	local aDir, bDir = a / C, labB / C
	local hue = (math.deg(atan2(labB, a)) + 360) % 360
	local c0, cMid, cMax = getChromaValues(L, aDir, bDir)

	local saturation
	if C < cMid then
		local k1 = 0.8 * c0
		local k2 = 1 - k1 / cMid
		local t = C / (k1 + k2 * C)
		saturation = 0.8 * t
	else
		local k1 = 0.2 * cMid * cMid * 1.25 * 1.25 / c0
		local k2 = 1 - k1 / (cMax - cMid)
		local t = (C - cMid) / (k1 + k2 * (C - cMid))
		saturation = 0.8 + 0.2 * t
	end

	return string.format(
		"%.1f°, %.1f%%, %.1f%%",
		hue,
		clamp(saturation, 0, 1) * 100,
		clamp(toe(L), 0, 1) * 100
	)
end

--- Scribunto entry point for converting a hex color to OKHSL.
--	@param frame table Scribunto frame; the first positional argument or `hex` parameter supplies the color.
--	@return string result Formatted OKHSL values, or an error span for invalid input.
function p.convert(frame)
	local hex = frame.args[1] or frame.args.hex or ""
	return p._convertHex(hex) or error("Invalid hex color")
end

return p
```

