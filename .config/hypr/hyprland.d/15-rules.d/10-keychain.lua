--
-- Keychain config
--

-- class and initial_title were each given twice in the hyprlang file; the
-- duplicate matcher was the same regex, so it is one condition here.

-- hl.window_rule({
--     match = { class = "(org.keepassxc.KeePassXC)", initial_title = "^(?!(Unlock Database - KeePassXC$|KeePassXC - Access Request$)).*KeePassXC$" },
--     workspace = "special:keychain silent",
-- })

hl.window_rule({
    match = {
        class = "(org.keepassxc.KeePassXC)",
        initial_title = "^(Unlock Database - KeePassXC|KeePassXC -  Access Request)$",
    },
    workspace = "special:keychain silent",
})

-- hl.window_rule({
--     match = { class = "(org.keepassxc.KeePassXC)", initial_title = "^(?!(Unlock Database - KeePassXC$|KeePassXC - Access Request$)).*KeePassXC$" },
--     no_anim = true,
-- })

hl.window_rule({
    match = {
        class = "(org.keepassxc.KeePassXC)",
        initial_title = "^(Unlock Database - KeePassXC|KeePassXC -  Access Request)$",
    },
    no_anim = true,
})

hl.window_rule({
    match = {
        class = "(org.keepassxc.KeePassXC)",
        initial_title = "^(Unlock Database - KeePassXC|KeePassXC -  Access Request)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "(org.keepassxc.KeePassXC)",
        initial_title = "^(Unlock Database - KeePassXC|KeePassXC -  Access Request)$",
    },
    pin = true,
})

hl.window_rule({
    match = {
        class = "(org.keepassxc.KeePassXC)",
        initial_title = "^(Unlock Database - KeePassXC|KeePassXC -  Access Request)$",
    },
    stay_focused = true,
})
