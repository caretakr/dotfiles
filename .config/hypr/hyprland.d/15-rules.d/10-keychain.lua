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

-- Anything that starts KeePassXC outside the keychain workspace is adopted into
-- it, so a launch from the launcher matches $HOME/.scripts/hypr/keychainrc.
-- That script only looks right because it toggles the special workspace *before*
-- starting the client: the window then lands on whatever is active, and when the
-- special is shown that is the special itself. Started from anywhere else the
-- window lands on the normal workspace and stays there.

local KEYCHAIN_CLASS     = "org.keepassxc.KeePassXC"
local KEYCHAIN_WORKSPACE = "special:keychain"

hl.on("window.open", function(window)
    if not window or window.class ~= KEYCHAIN_CLASS then
        return
    end

    local workspace = window.workspace

    -- A rule may have placed the window in a hidden special workspace already;
    -- moving it there again is a no-op (Actions::moveToWorkspace returns early
    -- on the same id), so showing it is the only thing left to do.
    if workspace and workspace.name == KEYCHAIN_WORKSPACE then
        if not workspace.visible then
            hl.dispatch(hl.dsp.workspace.toggle_special("keychain"))
        end

        return
    end

    -- Without `follow = false` the move also shows the special workspace
    -- (Actions::moveToWorkspace calls setSpecialWorkspace for special targets).
    hl.dispatch(hl.dsp.window.move({ window = string.format("stableid:%x", window.stable_id), workspace = KEYCHAIN_WORKSPACE }))
end)

