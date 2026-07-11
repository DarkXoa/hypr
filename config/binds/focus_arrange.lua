-- Focus  windows
hl.bind("SUPER + W",                          hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + A",                          hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + S",                          hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + D",                          hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + mouse_up",                   hl.dsp.layout( "focus r" ))
hl.bind("SUPER + mouse_down",                 hl.dsp.layout( "focus l" ))
-- Move windows within a workspace
hl.bind("SUPER + ALT + W",                    hl.dsp.layout("consume_or_expel prev"))
hl.bind("SUPER + ALT + A",                    hl.dsp.layout("consume_or_expel prev"))
hl.bind("SUPER + ALT + mouse_up",             hl.dsp.layout("swapcol l"))
hl.bind("SUPER + ALT + S",                    hl.dsp.layout("consume_or_expel next"))
hl.bind("SUPER + ALT + D",                    hl.dsp.layout("consume_or_expel next"))
hl.bind("SUPER + ALT + mouse_down",           hl.dsp.layout("swapcol r"))
-- Move windows to another workspace
hl.bind("SUPER + ALT + SHIFT + W",            hl.dsp.window.move({ workspace = "r-1" }))
hl.bind("SUPER + ALT + SHIFT + S",            hl.dsp.window.move({ workspace = "r+1" }))
hl.bind("SUPER + ALT + SHIFT + mouse_up",     hl.dsp.window.move({ workspace = "r-1" }))
hl.bind("SUPER + ALT + SHIFT + mouse_down",   hl.dsp.window.move({ workspace = "r+1" }))
-- Resize windows
hl.bind("SUPER + mouse:272",                  hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273",                  hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + R",                          hl.dsp.layout("colresize +conf"))
hl.bind("SUPER + F",                          hl.dsp.layout("fit"))
hl.bind("SUPER + SHIFT + F",                  hl.dsp.layout("fit active"))
hl.bind("SUPER + ALT + F",                    hl.dsp.layout("fullscreen"))
hl.bind("ALT + RETURN",                       hl.dsp.layout("fullscreen"))


-- Focus workspaces
hl.bind("SUPER + SHIFT + W",                  hl.dsp.focus({ workspace = "r+1" }))
hl.bind("SUPER + SHIFT + mouse_up",           hl.dsp.focus({ workspace = "r+1" }))
hl.bind("SUPER + SHIFT + S",                  hl.dsp.focus({ workspace = "r-1" }))
hl.bind("SUPER + SHIFT + mouse_down",         hl.dsp.focus({ workspace = "r-1" }))
-- Focus monitors
hl.bind("SUPER + SHIFT + A",                  hl.dsp.focus({ monitor = "+1" }))
hl.bind("SUPER + SHIFT + D",                  hl.dsp.focus({ monitor = "-1" }))



-- Focus and arrange windows with mainmod + scroll


-- -- This function swaps keybinds based on the scrolling direction of the currently focused scrolling workspace.
-- -- On non scrolling workspaces, it does nothing
-- Store keybind IDs for later removal
-- local upBindId = nil
-- local downBindId = nil

-- -- Function to unbind current keybinds
-- local function unbindCurrentKeybinds()
--   if upBindId then
--     hl.unbind(upBindId)
--     upBindId = nil
--   end
--   if downBindId then
--     hl.unbind(downBindId)
--     downBindId = nil
--   end
-- end

-- -- Function to set keybinds based on workspace layout and options
-- local function setKeybindsForLayout()
--   local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()

--   if not workspace then
--     unbindCurrentKeybinds()
--     return
--   end

--   local layout = workspace.tiled_layout

--   -- Only handle scrolling layout
--   if layout ~= "scrolling" then
--     unbindCurrentKeybinds()
--     return
--   end

--   local layoutOpts = workspace.layout_opts or {}
--   local direction = layoutOpts.direction

--   unbindCurrentKeybinds()

--   if direction == "right" then
--     -- Scrolling with direction right: left/right navigation
--     upBindId = hl.bind("SUPER + mouse_up",          hl.dsp.focus({ direction = "left" }))
--     downBindId = hl.bind("SUPER + mouse_down",      hl.dsp.focus({ direction = "right" }))
--   elseif direction == "down" then
--     -- Scrolling with direction down: up/down navigation
--     upBindId = hl.bind("SUPER + mouse_up",          hl.dsp.focus({ direction = "up" }))
--     downBindId = hl.bind("SUPER + mouse_down",      hl.dsp.focus({ direction = "down" }))
--   end
-- end

-- -- Subscribe to workspace change event (when you switch to a workspace)
-- hl.on("workspace.active", function()
--   setKeybindsForLayout()
-- end)

-- -- Initialize keybinds for the currently active workspace
-- setKeybindsForLayout()
