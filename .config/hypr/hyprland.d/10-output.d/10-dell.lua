--
-- DELL config
--

hl.monitor({
    output = "desc:Sharp Corporation 0x14F9",
    mode = "1920x1200@59.95Hz",
    position = "0x0",
    scale = 1.333333,
})

hl.workspace_rule({
    workspace = "1",
    monitor = "desc:Sharp Corporation 0x14F9",
    default = true,
})
