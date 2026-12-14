--
-- Blueman config
--
-- Blueman has a class of its own, so the popup is placed by a rule the way the
-- clipboard and keychain popups are: the workspace rule below holds the
-- geometry (the same gaps as the clipboard), and the window rule parks the
-- window in the special workspace before it is shown.

hl.window_rule({
    match = { class = "(blueman-manager)" },
    workspace = "special:blueman silent",
})

hl.window_rule({
    match = { class = "(blueman-manager)" },
    no_anim = true,
})

-- A window parked in the special workspace by the rule above is invisible until
-- that workspace is shown, and $HOME/.scripts/hypr/bluemanrc only toggles it
-- before starting the client -- so a launch from the launcher would stay hidden.
-- Showing it here is what makes every launch behave like the keybind. The move
-- is not needed: the rule already put it there.

hl.on("window.open", function(window)
    if not window or window.class ~= "blueman-manager" then
        return
    end

    local workspace = window.workspace

    if workspace and workspace.name == "special:blueman" then
        if not workspace.visible then
            hl.dispatch(hl.dsp.workspace.toggle_special("blueman"))
        end

        return
    end

    -- Not reached while the rule above applies; kept so a window that slipped
    -- past it is still shown instead of parking somewhere invisible. The move
    -- shows the special workspace on its own (Actions::moveToWorkspace calls
    -- setSpecialWorkspace for a special target when it is not silent).
    hl.dispatch(hl.dsp.window.move({ window = string.format("stableid:%x", window.stable_id), workspace = "special:blueman" }))
end)
