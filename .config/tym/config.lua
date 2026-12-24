-- At first, you need to require tym module
local tym = require("tym")
local string = require("string")

local home = os.getenv("HOME")
local BG_TRANSPARENCY = 0.95

-- Gratefully copied from endaaman's dotfiles,
-- adapted to handle Lua modules
function get_module(path)
	local f = io.open(path, "r")
	if f ~= nil then
		io.close(f)
		return dofile(path)
	end
end

local hex_util = get_module(home .. "/.config/tym/lua/hex.lua")
local rgba_util = get_module(home .. "/.config/tym/lua/rgba.lua")

local function unpack_rgba(rgba)
	return rgba.r, rgba.g, rgba.b, rgba.a
end

local function set_bg_color(new_bg_color)
	tym.set("color_background", new_bg_color)
	tym.set("color_window_background", new_bg_color)
end

local function set_bg_transparency(alpha)
	local bg = tym.get("color_background")
	local r, g, b, rgba

	rgba = rgba_util.get_rgba(bg)

	if rgba == nil then
		rgba = hex_util.get_hex(bg)
	end

	r, g, b, _ = unpack_rgba(rgba)

	local bg_trans = rgba_util.to_rgba(r, g, b, alpha)

	set_bg_color(bg_trans)
end

local function toggle_bg_transparency()
	local bg = tym.get("color_background")
	local r, g, b, rgba

	rgba = rgba_util.get_rgba(bg)

	if rgba ~= nil then
		r, g, b, _ = unpack_rgba(rgba)

		local new_bg = hex_util.to_hex(r, g, b)

		set_bg_color(new_bg)
		return
	end

	rgba = hex_util.get_hex(bg)

	r, g, b, _ = unpack_rgba(rgba)

	local new_bg = rgba_util.to_rgba(r, g, b, BG_TRANSPARENCY)

	set_bg_color(new_bg)
end

-- set by table
tym.set_config({
	font = "JetBrains Mono 9",
	cursor_blink_mode = "system",
	bold_is_bright = "true",
	audible_bell = "true",
})

tym.set_keymaps({
	["<Ctrl><Shift>r"] = function()
		tym.reload()
	end,
	["<Ctrl><Alt><Shift>r"] = function()
		tym.reset_config()
		tym.reload()
	end,
	["<Ctrl><Shift>l"] = function()
		local old_bg = tym.get("color_background")
		local old_fg = tym.get("color_foreground")

		set_bg_color(old_fg)
		tym.set("color_foreground", old_bg)
	end,
	["<Ctrl><Shift>t"] = function()
		toggle_bg_transparency()
	end,
	["<Ctrl>equal"] = function()
		tym.set("scale", 100)
	end,
	["<Ctrl><Shift>plus"] = function()
		local s = tym.get("scale") + 10
		tym.set("scale", s)
	end,
	["<Ctrl>minus"] = function()
		local s = tym.get("scale") - 10
		tym.set("scale", s)
	end,
})

set_bg_transparency(BG_TRANSPARENCY)
