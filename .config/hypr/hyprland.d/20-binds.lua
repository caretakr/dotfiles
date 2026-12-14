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
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("$HOME/.scripts/hypr/launcherrc --popup"))

-- Start terminal
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("$HOME/.scripts/hypr/terminalrc"))

-- Start terminal on scratchpad
hl.bind("SUPER + ALT + RETURN", hl.dsp.exec_cmd("$HOME/.scripts/hypr/scratchpadrc"))

-- Start power menu
hl.bind("SUPER + ALT + P", hl.dsp.exec_cmd("$HOME/.scripts/hypr/powerrc --popup"))

-- Start clipboard menu
hl.bind("SUPER + ALT + L", hl.dsp.exec_cmd("$HOME/.scripts/hypr/clipboardrc --popup"))

-- Start Discord
hl.bind("SUPER + ALT + D", hl.dsp.exec_cmd("$HOME/.scripts/hypr/discordrc"))

-- Start keychain
hl.bind("SUPER + ALT + K", hl.dsp.exec_cmd("$HOME/.scripts/hypr/keychainrc"))

-- Start Cherry Studio
hl.bind("SUPER + ALT + C", hl.dsp.exec_cmd("$HOME/.scripts/hypr/cherrystudiorc"))

-- Start Telegram
hl.bind("SUPER + ALT + T", hl.dsp.exec_cmd("$HOME/.scripts/hypr/telegramrc"))

-- require() paths resolve against the directory of the main config
-- (~/.config/hypr), not against this file.
require("./hyprland.d/20-binds.d/*.lua")
