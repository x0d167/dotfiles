------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
	output = "desc:LG Electronics LG ULTRAGEAR+ 312NTDVCQ138",
	mode = "highrr",
	position = "0x0",
	scale = 1,
})

hl.monitor({
	output = "desc:BOE 0x0A3B",
	mode = "preferred",
	position = "0x1440",
	scale = 1,
})

-- Define internal monitor
local internalMonitor = "eDP-1"

-- Function to disable the laptop screen
local function disableLaptopScreen()
	hl.monitor({
		output = internalMonitor,
		disabled = true,
	})
end

-- Function to enable the laptop screen
local function enableLaptopScreen()
	hl.monitor({
		output = internalMonitor,
		disabled = false,
	})
end

-- Bind lid close event (switch turns 'on' when closed on many systems)
hl.bind("switch:on:Lid Switch", disableLaptopScreen, { locked = true })

-- Bind lid close event (switch turns 'off' when opened)
hl.bind("switch:off:Lid Switch", enableLaptopScreen, { locked = true })
