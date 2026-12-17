--
-- Binds
--

hl.bind("SUPER + T", hl.dsp.group.toggle())

-- Close and kill
hl.bind("SUPER + SHIFT + Q", hl.dsp.window.close())

-- Toggle floating
hl.bind("SUPER + ALT + F", hl.dsp.window.float({ action = "toggle" }))

-- Quit Hyprland
hl.bind("SUPER + SHIFT + E", hl.dsp.exit())

-- Start launcher
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("vicinae toggle"))

-- Start terminal
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("$HOME/.scripts/hypr/terminalrc"))

-- Start terminal on scratchpad
hl.bind("SUPER + ALT + RETURN", hl.dsp.exec_cmd("$HOME/.scripts/hypr/scratchpadrc"))

-- Clipboards
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"))

-- Start keychain
hl.bind("SUPER + ALT + K", hl.dsp.exec_cmd("$HOME/.scripts/hypr/keychainrc"))

-- Start Hermes
hl.bind("SUPER + ALT + H", hl.dsp.exec_cmd("$HOME/.scripts/hypr/hermesrc"))

-- Start bluetooth manager
hl.bind("SUPER + ALT + B", hl.dsp.exec_cmd("$HOME/.scripts/hypr/bluemanrc"))

-- require() paths resolve against the directory of the main config
-- (~/.config/hypr), not against this file.
require("./hyprland.d/20-binds.d/*.lua")
