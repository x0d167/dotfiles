--------------------------
---- BASE KEYBINDINGS ----
--------------------------
-- Core Hyprland keybinds that work on any system
-- Independent of shell/launcher/custom scripts

local mod = "SUPER"
local term = "kitty"
local term2 = "ghostty"
local browser = "~/.local/bin/zen-browser"
local files = "dolphin"
local scripts = "~/.local/scripts/"

-----------------------
---- APPLICATIONS -----
-----------------------

hl.bind(mod .. " + T", hl.dsp.exec_cmd(term), { description = "Launch terminal" })
hl.bind(mod .. " + SHIFT + T", hl.dsp.exec_cmd(term2), { description = "Launch terminal" })
hl.bind(mod .. " + B", hl.dsp.exec_cmd(browser), { description = "Launch browser" })
hl.bind(mod .. " + E", hl.dsp.exec_cmd("pkill " .. files .. " || " .. files), { description = "Toggle file explorer" })
hl.bind("F13", hl.dsp.exec_cmd("voxtype record toggle"), { description = "voxtype dictation" })

-----------------------
---- WINDOW MGMT ------
-----------------------

hl.bind(mod .. " + Q", hl.dsp.window.kill(), { description = "kill active window" })
hl.bind(mod .. " + W", hl.dsp.window.close(), { description = "close active window" })
hl.bind("CTRL + ALT + F", hl.dsp.window.fullscreen({ action = "toggle" }), { description = "Toggle fullscreen" })
hl.bind(mod .. " + P", hl.dsp.window.pseudo({ action = "toggle" }), { description = "Pseudo-tile window" })
hl.bind(
	mod .. " + slash",
	hl.dsp.exec_cmd("kitten quick-access-terminal"),
	{ description = "Toggle the quick kitty terminal" }
)

hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })

-- Toggle all mapped windows on current workspace between float and tiled
hl.bind(mod .. " + SHIFT + V", function()
	local current_ws = hl.get_active_workspace().id
	local ws_windows = {}
	local any_tiled = false

	-- Collect windows on current workspace
	for _, win in ipairs(hl.get_windows()) do
		if win.workspace.id == current_ws and win.mapped then
			table.insert(ws_windows, win)
			-- Check if at least one window is currently tiled
			if not win.floating then
				any_tiled = true
			end
		end
	end

	-- If there's at least one tiled window, float EVERYTHING.
	-- Otherwise, unfloat EVERYTHING to restore tiled layout.
	local target_floating = any_tiled

	for _, win in ipairs(ws_windows) do
		if win.floating ~= target_floating then
			hl.dispatch(hl.dsp.window.float({
				action = target_floating and "enable" or "disable",
				window = win,
			}))
		end
	end
end, { description = "Toggle workspace floating state" })

-- Focus windows
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "l" }), { description = "Focus left" })
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "r" }), { description = "Focus right" })
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "u" }), { description = "Focus up" })
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "d" }), { description = "Focus down" })
hl.bind(mod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "d" }))

-- Swap windows
hl.bind(mod .. " + ALT + H", hl.dsp.window.swap({ direction = "l" }), { description = "Swap left" })
hl.bind(mod .. " + ALT + L", hl.dsp.window.swap({ direction = "r" }), { description = "Swap right" })
hl.bind(mod .. " + ALT + K", hl.dsp.window.swap({ direction = "u" }), { description = "Swap up" })
hl.bind(mod .. " + ALT + J", hl.dsp.window.swap({ direction = "d" }), { description = "Swap down" })
hl.bind(mod .. " + ALT + left", hl.dsp.window.swap({ direction = "l" }))
hl.bind(mod .. " + ALT + right", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mod .. " + ALT + up", hl.dsp.window.swap({ direction = "u" }))
hl.bind(mod .. " + ALT + down", hl.dsp.window.swap({ direction = "d" }))

