--
-- Resize config
--

hl.bind("SUPER + R", hl.dsp.submap("resize"))

hl.define_submap("resize", function()
    -- Resize active window
    hl.bind("K", hl.dsp.window.resize({ x = 0, y = -8, relative = true }), { repeating = true })
    hl.bind("L", hl.dsp.window.resize({ x = 8, y = 0, relative = true }), { repeating = true })
    hl.bind("J", hl.dsp.window.resize({ x = 0, y = 8, relative = true }), { repeating = true })
    hl.bind("H", hl.dsp.window.resize({ x = -8, y = 0, relative = true }), { repeating = true })
    hl.bind("up", hl.dsp.window.resize({ x = 0, y = -8, relative = true }), { repeating = true })
    hl.bind("right", hl.dsp.window.resize({ x = 8, y = 0, relative = true }), { repeating = true })
    hl.bind("down", hl.dsp.window.resize({ x = 0, y = 8, relative = true }), { repeating = true })
    hl.bind("left", hl.dsp.window.resize({ x = -8, y = 0, relative = true }), { repeating = true })

    -- Reset resize submap
    hl.bind("RETURN", hl.dsp.submap("reset"))
end)
