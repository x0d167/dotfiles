--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Define internal monitor
-- local internalMonitor = "eDP-1"

-- Function to disable the laptop screen
-- local function disableLaptopScreen()
-- 	hl.monitor({
-- 		output = internalMonitor,
-- 		disabled = true,
-- 	})
-- end

-- Function to enable the laptop screen
-- local function enableLaptopScreen()
-- 	hl.monitor({
-- 		output = internalMonitor,
-- 		disabled = false,
-- 	})
-- end

-- Bind lid close event (switch turns 'on' when closed on many systems)
-- hl.bind("switch:on:Lid Switch", disableLaptopScreen, { locked = true })

-- Bind lid close event (switch turns 'off' when opened)
-- hl.bind("switch:off:Lid Switch", enableLaptopScreen, { locked = true })

-- Suppress maximize events from all windows
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix XWayland dragging issues
hl.window_rule({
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

-- Fix XWayland visual artifacts
hl.window_rule({
	match = { xwayland = true, title = "win[0-9]+" },
	no_dim = true,
	no_shadow = true,
	rounding = 10,
})

-- Float Bitwarden extension popups in Zen / Firefox
hl.on("window.title", function(win)
	if not win or not win.title then
		return
	end

	-- Check if the title belongs to Bitwarden or any extension popup
	if win.title:find("Extension: %(Bitwarden") or win.title:find("Bitwarden Password Manager") then
		-- Only attempt if the window isn't floating already
		if not win.floating then
			-- 1. Enable floating explicitly
			hl.dispatch(hl.dsp.window.float({ action = "enable", window = win }))

			-- 2. Resize to popup dimensions (e.g., 500x600)
			hl.dispatch(hl.dsp.window.resize({ x = 500, y = 600, relative = false, window = win }))

			-- 3. Center the extension popup on your screen
			hl.dispatch(hl.dsp.window.center({ window = win }))
		end
	end
end)

-- Noctalia Panels
hl.window_rule({
	match = { class = "^dev\\.noctalia\\.Noctalia$" },
	float = true,
	fullscreen = false,
	size = { 750, 950 },
	max_size = { 1920, 1080 },
})

-- tensaku
hl.window_rule({
	match = { class = "^dev\\.tensaku\\.Tensaku$" },
	float = true,
	fullscreen = false,
})

-- Thunderbird
hl.window_rule({
	match = { class = "^org\\.mozilla\\.thunderbird_esr$", title = "^Write" },
	float = true,
	fullscreen = false,
})

-- 1Password
hl.window_rule({
	match = { class = "^1[pP]assword$" },
	no_screen_share = true,
	tag = "+floating-window",
})

-- Localsend
hl.window_rule({
	match = { class = "Share|localsend" },
	float = true,
	center = true,
})

-- Oryx Configurator (ZSA)
hl.window_rule({
	match = { class = "^chrome-configure\\.zsa\\.io__voyager_layouts_default_latest_0-Default$" },
	float = true,
	center = true,
	max_size = { 1920, 1080 },
})

-- Terminal touchpad scroll
hl.window_rule({
	match = { class = "^(foot|kitty|ghostty)$" },
	scroll_touchpad = 1.5,
})
hl.window_rule({
	match = { class = "com.mitchellh.ghostty" },
	scroll_touchpad = 0.2,
})

-- File picker dialogs
hl.window_rule({
	match = { title = "(?i)^(Open File|Save|Save As|Export|Import|Choose File|Rename)$" },
	float = true,
	center = true,
})
hl.window_rule({
	match = { class = "^(xdg-desktop-portal-gtk|xdg-desktop-portal-hyprland)$" },
	float = true,
	center = true,
})
hl.window_rule({
	match = { title = "(?i)^(save as)" },
	float = true,
})
hl.window_rule({
	match = { title = "^(.*Properties.*)$" },
	float = true,
})

-- Blueman
hl.window_rule({
	match = { class = "^blueman-manager$" },
	float = true,
	size = { 500, 400 },
})

-- Chrome PWAs (by hash)
hl.window_rule({
	match = { class = "^chrome-dnfpoenibinnbbckgbhendmlljoobcfg-Default$" },
	float = true,
	center = true,
	size = { 1412, 1067 },
})
hl.window_rule({
	match = { class = "^chrome-npohjiicjkdgpklifclfkafodaegmlnl-Default$" },
	float = true,
	center = true,
	size = { 1412, 1067 },
})

-- PulseAudio / pavucontrol
hl.window_rule({
	match = { class = "^org\\.pulseaudio\\.pavucontrol$" },
	float = true,
	size = { 500, 400 },
})

-- TLPUI
hl.window_rule({
	match = { class = "^tlpui" },
	float = true,
	size = { 1000, 700 },
})

-- Image viewers
hl.window_rule({
	match = { class = "^(imv|org\\.kde\\.gwenview)$" },
	float = true,
	center = true,
	size = { 1200, 800 },
})

-- Qalculate
hl.window_rule({
	match = { title = "^Qalculate!$" },
	float = true,
	center = true,
	size = { 600, 500 },
})

-- Signal
hl.window_rule({
	name = "Signal",
	match = { class = "signal" },
	float = true,
	center = true,
	size = { 1200, 800 },
})

-- Floating update popup
hl.window_rule({
	match = { class = "^floating-update$" },
	float = true,
	center = true,
	size = { 800, 800 },
})

-- GNOME Boxes → workspace 4
hl.window_rule({
	match = { class = "^org\\.gnome\\.Boxes$" },
	workspace = "4",
	float = true,
	center = true,
	size = { 1200, 800 },
})

-- Nautilus
hl.window_rule({
	match = { class = "^org\\.gnome\\.Nautilus$" },
	float = true,
	center = true,
	size = { 1200, 800 },
})

-- Dolphin
hl.window_rule({
	match = { class = "^org\\.kde\\.dolphin$" },
	float = true,
	center = true,
	size = { 1200, 800 },
})

-- Picture-in-Picture
hl.window_rule({
	match = { title = "Picture.?in.?[Pp]icture" },
	tag = "+pip",
	float = true,
	pin = true,
	size = { 600, 338 },
	keep_aspect_ratio = true,
	border_size = 0,
	opacity = "1 1",
	move = "100%-w-40 4%",
})

-- QEMU
hl.window_rule({
	match = { class = "qemu" },
	opacity = "1 1",
})

-- RetroArch
hl.window_rule({
	match = { class = "^com\\.libretro\\.RetroArch$" },
	fullscreen = true,
	opacity = "1 1",
	idle_inhibit = "fullscreen",
})

-- Steam
hl.window_rule({
	match = { class = "steam" },
	float = true,
	opacity = "1 1",
	idle_inhibit = "fullscreen",
})
hl.window_rule({
	match = { class = "steam", title = "Steam" },
	center = true,
	size = { 1100, 700 },
})
hl.window_rule({
	match = { class = "steam", title = "Friends List" },
	size = { 460, 800 },
})

-- Floating-window tag: float + center + size
hl.window_rule({
	match = { tag = "floating-window" },
	float = true,
	center = true,
	size = { 875, 600 },
})

-- Tag additional apps as floating-window
hl.window_rule({
	match = {
		class = "^(xdg-desktop-portal-gtk|xdg-desktop-portal-hyprland|sublime_text|DesktopEditors|org\\.gnome\\.Nautilus)$",
		title = "^(Open.*Files?|Open [Ff]older.*|Save.*Files?|Save.*As|Save|All Files|.*wants to (?:open|save).*|[Cc]hoose.*)$",
	},
	tag = "+floating-window",
})

-- Hyprshot: no animation on selection layer
hl.layer_rule({
	name = "no-anim-hyprshot-selection",
	match = { namespace = "selection" },
	no_anim = true,
})

-- Browser tags
hl.window_rule({
	match = { class = "^((google-)?[cC]hrom(e|ium)|[bB]rave-browser|[mM]icrosoft-edge|Vivaldi-stable|helium)$" },
	tag = "+chromium-based-browser",
})
hl.window_rule({
	match = { class = "^([fF]irefox|zen|librewolf)$" },
	tag = "+firefox-based-browser",
})

-- Force chromium into tiling (--app bug workaround)
hl.window_rule({
	match = { tag = "chromium-based-browser" },
	tile = true,
})

-- Browser opacity
hl.window_rule({
	match = { tag = "chromium-based-browser" },
	opacity = "1 0.97",
})
hl.window_rule({
	match = { tag = "firefox-based-browser" },
	opacity = "1 0.97",
})

-- Override opacity for video sites
hl.window_rule({
	match = { initial_title = "(?i)(?:[a-z0-9-]+\\.)*youtube\\.com_/|app\\.zoom\\.us_/wc/home" },
	opacity = "1.0 1.0",
})

-- Vicinae blur
hl.layer_rule({
	match = { namespace = "vicinae" },
	name = "vicinae-blur",
	blur = true,
	ignore_alpha = 0,
})

-- Virt-Manager -> workspace 3
hl.window_rule({
	match = { class = "^virt-manager$" },
	workspace = "3",
})

-- ZSA Keymapp
hl.window_rule({
	match = { class = "*keymapp*" },
	float = true,
})

-- Workspace 1 bind to Laptop Monitor
-- hl.workspace_rule({
-- 	workspace = "1",
-- 	monitor = "eDP-1",
-- 	default = true,
-- 	layout = "monocle",
-- })

-- Workspace 2 & 3 bind to scrolling layout
hl.workspace_rule({
	workspace = "r[1-3]",
	layout = "scrolling",
})
