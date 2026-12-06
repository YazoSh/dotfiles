hl.on("hyprland.start", function()
    hl.exec_cmd("sleep 5 && nvibrant 0 0 0 313")
end)

hl.monitor({
	output = "DP-1",
	mode = "2560x1440@359.98Hz",
	position = "auto-left",
	scale = 1.25
})

hl.monitor({
	output = "DP-2",
	mode = "2560x1440@144.01Hz",
	position = "auto-right",
	scale = 1.25
})

-- unscale Xwayland
hl.config({
  xwayland = {
    force_zero_scaling = true
  }
})

-- Set Xorg scale factor for apps like steam
-- 120 / 96 = 1.25 scale
hl.on("hyprland.start", function()
    hl.exec_cmd("echo 'Xft.dpi: 120' | xrdb -merge -")
end)
