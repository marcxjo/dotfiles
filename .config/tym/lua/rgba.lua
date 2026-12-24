local M = {}

local function is_rgba(color)
	local prefix_match = string.match(color, "^rgba")

	return prefix_match ~= nil
end

local function parse_rgba(color)
	local rgb = {}
	local transparency

	local i = 1
	for match in string.gmatch(color, "%d+,") do
		if i > 3 then
			break
		end

		local decimal_digits = string.gsub(match, ",", "")

		rgb[i] = decimal_digits

		i = i + 1
	end

	local transparency_match = string.match(color, "(%d+%.?%d*)%)")

	if transparency_match == nil then
		transparency = 0
	else
		transparency = transparency_match
	end

	return rgb[1], rgb[2], rgb[3], transparency
end
function M.get_rgba(color)
	if not is_rgba(color) then
		return nil
	end

	local r, g, b, a = parse_rgba(color)

	return { r = r, g = g, b = b, a = a }
end

function M.to_rgba(r, g, b, a)
	local current_locale = os.setlocale(nil)

	os.setlocale("C")

	local rgba_str = "rgba(" .. r .. ", " .. g .. ", " .. b

	if a ~= nil then
		rgba_str = rgba_str .. ", " .. a
	end

	rgba_str = rgba_str .. ")"

	os.setlocale(current_locale)

	return rgba_str
end

return M
