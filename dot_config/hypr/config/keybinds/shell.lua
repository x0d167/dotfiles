---------------------------
---- SHELL KEYBINDINGS ----
---------------------------
-- Noctalia-shell / Quickshell specific keybinds
-- Custom scripts and application shortcuts

local mod = "SUPER"
local term = "kitty"
local scripts = "~/.local/scripts/"

---------------------------
---- SHELL COMMANDS -------
---------------------------

hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("noctalia msg panel-toggle session"), { description = "Session menu" })
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd("noctalia msg session lock"), { description = "Lock screen" })
hl.bind(mod .. " + Space", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"), { description = "Launcher toggle" })
hl.bind(
	mod .. " + ALT + W",
	hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"),
	{ description = "Wallpaper selector" }
)
hl.bind(
	mod .. " + ALT + S",
	hl.dsp.exec_cmd("noctalia msg settings-toggle"),
	{ description = "Toggle noctalia system settings" }
)

hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-region"), { description = "Screenshot" })
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"), { description = "Screenshot" })

hl.bind(
	"ALT + TAB",
	hl.dsp.exec_cmd("noctalia msg window-switcher"),
	{ description = "Classic Alt Tab window switching behabior" }
)

hl.bind("ALT + Space", hl.dsp.exec_cmd("vicinae toggle"), { description = "Vicinae Launcher toggle" })

---------------------------
---- PYPR SCRATCHPADS -----
---------------------------

hl.bind(mod .. " + ALT + B", hl.dsp.exec_cmd("pypr toggle btop"), { description = "Toggle btop scratchpad" })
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
