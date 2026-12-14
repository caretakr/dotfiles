--
-- Hyprland config, Lua format (Hyprland 0.57+)
--
-- This is the file Hyprland reads: $XDG_CONFIG_HOME/hypr/hyprland.lua.
-- require() paths resolve against the directory holding this file, in every
-- module, no matter where the require() call is written. A module inside
-- hyprland.d/ therefore still says "./hyprland.d/...".
--

-- Execute post script after init
hl.exec_cmd("$HOME/.scripts/hypr/postrc")

-- Load hyprland.d/*.lua in filename order (10-*, 15-*, 20-*, 99-*)
require("./hyprland.d/*.lua")
