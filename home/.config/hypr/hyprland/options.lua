local globals = require("hyprland.globals")

hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 1,
		col = {
			active_border = globals.fg,
			inactive_border = globals.bg,
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "monocle",
	},
	decoration = {
		rounding = 0,
		shadow = { enabled = false },
		blur = { enabled = false },
	},
	input = {
		-- secondary layout is swapped at runtime, see keybinds.lua
		kb_layout = "us,ir",
		kb_variant = ",",
		kb_options = "grp:caps_toggle",
	},
	cursor = {
		no_warps = true,
		zoom_detached_camera = false,
	},
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
	},
	binds = {
		allow_pin_fullscreen = true,
		scroll_event_delay = 10,
	},
	ecosystem = {
		no_donation_nag = true,
	},
	render = {
		cm_auto_hdr = 0, -- fix for fullscreen mpv failing when on external monitor (disables HDR)
	},
})

hl.animation({ leaf = "global", enabled = true, speed = 2, bezier = "default" })

hl.monitor({
	output = "eDP-1",
	mode = "2560x1600@60",
	position = "0x0",
	scale = "1.6",
})
hl.monitor({
	output = "HDMI-A-5",
	mode = "3840x2160@60",
	position = "1600x0",
	scale = "1.875",
})
