--
-- Bitwarden config
--
-- The Bitwarden popup is a second top-level window owned by the browser: same
-- pid, same app_id (`librewolf`), and the same initial title, because
-- LibreWolf creates it with the browser title and only sets
-- "Extension: (Bitwarden Password Manager) - ..." once the extension document
-- loads. A window_rule cannot see that title: readStaticRules() runs once,
-- inside mapWindow() (Window.cpp:2277), and reads the title as it was at map.
-- Floating, size and pin are static effects, so a rule would never match.
--
-- window.title is a config event that fires on every title change, and by then
-- the title is the only thing that distinguishes the popup. The handler gives
-- the window the same treatment the keychain popup gets from its rules: float,
-- pin, and stay_focused.

local BITWARDEN_SIZE = { x = 560, y = 700 }

-- The selector compares stable_id as hex (ViewQuery.cpp, MODE_STABLE_ID) while
-- the Lua field is the integer, hence the format call. stable_id is the one
-- handle that survives the title changing again.
local selector_of = function(window)
    return string.format("stableid:%x", window.stable_id)
end

hl.on("window.title", function(window)
    if not window or window.class ~= "librewolf" then
        return
    end

    if not window.title:match("^Extension: %(Bitwarden") then
        return
    end

    if window.floating then
        return
    end

    local selector = selector_of(window)

    -- Order matters: center() refuses a tiled window and positions the window
    -- using its goal size, so float and resize have to land first, and pin()
    -- refuses anything that is not floating yet.
    hl.dispatch(hl.dsp.window.float({ window = selector, action = "on" }))
    hl.dispatch(hl.dsp.window.resize({ window = selector, x = BITWARDEN_SIZE.x, y = BITWARDEN_SIZE.y }))
    hl.dispatch(hl.dsp.window.center({ window = selector }))
    hl.dispatch(hl.dsp.window.pin({ window = selector, action = "on" }))

    -- dim_around draws a black rect over the whole monitor before the window is
    -- rendered (Renderer.cpp:621), so everything else on that monitor is
    -- darkened while the popup is open. The alpha is decoration:dim_around,
    -- which this tree leaves at its 0.4 default.
    hl.dispatch(hl.dsp.window.set_prop({ window = selector, prop = "dim_around", value = "1" }))

    -- stay_focused is what the keychain rules set, and it is applied here the
    -- same way, with one difference worth knowing: in 0.56 and 0.57 nothing in
    -- the focus path reads it. The only consumers are the selector engine
    -- (ViewQuery.cpp:250) and hyprctl setprop, so on its own it does not hold
    -- the focus. It is set for parity, not for effect.
    hl.dispatch(hl.dsp.window.set_prop({ window = selector, prop = "stay_focused", value = "1" }))
end)
