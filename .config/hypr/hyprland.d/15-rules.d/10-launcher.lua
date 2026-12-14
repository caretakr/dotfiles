--
-- Launcher config
--

hl.window_rule({
    match = { class = "(foot.launcher)" },
    workspace = "special:launcher silent",
})

hl.window_rule({
    match = { class = "(foot.launcher)" },
    no_anim = true,
})
