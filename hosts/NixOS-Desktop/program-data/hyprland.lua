-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
	output = "DP-1",
	mode = "1920x1080@240",
	position = "0x680",
	scale = "1.0",
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@60",
	position = "1920x0",
	scale = "1.0",
	transform = 1,
	disabled = true,
})

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "ghostty"
-- local fileManager       = "yazi"
local menu = "wofi --show drun"
local shell = "eval $DESKTOP_SHELL"
local wallpaper_manager = "$WALLPAPER_MANAGER"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function ()
--   hl.exec_cmd(terminal)
-- end)

hl.on("hyprland.start", function()
	hl.exec_cmd(wallpaper_manager)
	hl.exec_cmd(shell)
	hl.exec_cmd("wl-paste --type text --watch cliphist store")
	hl.exec_cmd("wl-paste --type image --watch cliphist store")

	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,

		border_size = 1,

		col = {
			active_border = { colors = { "rgba(8aadf4ee)", "rgba(8aadf4ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		allow_tearing = false,
		layout = "dwindle",
	},

	decoration = {
		rounding = 0,
		rounding_power = 1,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
	-- Fix HDR fullscreen flash
	render = {
		cm_auto_hdr = 0,
	},
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.25, -0.05 }, { 0.00, 1.00 } } })

-- Default springs
hl.curve("easy", { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

-- My Animations
hl.curve("window", { type = "bezier", points = { { 0.45, 1.20 }, { 0.70, 1.00 } } })
hl.curve("workspace-switch", { type = "bezier", points = { { 0.00, 0.60 }, { 0.25, 0.90 } } })

hl.animation({ leaf = "global", enabled = true, speed = 10.0, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "window" }) -- Custom Animation
-- hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.10, spring = "easy",          style = "popin 87%" });
-- hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",        style = "popin 87%" });
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, 00, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.50, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.00, bezier = "workspace-switch", style = "slide" }) -- Custom Animation
-- hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear",     style = "fade" });
-- hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear",     style = "fade" });
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7.00, bezier = "quick" })

hl.animation({
	leaf = "specialWorkspaceIn",
	enabled = true,
	speed = 4.00,
	bezier = "workspace-switch",
	style = "slide top",
})
hl.animation({
	leaf = "specialWorkspaceOut",
	enabled = true,
	speed = 4.00,
	bezier = "workspace-switch",
	style = "slide bottom",
})

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		orientation = "center",
		mfact = 0.5,
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 1, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us,us",
		kb_variant = ",dvorak",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},
	},

	cursor = {
		hide_on_key_press = true,
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind("CTRL + SUPER + ALT + SPACE", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("togglesplit")) -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
-- Vim keybindings
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Use print screen key to take screenshot
hl.bind("PRINT", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]]))

-- resize keybindings
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))

hl.define_submap("resize", function()
	hl.bind("H", hl.dsp.window.resize({ x = -15, y = 0, relative = true }), { repeating = true })
	hl.bind("L", hl.dsp.window.resize({ x = 15, y = 0, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = -15, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = 15, relative = true }), { repeating = true })

	hl.bind("left", hl.dsp.window.resize({ x = -15, y = 0, relative = true }), { repeating = true })
	hl.bind("right", hl.dsp.window.resize({ x = 15, y = 0, relative = true }), { repeating = true })
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = -15, relative = true }), { repeating = true })
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = 15, relative = true }), { repeating = true })

	-- Move focus with mainMod + arrow keys
	hl.bind("ALT" .. " + left", hl.dsp.focus({ direction = "left" }))
	hl.bind("ALT" .. " + right", hl.dsp.focus({ direction = "right" }))
	hl.bind("ALT" .. " + up", hl.dsp.focus({ direction = "up" }))
	hl.bind("ALT" .. " + down", hl.dsp.focus({ direction = "down" }))

	hl.bind("ALT" .. " + H", hl.dsp.focus({ direction = "left" }))
	hl.bind("ALT" .. " + L", hl.dsp.focus({ direction = "right" }))
	hl.bind("ALT" .. " + K", hl.dsp.focus({ direction = "up" }))
	hl.bind("ALT" .. " + J", hl.dsp.focus({ direction = "down" }))

	-- Allow to move to other modes
	hl.bind(mainMod .. " + B", hl.dsp.submap("move"))
	hl.bind(mainMod .. " + O", hl.dsp.submap("session"))

	-- Bind submap escape key
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- window move keybindings
hl.bind(mainMod .. " + B", hl.dsp.submap("move"))