-- Cycle through windows
hl.bind("ALT + ESCAPE", function()
	hl.dispatch(hl.dsp.window.cycle_next({ tiled = true }))
	hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, { repeating = true })

--------------------------------------------------------------------------------
-- Dynamic Binds
--------------------------------------------------------------------------------

-- Helper function to detect the active workspace's layout
local function get_current_layout()
	local ws = hl.get_active_workspace()
	if ws and ws.tiled_layout and ws.tiled_layout ~= "" then
		return ws.tiled_layout
	end
	return hl.get_config("general.layout")
end

-- MOD + F
-- Scrolling layout -> Maximize column
-- Other layouts    -> Toggle maximized window
hl.bind(mod .. " + F", function()
	if get_current_layout() == "scrolling" then
		hl.dispatch(hl.dsp.layout("fit active"))
	else
		hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
	end
end, { description = "Maximize mode Scrolling/Other" })

-- MOD + SHIFT + F
-- Scrolling layout -> Fit visible
-- Other layouts    -> Toggle true fullscreen
hl.bind(mod .. " + SHIFT + F", function()
	if get_current_layout() == "scrolling" then
		hl.dispatch(hl.dsp.layout("fit expand"))
	else
		hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
	end
end, { description = "Fit visible (scrolling) / Fullscreen (other)" })

-- MOD + ALT + F
-- Scrolling layout -> Fit all
hl.bind(mod .. " + ALT + F", function()
	if get_current_layout() == "scrolling" then
		hl.dispatch(hl.dsp.layout("fit all"))
	end
end, { description = "Fit all (scrolling)" })

-- MOD + R
-- Scrolling layout -> Enter colresize submap
-- Other layouts    -> Enter resize submap
hl.bind(mod .. " + R", function()
	if get_current_layout() == "scrolling" then
		hl.dispatch(hl.dsp.submap("colresize"))
	else
		hl.dispatch(hl.dsp.submap("resize"))
	end
end, { description = "Enter layout resize mode" })

--------------------------------------------------------------------------------
-- Submap Definitions
--------------------------------------------------------------------------------

hl.define_submap("colresize", function()
	hl.bind("L", hl.dsp.layout("colresize +conf"), { description = "Next explicit column width" })
	hl.bind("right", hl.dsp.layout("colresize +conf"))
	hl.bind("H", hl.dsp.layout("colresize -conf"), { description = "Prev explicit column width" })
	hl.bind("left", hl.dsp.layout("colresize -conf"))
	hl.bind("Escape", hl.dsp.submap("reset"), { description = "Exit colresize mode" })
end)

