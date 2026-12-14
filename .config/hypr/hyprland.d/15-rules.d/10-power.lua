--
-- Power config
--

hl.window_rule({
    match = { class = "(foot.power)" },
    workspace = "special:power silent",
})

hl.window_rule({
    match = { class = "(foot.power)" },
    no_anim = true,
})
