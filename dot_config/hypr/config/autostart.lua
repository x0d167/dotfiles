-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)

hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	-- hl.exec_cmd("kwepaperpicker")
	hl.exec_cmd(
		"dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE"
	)
	hl.exec_cmd("export GPG_TTY=$(tty)")
	hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 20")
	hl.exec_cmd("wl-paste --watch cliphist store")
	hl.exec_cmd("vicinae server")
	hl.exec_cmd("/usr/sbin/pypr")
	hl.exec_cmd("XDG_MENU_PREFIX=arch- kbuildsycoca6")
	-- hl.exec_cmd("set -gx GPG_TTY (tty)")
	-- hl.exec_cmd("/usr/bin/voxtype -q daemon")
end)
