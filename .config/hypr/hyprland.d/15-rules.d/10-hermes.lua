--
-- Hermes config
--
-- The Chromium app window gets its app_id from the app URL, not from --class:
-- `chrome-hermes.caretakr.dev__-Default` (the profile is the dedicated
-- user-data-dir). Match the host prefix so a profile suffix change does not
-- orphan the rule.

hl.window_rule({
    match = { class = "^(chrome-hermes\\.caretakr\\.dev)" },
    workspace = "special:hermes silent",
})

hl.window_rule({
    match = { class = "^(chrome-hermes\\.caretakr\\.dev)" },
    no_anim = true,
})

-- A window parked in the special workspace by the rule above is invisible until
-- that workspace is shown, and $HOME/.scripts/hypr/hermesrc only toggles it
-- before starting the client -- so a launch from the launcher would stay hidden.
-- Showing it here is what makes every launch behave like the keybind. The move
-- is not needed: the rule already put it there.

local HERMES_CLASS_PREFIX = "chrome-hermes.caretakr.dev"

local function is_hermes(class)
    return class ~= nil and class:sub(1, #HERMES_CLASS_PREFIX) == HERMES_CLASS_PREFIX
end

hl.on("window.open", function(window)
    if not window or not is_hermes(window.class) then
        return
    end

    local workspace = window.workspace

    if workspace and workspace.name == "special:hermes" then
        if not workspace.visible then
            hl.dispatch(hl.dsp.workspace.toggle_special("hermes"))
        end

        return
    end

    -- Not reached while the rule above applies; kept so a window that slipped
    -- past it is still shown instead of parking somewhere invisible. The move
    -- shows the special workspace on its own (Actions::moveToWorkspace calls
    -- setSpecialWorkspace for a special target when it is not silent).
    hl.dispatch(hl.dsp.window.move({ window = string.format("stableid:%x", window.stable_id), workspace = "special:hermes" }))
end)
