--
-- Print config
--

-- Print to clipboard

hl.bind("Print", hl.dsp.exec_cmd("$HOME/.scripts/hypr/printrc -i screen -o clipboard"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("$HOME/.scripts/hypr/printrc -i window -o clipboard"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("$HOME/.scripts/hypr/printrc -i area -o clipboard"))

-- Print to file

hl.bind("ALT + Print", hl.dsp.exec_cmd("$HOME/.scripts/hypr/printrc -i screen -o file"))
hl.bind("ALT + SHIFT + Print", hl.dsp.exec_cmd("$HOME/.scripts/hypr/printrc -i window -o file"))
hl.bind("ALT + CTRL + Print", hl.dsp.exec_cmd("$HOME/.scripts/hypr/printrc -i area -o file"))
