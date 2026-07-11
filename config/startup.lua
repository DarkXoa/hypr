-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user start hyprland-session.target")

    hl.exec_cmd("mullvad-vpn")
    hl.exec_cmd("steam")
    hl.exec_cmd("opendeck")
    hl.exec_cmd("vesktop")
    hl.exec_cmd("altus")
    hl.exec_cmd("signal-desktop")
    hl.exec_cmd("protonmail-bridge")
    hl.exec_cmd("betterbird")
end)
