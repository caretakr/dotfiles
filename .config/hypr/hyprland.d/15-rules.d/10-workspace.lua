--
-- Workspace config
--

hl.window_rule({
    match = { class = "(foot.workspace-1)" },
    no_anim = true,
})

hl.window_rule({
    match = { class = "(foot.workspace-1)" },
    no_blur = false,
})

hl.window_rule({
    match = { class = "(alacritty.workspace*)" },
    no_anim = true,
})
