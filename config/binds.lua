---------------------
---- KEYBINDINGS ----
---------------------

local closeWindowBind = hl.bind("SUPER + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind("SUPER + T", hl.dsp.window.float({ action = "toggle" }))


require("config/binds/launch")
require("config/binds/focus_arrange")
require("config/binds/special")
require("config/binds/multimedia")
