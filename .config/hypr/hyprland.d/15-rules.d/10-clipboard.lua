--
-- Clipboard config
--

hl.window_rule({
    match = { class = "(alacritty.clipboard)" },
    workspace = "special:clipboard silent",
})

hl.window_rule({
    match = { class = "(alacritty.clipboard)" },
    no_anim = true,
})
