--
-- Bitwarden config
--
-- The Bitwarden popup is a second top-level window owned by the browser: same
-- pid, same app_id (`librewolf`), and the same initial title, because
-- LibreWolf creates it with the browser title and only sets
-- "Extension: (Bitwarden Password Manager) - ..." once the extension document
-- loads. A window_rule cannot see that title: readStaticRules() runs once,
-- inside mapWindow() (Window.cpp:2277), and reads the title as it was at map.
-- Floating and size are static effects, so the rule would never match.
--
-- What is left is the title-change event, which the Lua config can subscribe
-- to. By the time it fires, the title is the only thing that distinguishes the
-- popup from the browser window it came from.

local BITWARDEN_SIZE = { x = 560, y = 700 }

hl.on("window.title", function(window)
    if window.class ~= "librewolf" then
        return
    end

    if not window.title:match("^Extension: %(Bitwarden") then
        return
    end

    if window.floating then
        return
    end

    -- stable_id is the one handle that survives the title changing again.
    -- The selector compares it as hex (ViewQuery.cpp, MODE_STABLE_ID), while
    -- the Lua field is the integer, hence the format call.
    local selector = string.format("stableid:%x", window.stable_id)

    -- Order matters: center() refuses a tiled window and positions the window
    -- using its goal size, so float and resize have to land first.
    hl.dispatch(hl.dsp.window.float({ window = selector, action = "on" }))
    hl.dispatch(hl.dsp.window.resize({ window = selector, x = BITWARDEN_SIZE.x, y = BITWARDEN_SIZE.y }))
    hl.dispatch(hl.dsp.window.center({ window = selector }))
end)
