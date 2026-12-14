--
-- Udiskie config
--

hl.window_rule({
    match = { class = "(udiskie)" },
    pin = true,
})

hl.window_rule({
    match = { class = "(udiskie)" },
    float = true,
})

hl.window_rule({
    match = { class = "(udiskie)" },
    stay_focused = true,
})
