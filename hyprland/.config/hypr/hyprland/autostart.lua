-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")

	-- Core components (authentication, lock screen, notification daemon)
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
	hl.exec_cmd('test -f "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/hypridle.conf" && hypridle')
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP HYPRLAND_INSTANCE_SIGNATURE QT_QPA_PLATFORMTHEME XCURSOR_SIZE")

	-- Audio
	hl.exec_cmd("playerctld daemon")

	-- Clipboard: history
	-- NOTE: only started when cliphist is installed (otherwise every copy would spawn a failing
	-- shell), and without the old `qs ... $qsConfig` call: `qs` is not used with noctalia and
	-- `$qsConfig` was never defined.
	hl.exec_cmd("command -v cliphist >/dev/null 2>&1 && wl-paste --type text --watch cliphist store")
	hl.exec_cmd("command -v cliphist >/dev/null 2>&1 && wl-paste --type image --watch cliphist store")

	-- Cursor
	hl.exec_cmd("hyprctl setcursor Bibata-Modern-Ice 16")
end)
