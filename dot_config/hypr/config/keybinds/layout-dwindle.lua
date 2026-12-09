local mod = "SUPER"

hl.bind(
	mod .. " + F",
	hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),
	{ description = "Maximize window" }
)
hl.bind(
	mod .. " + SHIFT + F",
	hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),
	{ description = "Fullscreen window" }
)
