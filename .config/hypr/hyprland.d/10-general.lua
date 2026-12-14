--
-- General config
--

hl.config({
    general = {
        gaps_in = 8,
        gaps_out = { top = 0, right = 24, bottom = 24, left = 24 },

        border_size = 0,

        col = {
            active_border = {
                colors = { "rgba(8839efff)", "rgba(40a02bff)" },
                angle = 45,
            },
            inactive_border = {
                colors = { "rgba(8839ef66)", "rgba(40a02b66)" },
                angle = 45,
            },
        },
    },
})

-- animation = <leaf>, <enabled>, <speed>, <curve>, <style>
hl.animation({ leaf = "windows", enabled = true, speed = 2, bezier = "default", style = "popin" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2, bezier = "default", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 2, bezier = "default", style = "slidevert" })

-- require() paths resolve against the directory of the main config
-- (~/.config/hypr), not against this file.
require("./hyprland.d/10-general.d/*.lua")
