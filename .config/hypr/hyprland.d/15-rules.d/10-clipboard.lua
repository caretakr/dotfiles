--
-- Clipboard config
--

hl.window_rule({
    match = { class = "(foot.clipboard)" },
    workspace = "special:clipboard silent",
})

hl.window_rule({
    match = { class = "(foot.clipboard)" },
    no_anim = true,
})
