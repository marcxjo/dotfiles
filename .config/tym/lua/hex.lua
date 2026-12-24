local M = {}

local function h(num)
	return string.format("%x", num)
end

local function is_hex(color)
	return string.match(color, "^#")
end

local function parse_hex(color)
	local rgb = {}

	local i = 1
	for match in string.gmatch(color, "%x%x") do
		if i > 3 then
			break
		end

		local decimal_digits = tonumber(match, 16)

		rgb[i] = decimal_digits

		i = i + 1
	end

	return rgb[1], rgb[2], rgb[3]
end

function M.get_hex(color)
	if not is_hex(color) then
		return nil
	end

	local r, g, b = parse_hex(color)

	return { r = r, g = g, b = b, a = 0 }
end

function M.to_hex(r, g, b)
	return "#" .. h(r) .. h(g) .. h(b)
end

return M
