--
-- Scratchpad config
--

hl.window_rule({
    match = { class = "(foot.scratchpad)" },
    workspace = "special:scratchpad silent",
})

hl.window_rule({
    match = { class = "(foot.scratchpad)" },
    no_anim = true,
})

hl.window_rule({
    match = { class = "(foot.scratchpad)" },
    no_blur = false,
})

hl.window_rule({
    match = { class = "(foot.scratchpad)" },
    border_size = 2,
})
