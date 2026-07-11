------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
    output   = "DP-3",
    mode     = "3440x1440@240.09",
    position = "1081x268",
    scale    = "1",
})

hl.monitor({
    output   = "DP-2",
    mode     = "2560x1440@74.92",
    position = "0x0",
    scale    = "1.33",
    transform = 3,
})

hl.monitor({
    output   = "DP-1",
    mode     = "1920x1280@60.00",
    position = "4521x1068",
    scale    = "2",
    transform = 4,
})
