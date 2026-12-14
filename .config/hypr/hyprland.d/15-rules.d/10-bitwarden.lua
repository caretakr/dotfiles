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
--
-- The popup is then held modal for as long as it exists: every attempt to give
-- focus to another window is reverted. Hyprland has no per-window input grab in
-- the config surface -- general:modal_parent_blocking only blocks the parent of
-- an xdg_dialog_v1 child (FocusState.cpp:88, ViewHitTester.cpp:48), which this
-- window is not -- so focus is what can be taken away from everything else.

local BITWARDEN_SIZE = { x = 560, y = 700 }

-- The selector compares stable_id as hex (ViewQuery.cpp, MODE_STABLE_ID) while
-- the Lua field is the integer, hence the format call. stable_id is the one
-- handle that survives the title changing again.
local function selector_of(window)
    return string.format("stableid:%x", window.stable_id)
end

-- Selector of the popup while it is open, nil otherwise.
local popup = nil

hl.on("window.title", function(window)
    if not window or window.class ~= "librewolf" then
        return
    end

    if not window.title:match("^Extension: %(Bitwarden") then
        return
    end

    local selector = selector_of(window)
    popup = selector

    if window.floating then
        return
    end

    -- Order matters: center() refuses a tiled window and positions the window
    -- using its goal size, so float and resize have to land first.
    hl.dispatch(hl.dsp.window.float({ window = selector, action = "on" }))
    hl.dispatch(hl.dsp.window.resize({ window = selector, x = BITWARDEN_SIZE.x, y = BITWARDEN_SIZE.y }))
    hl.dispatch(hl.dsp.window.center({ window = selector }))
    hl.dispatch(hl.dsp.focus({ window = selector }))
end)

-- Keep the focus on the popup. Anything that becomes active while it is open --
-- another window, a launcher, a click on the browser -- is pushed back to it.
-- The guard makes this settle in one hop: the focus dispatch makes the popup
-- active, its own event returns here and matches.
hl.on("window.active", function(window)
    if not popup or not window then
        return
    end

    if selector_of(window) == popup then
        return
    end

    hl.dispatch(hl.dsp.focus({ window = popup }))
end)

local function forget(window)
    if not popup or not window then
        return
    end

    if selector_of(window) == popup then
        popup = nil
    end
end

hl.on("window.close", forget)
hl.on("window.destroy", forget)
