--
-- Cherry Studio config
--

hl.window_rule({
    match = { class = "(CherryStudio)" },
    workspace = "special:cherry-studio silent",
})

hl.window_rule({
    match = { class = "(CherryStudio)" },
    no_anim = true,
})
