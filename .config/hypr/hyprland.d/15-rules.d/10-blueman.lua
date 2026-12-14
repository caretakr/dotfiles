--
-- Blueman config
--
-- Blueman has a class of its own, so unlike the Bitwarden popup a static rule
-- is enough: float it at the size of the clipboard and power popups.
--
-- Those two are 800x440 and 440x440 on the internal panel (1440x900 minus the
-- gaps_out of their special workspaces). 440 is the height both share; the
-- width comes from the clipboard, since the power popup is narrow on purpose
-- (three short options).
--
-- size is a CLuaConfigExpressionVec2: it takes a string ("800 440") or an
-- array of exactly two elements, never a table with x/y fields.

hl.window_rule({
    match = { class = "(blueman-manager)" },
    float = true,
    size = { 800, 440 },
    pin = true,
})
