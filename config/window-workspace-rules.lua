--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name  = "modal-windows-float",
    match = { modal = true },

    float = true,
})

hl.window_rule({
    name  = "open_on_DP-2",
    match = { initial_class =
        "Altus" or
        "eu.betterbird.Betterbird" or
        "vesktop" or
        "signal" or
        "Spotify"
    },

    monitor  = "DP-2",
})

hl.window_rule({
    name    = "steam_games_on_DP-3",
    match   = { initial_class = "steam_app_" },

    monitor = "DP-3",
})

hl.window_rule({
    name    = "steam_notifications",
    match   = {
        initial_class = "steam",
        title         = "^notificationtoasts",
    },

    move                = { "monitor_w-(window_w-8)", "8" },
    no_initial_focus    = true,
})

hl.window_rule({
    name    = "disable-decorations",
    match   = {
        initial_class   = "librewolf",
        title           = "Picture-in-Picture"
    },

    opacity = 1.0,
    no_blur = true,
})

hl.window_rule({
    name    = "disable-decorations",
    match   = { initial_title =
        "BizHawk"       or
        "TAStudio"      or
        "RAM Watch"     or
        "Snes9x"    or
        "RetroSpy Viewer"      or
        "Annelid"       or
        "Annelid Control Panel",
    },

    decorate = false,
})



-- Resize windows

hl.window_rule({
    name    = "bizhawk_size",
    match   = { initial_title = "BizHawk" },

    scrolling_width = 1742,
})

hl.window_rule({
    name    = "bizhawk_tas_studio_size",
    match   = { initial_title = "TAStudio" },

    scrolling_width = 648,
})

hl.window_rule({
    name    = "bizhawk_ram_watch_size",
    match   = { initial_title = "RAM Watch" },

    scrolling_width = 394,
})

hl.window_rule({
    name    = "snes9x_size",
    match   = { initial_title = "Snes9x" },

    -- scrolling_width = 1910, -- 1440p
    scrolling_width = 1600, -- 1280p
})

hl.window_rule({
    name    = "retrospy_size",
    match   = { initial_title = "RetroSpy Viewer" },

    float = false,
})

hl.window_rule({
    name    = "annelid_size",
    match   = { initial_title = "Annelid" },

    float   = true,
    size    = { 2219, 72 },
    move    = { "monitor_w-(window_w-8)", "monitor_h-(window_h-8)" },
})

hl.window_rule({
    name    = "annelid_control_panel_size",
    match   = { initial_title = "Annelid Control Panel" },

    scrolling_width = 540,
})