hl.define_submap("resize", function()
	hl.bind("H", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { description = "Resize left" })
	hl.bind("L", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { description = "Resize right" })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { description = "Resize up" })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { description = "Resize down" })
	hl.bind("left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
	hl.bind("right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))
	hl.bind("Escape", hl.dsp.submap("reset"), { description = "Exit resize mode" })
end)

-- Quick resize (outside resize mode)
hl.bind(
	"ALT + CTRL + SHIFT + H",
	hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
	{ description = "Quick resize left" }
)
hl.bind(
	"ALT + CTRL + SHIFT + L",
	hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
	{ description = "Quick resize right" }
)
hl.bind(
	"ALT + CTRL + SHIFT + K",
	hl.dsp.window.resize({ x = 0, y = -100, relative = true }),
	{ description = "Quick resize up" }
)
hl.bind(
	"ALT + CTRL + SHIFT + J",
	hl.dsp.window.resize({ x = 0, y = 100, relative = true }),
	{ description = "Quick resize down" }
)
hl.bind("ALT + CTRL + SHIFT + left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
hl.bind("ALT + CTRL + SHIFT + right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
hl.bind("ALT + CTRL + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
hl.bind("ALT + CTRL + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))

-----------------------
---- WORKSPACES -------
-----------------------

-- Navigate to workspace
for i = 1, 9 do
	hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }), { description = "Switch to workspace " .. i })
end
hl.bind(mod .. " + 0", hl.dsp.focus({ workspace = 10 }), { description = "Switch to workspace 10" })

-- Cycle workspaces
hl.bind(mod .. " + comma", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace" })
hl.bind(mod .. " + period", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace" })

-- Move window to workspace
for i = 1, 9 do
	hl.bind(
		mod .. " + SHIFT + " .. i,
		hl.dsp.window.move({ workspace = i }),
		{ description = "Move to workspace " .. i }
	)
end
hl.bind(mod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }), { description = "Move to workspace 10" })

-- Special workspace (scratchpad)
hl.bind(mod .. " + X", hl.dsp.workspace.toggle_special("magic"), { description = "Toggle special workspace" })
hl.bind(
	mod .. " + SHIFT + X",
	hl.dsp.window.move({ workspace = "special:magic" }),
	{ description = "Move to special workspace" }
)

-- Scroll through workspaces with mouse wheel
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-----------------------
---- SYSTEM CONTROL ---
-----------------------

-- hl.bind("CTRL + ALT + L",      hl.dsp.exec_cmd("hyprlock"),  { description = "Lock screen" })
-- hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("wlogout"),   { description = "Power menu" })
hl.bind(mod .. " + CTRL + R", hl.dsp.exec_cmd("hyprctl reload"), { description = "Reload Hyprland" })

-----------------------
---- MOUSE BINDINGS ---
-----------------------

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-----------------------
---- MULTIMEDIA -------
-----------------------

-- Volume control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { repeating = true })

-- Brightness control
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true })

-- Media playback
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

---------------------------
---- SHELL KEYBINDINGS ----
---------------------------
-- Noctalia specific keybinds
-- Custom scripts and application shortcuts

---------------------------
---- SHELL COMMANDS -------
---------------------------

hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("noctalia msg panel-toggle session"), { description = "Session menu" })
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd("noctalia msg session lock"), { description = "Lock screen" })
hl.bind(mod .. " + Space", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"), { description = "Launcher toggle" })

hl.bind(
	mod .. " + SHIFT + W",
	hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"),
	{ description = "Wallpaper selector" }
)
-- TODO Testing this picker
hl.bind("ALT + W", hl.dsp.exec_cmd("kwepaperpicker toggle"), { description = "Alternate wallpaper selector" })
hl.bind(
	mod .. " + ALT + S",
	hl.dsp.exec_cmd("noctalia msg settings-toggle"),
	{ description = "Toggle noctalia system settings" }
)
hl.bind(
	"ALT + TAB",
	hl.dsp.exec_cmd("noctalia msg window-switcher"),
	{ description = "Classic Window Switcher Alt+Tab" }
)

---------------------------
---- CUSTOM SCRIPTS -------
---------------------------

hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-region"), { description = "Screenshot" })
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"), { description = "Screenshot" })

---------------------------
---- PYPR SCRATCHPADS -----
---------------------------

hl.bind(mod .. " + ALT + B", hl.dsp.exec_cmd("pypr toggle btop"), { description = "Toggle btop scratchpad" })
hl.bind(mod .. " + ALT + K", hl.dsp.exec_cmd("pypr toggle keymapp"), { description = "Toggle keymapp scratchpad" })
-- hl.bind(mod .. " + ALT + C", hl.dsp.exec_cmd("pypr toggle signal"), { description = "Toggle Signal scratchpad" })
hl.bind(
	mod .. " + CTRL + R",
	hl.dsp.exec_cmd("hyprctl reload && pypr reload"),
	{ description = "Reload Hyprland + pypr" }
)

---------------------------
---- APP SHORTCUTS --------
---------------------------

hl.bind(
	mod .. " + ALT + U",
	hl.dsp.exec_cmd(term .. " --class floating-update -e update"),
	{ description = "System update" }
)

hl.bind("ALT + Space", hl.dsp.exec_cmd("vicinae toggle"), { description = "Toggle Vicinae Launcher" })
