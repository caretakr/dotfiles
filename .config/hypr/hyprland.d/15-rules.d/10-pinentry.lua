--
-- Pinentry config
--

hl.window_rule({
    match = { class = "(gcr-prompter)" },
    pin = true,
})

hl.window_rule({
    match = { class = "(gcr-prompter)" },
    stay_focused = true,
})
