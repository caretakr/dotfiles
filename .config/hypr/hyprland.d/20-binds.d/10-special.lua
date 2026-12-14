--
-- Special config
--

-- Volume control

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t volume -a raise"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t volume -a lower"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t volume -a toggle"), { locked = true })

-- Mic control

hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t mic -a toggle"))
hl.bind("SUPER + SHIFT + RETURN", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t mic -a open"))
hl.bind("SUPER + SHIFT + RETURN", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t mic -a close"), { release = true })

-- Brightness control

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t brightness -a raise"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t brightness -a lower"), { locked = true, repeating = true })

-- Media control

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t media -a play"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t media -a next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("$HOME/.scripts/hypr/specialrc -t media -a previous"), { locked = true })