hl.define_submap("move", function()
	hl.bind("H", hl.dsp.window.move({ direction = "left" }), { repeating = true })
	hl.bind("L", hl.dsp.window.move({ direction = "right" }), { repeating = true })
	hl.bind("K", hl.dsp.window.move({ direction = "up" }), { repeating = true })
	hl.bind("J", hl.dsp.window.move({ direction = "down" }), { repeating = true })

	hl.bind("left", hl.dsp.window.move({ direction = "left" }), { repeating = true })
	hl.bind("right", hl.dsp.window.move({ direction = "right" }), { repeating = true })
	hl.bind("up", hl.dsp.window.move({ direction = "up" }), { repeating = true })
	hl.bind("down", hl.dsp.window.move({ direction = "down" }), { repeating = true })

	-- Move focus with mainMod + arrow keys
	hl.bind("ALT" .. " + left", hl.dsp.focus({ direction = "left" }))
	hl.bind("ALT" .. " + right", hl.dsp.focus({ direction = "right" }))
	hl.bind("ALT" .. " + up", hl.dsp.focus({ direction = "up" }))
	hl.bind("ALT" .. " + down", hl.dsp.focus({ direction = "down" }))

	hl.bind("ALT" .. " + H", hl.dsp.focus({ direction = "left" }))
	hl.bind("ALT" .. " + L", hl.dsp.focus({ direction = "right" }))
	hl.bind("ALT" .. " + K", hl.dsp.focus({ direction = "up" }))
	hl.bind("ALT" .. " + J", hl.dsp.focus({ direction = "down" }))

	-- Allow to move to other modes
	hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
	hl.bind(mainMod .. " + O", hl.dsp.submap("session"))

	-- Bind submap escape keybindings
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Session options
hl.bind(mainMod .. " + O", hl.dsp.submap("session"))

hl.define_submap("session", function()
	hl.bind(
		"M",
		hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
	)
	hl.bind("S", hl.dsp.exec_cmd("shutdown now"))
	hl.bind("R", hl.dsp.exec_cmd("reboot"))

	hl.bind("N", function()
		hl.dispatch(hl.dsp.exec_cmd("eval $NOTIFICATION_OPEN"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)

	hl.bind(
		"code:21" --[[ = ]],
		hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
		{ locked = true, repeating = true }
	)
	hl.bind(
		"code:20" --[[ - ]],
		hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
		{ locked = true, repeating = true }
	)
	hl.bind("0", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })

	-- Enter special layout mode
	hl.bind(mainMod .. " + L", hl.dsp.submap("layout"))

	-- Allow to move to other modes
	hl.bind(mainMod .. " + B", hl.dsp.submap("move"))
	hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))

	-- Bind submap escape keybindings
	hl.bind("escape", hl.dsp.submap("reset"))
end)

hl.define_submap("layout", function()
	hl.bind("D", function()
		hl.config({ general = { layout = "dwindle" } })
	end) -- switch to default layout
	hl.bind("M", function()
		hl.config({ general = { layout = "master" } })
	end) -- swithc to master layout, one big window in the center and the other windows stack verically on the left and right;
	hl.bind("S", function()
		hl.config({ general = { layout = "scrolling" } })
	end) -- switch to infinite scrolling layout

	hl.bind("escape", hl.dsp.submap("reset"))
end)

local numpad_binds = {
	[1] = "KP_End",
	[2] = "KP_Down",
	[3] = "KP_Next",
	[4] = "KP_Left",
	[5] = "KP_Begin",
	[6] = "KP_Right",
	[7] = "KP_Home",
	[8] = "KP_Up",
	[9] = "KP_Prior",
	[10] = "KP_Insert",
}

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = tostring(i), follow = false }))

	hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.focus({ workspace = (i + 6) }))
	hl.bind(mainMod .. " + CTRL + SHIFT + " .. key, hl.dsp.window.move({ workspace = tostring(i + 6), follow = false }))

	hl.bind(mainMod .. " + " .. numpad_binds[i], hl.dsp.focus({ workspace = i }))
	hl.bind(
		mainMod .. " + SHIFT + " .. numpad_binds[i],
		hl.dsp.window.move({ workspace = tostring(i), follow = false })
	)
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.workspace_rule({ workspace = "1", monitor = "DP-1" })
hl.workspace_rule({ workspace = "2", monitor = "DP-1" })
hl.workspace_rule({ workspace = "3", monitor = "DP-1" })
hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "7", monitor = "DP-1" })
hl.workspace_rule({ workspace = "8", monitor = "DP-1" })
hl.workspace_rule({ workspace = "9", monitor = "DP-1" })
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "11", monitor = "DP-1-A-1" })
hl.workspace_rule({ workspace = "12", monitor = "DP-1-A-1" })

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

suppressMaximizeRule:set_enabled(true)

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Make quickshell overlap other windows
hl.config({
	layerrule = {
		"overlay, quickshell",
	},
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})
