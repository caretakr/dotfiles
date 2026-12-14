--
-- Pinentry config
--
-- The prompt is a `gcr-prompter` window (pinentry-gnome3 and gnome-keyring go
-- through gcr), and unlike the Bitwarden popup its class is known at map, so
-- everything here can be a plain rule -- no event handler needed.
--
-- Same treatment the Bitwarden popup gets: float, pin and dim_around. The size
-- is the dialog's own; nothing here overrides it.
--
-- Two properties carry caveats worth keeping in view:
--   * dim_around draws a black rect at decoration:dim_around alpha over the
--     monitor before the window is rendered (Renderer.cpp:621). The tree does
--     not set that value, so the 0.4 default applies.
--   * stay_focused is read nowhere in the focus path in 0.56 or 0.57 -- only
--     the selector engine (ViewQuery.cpp:250) and hyprctl setprop consume it.
--     It is kept for parity with the keychain rules, not for effect.

hl.window_rule({
    match = { class = "(gcr-prompter)" },
    float = true,
    pin = true,
    dim_around = true,
    stay_focused = true,
})
