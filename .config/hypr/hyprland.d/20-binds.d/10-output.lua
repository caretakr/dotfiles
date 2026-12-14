--
-- Output config
--

-- Focus next monitor
hl.bind("SUPER + Tab", hl.dsp.focus({ monitor = "+1" }))

-- Focus previous monitor
hl.bind("SUPER + SHIFT + Tab", hl.dsp.focus({ monitor = "-1" }))

-- Handle lid when closing
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("$HOME/.scripts/hypr/lidrc --switch on"), { locked = true })

-- Handle lid when opening
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("$HOME/.scripts/hypr/lidrc --switch off"), { locked = true })
