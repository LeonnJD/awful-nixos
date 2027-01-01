-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
	hl.exec_cmd("waybar")
	hl.exec_cmd("vicinae server")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("activate-linux")
	hl.exec_cmd("swayosd-server")
	hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY DISPLAY DBUS_SESSION_BUS_ADDRESS XDG_RUNTIME_DIR XDG_SESSION_TYPE XDG_CURRENT_DESKTOP")
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY DISPLAY DBUS_SESSION_BUS_ADDRESS XDG_CURRENT_DESKTOP")
end)

hl.monitor({
	output   = "DP-1",
	mode     = "2560x1440@99.95Hz",
	position = "0x0",
	scale    = "auto",
})

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
	general = {
		gaps_in  = 5,
		gaps_out = 10,
		border_size = 4,
		
		col = {
			active_border   = "rgb(0000FF)",
			inactive_border = "rgb(595959)",
		},
		
		resize_on_border = false,
		allow_tearing = false,
		layout = "dwindle",

		no_focus_fallback = true
	},
	
	decoration = {
		rounding       = 0,
		rounding_power = 1,
		
		-- Change transparency of focused and unfocused windows
		active_opacity   = 1.0,
		inactive_opacity = 0.85,
		
		shadow = {
			enabled = false,
		},
		
		blur = {
			enabled   = true,
			size      = 3,
			passes    = 2,
			vibrancy  = 0.1696,
		},
	},
	
	animations = {
		enabled = true,
	},
})

-- Default springs
hl.curve("boing",     { type = "spring", mass = 0.51, stiffness = 475, dampening = 10 })
hl.curve("boingless", { type = "spring", mass = 0.51, stiffness = 500, dampening = 25 })

hl.animation({ leaf = "global",        enabled = true,  speed = 6, spring = "boing" })
hl.animation({ leaf = "border",        enabled = true,  speed = 6, spring = "boing" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 6, spring = "boing" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 6, spring = "boingless" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 2, bezier = "default" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 6, bezier = "default" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 6, bezier = "default" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 6, bezier = "default" })
hl.animation({ leaf = "layers",        enabled = false,  speed = 6, spring = "boing" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 6, spring = "boing" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 6, spring = "boing" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 6, spring = "boing" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 6, spring = "boing" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 5, spring = "boingless" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 5, spring = "boingless" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 5, spring = "boingless" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 6, spring = "boing" })

hl.config({
	dwindle = {
		preserve_split = true,
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo   = true,
	},
})


---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout  = "us,latam",
		kb_variant = "",
		kb_model   = "",
		kb_options = "grp:win_space_toggle",
		kb_rules   = "",

		follow_mouse = 1,
		sensitivity = 0.1,

		touchpad = {
			natural_scroll = false,
		},
	},

	cursor = {
		inactive_timeout = 3,
	};
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER + "
local ctlMod = "SUPER + CTRL + "
local forceMod = "SUPER + SHIFT + "
local resizeFactor = 20

hl.bind("XF86TouchpadOn", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"))
hl.bind(mainMod .. "Return", hl.dsp.exec_cmd("kitty"))
hl.bind(forceMod .. "Q", hl.dsp.window.close())
hl.bind(mainMod .. "M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. "E", hl.dsp.exec_cmd("dolphin"))
hl.bind(mainMod .. "G", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. "V", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. "F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))

hl.bind(mainMod .. "H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. "L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. "K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. "J", hl.dsp.focus({ direction = "down" }))

hl.bind(forceMod .. "H", hl.dsp.window.move({ direction = "left",  group_aware = false }))
hl.bind(forceMod .. "L", hl.dsp.window.move({ direction = "right", group_aware = false }))
hl.bind(forceMod .. "K", hl.dsp.window.move({ direction = "up",    group_aware = false }))
hl.bind(forceMod .. "J", hl.dsp.window.move({ direction = "down",  group_aware = false }))

hl.bind(ctlMod .. "H", hl.dsp.window.resize({ x = -resizeFactor, y = 0  , relative = true}), {repeating = true})
hl.bind(ctlMod .. "L", hl.dsp.window.resize({ x = resizeFactor , y = 0  , relative = true}), {repeating = true})
hl.bind(ctlMod .. "K", hl.dsp.window.resize({ x = 0  , y = -resizeFactor, relative = true}), {repeating = true})
hl.bind(ctlMod .. "J", hl.dsp.window.resize({ x = 0  , y = resizeFactor , relative = true}), {repeating = true})


for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. key,  hl.dsp.focus({ workspace = i}))
	hl.bind(forceMod .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. "Tab", function()
	local window = hl.get_active_window()
	if not window then return end

	hl.dispatch(hl.dsp.window.cycle_next({
		floating = not window.floating,
		tiled = window.floating,
	}))
end, {})

hl.bind(mainMod .. "mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. "mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume raise; swayosd-client --output-volume unmute"), { locked = true, repeating = true, ignore_mods = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume lower; swayosd-client --output-volume unmute"), { locked = true, repeating = true, ignore_mods = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"),                                  { locked = true, repeating = true, ignore_mods = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),                                { locked = true, repeating = true, ignore_mods = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                                               { locked = true, repeating = true, ignore_mods = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                                               { locked = true, repeating = true, ignore_mods = true })

hl.bind(mainMod .. "Super_L", hl.dsp.exec_cmd("vicinae toggle"), {release = true})
hl.bind("Print", hl.dsp.exec_cmd("grimblast --freeze copy area"))

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

local suppressMaximizeRule = hl.window_rule({
	name  = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	name  = "fix-xwayland-drags",
	match = {
		class      = "^$",
		title      = "^$",
		xwayland   = true,
		float      = true,
		fullscreen = false,
		pin        = false,
	},
	no_focus = true,
})

hl.window_rule({
	name  = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move  = "20 monitor_h-120",
	float = true,
})

hl.layer_rule({
	match = { namespace = "vicinae" },
	name = "vicinae-no-animation",
	no_anim = true,
})

hl.layer_rule({
	match = { namespace = "swayosd" },
	name = "syawosd",
	no_anim = true,
})
