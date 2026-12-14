--
-- Rules config
--

hl.window_rule({
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    match = { class = ".*" },
    no_blur = true,
})

hl.window_rule({
    match = { tag = "float" },
    float = true,
})

hl.window_rule({
    match = { tag = "tile" },
    tile = true,
})

-- require() paths resolve against the directory of the main config
-- (~/.config/hypr), not against this file.
require("./hyprland.d/15-rules.d/*.lua")
