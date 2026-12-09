local mod = "SUPER"

hl.bind(mod .. " + SHIFT + F", hl.dsp.layout("fit visible"), { description = "Fit visible" })
hl.bind(mod .. " + ALT + F", hl.dsp.layout("fit all"), { description = "Fit all" })

hl.bind(mod .. " + F", hl.dsp.submap("colresize"), { description = "Enter scrolling layout mode" })

hl.define_submap("colresize", function()
	hl.bind("L", hl.dsp.layout("colresize +conf"), { description = "Next explicit column width" })
	hl.bind("right", hl.dsp.layout("colresize +conf"))
	hl.bind("H", hl.dsp.layout("colresize -conf"), { description = "Prev explicit column width" })
	hl.bind("left", hl.dsp.layout("colresize -conf"))
	hl.bind("Escape", hl.dsp.submap("reset"), { description = "Exit colresize mode" })
end)
