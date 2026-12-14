--
-- Blueman config
--

hl.window_rule({
    match = { class = "(blueman-manager)" },
    pin = true,
})

hl.window_rule({
    match = { class = "(blueman-manager)" },
    float = true,
})
