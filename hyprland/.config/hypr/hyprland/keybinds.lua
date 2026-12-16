local terminal = "alacritty"

local function terminalCommand(command)
	return terminal .. " msg create-window -e " .. command .. " 2>/dev/null || " .. terminal .. " -e " .. command
end

local browser = "floorp"
local vpn = "throne"
local telegram = "telegram-desktop"
local fileManager = terminalCommand("env -u HYPRLAND_INSTANCE_SIGNATURE yazi")
local fileManagerUI = "nautilus"
local monitor = terminalCommand("btop")

local baseNoctaliaBase = "noctalia msg panel-toggle"
local note = baseNoctaliaBase .. " davemhammer/obsidian:manager"
local controlCenter = baseNoctaliaBase .. " control-center"
local clipboardHistory = baseNoctaliaBase .. " clipboard"

local launcher = baseNoctaliaBase .. " launcher"
local calculator = launcher .. " /calc"
local emojiToggle = launcher .. " /emo"
local windows = launcher .. " /win"
local session = launcher .. " /session"
local passwordManager = launcher .. " /bw"
local dictionaryTranslator = launcher .. " /tr"

local settings = "noctalia msg settings-toggle"
local lock = "noctalia msg session lock"
local windowSwitcher = "noctalia msg window-switcher"
local volumeUp = "noctalia msg volume-up 10"
local volumeDown = "noctalia msg volume-down 10"
local brightnessUp = "noctalia msg brightness-up 1"
local brightnessDown = "noctalia msg brightness-down 1"

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local secondMod = "SUPER + SHIFT" -- Sets "Windows" + "SHIFT" key as second modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(launcher))
hl.bind(secondMod .. " + Space", hl.dsp.exec_cmd(controlCenter))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(vpn))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(clipboardHistory))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(passwordManager))
hl.bind(secondMod .. " + C", hl.dsp.exec_cmd(calculator))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(session))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(dictionaryTranslator))
hl.bind(mainMod .. " + Comma", hl.dsp.exec_cmd(monitor))
hl.bind(mainMod .. " + Period", hl.dsp.exec_cmd(emojiToggle))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(settings))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(windows))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(lock))

hl.bind(mainMod .. " + KP_Add", hl.dsp.exec_cmd(volumeUp))
hl.bind(mainMod .. " + KP_Subtract", hl.dsp.exec_cmd(volumeDown))
hl.bind(secondMod .. " + KP_Add", hl.dsp.exec_cmd(brightnessUp))
hl.bind(secondMod .. " + KP_Subtract", hl.dsp.exec_cmd(brightnessDown))

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(secondMod .. " + T", hl.dsp.exec_cmd(telegram))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(secondMod .. " + E", hl.dsp.exec_cmd(fileManagerUI))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(note))
hl.bind("ALT + TAB", hl.dsp.exec_cmd(windowSwitcher))

-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(secondMod .. " + V", hl.dsp.layout("togglesplit")) -- dwindle only

local function workspaceIsScrolling()
	return hl.get_active_workspace().tiled_layout == "scrolling"
end

-- Fallback to workspace switching when reach
-- end of the current workspace windows and it is scrolling layout
local function focusHorizontally(direction)
	local workspace = hl.get_active_workspace()
	if not workspace then
		return
	end

	local window = hl.get_active_window()
	if workspaceIsScrolling() then
		hl.dispatch(hl.dsp.layout("focus " .. direction))
	else
		hl.dispatch(hl.dsp.focus({ direction = direction }))
	end

	-- general.no_focus_fallback keeps focus on the same window at the edge.
	if hl.get_active_window() ~= window or hl.get_active_workspace() ~= workspace then
		return
	end

	local step = direction == "l" and -1 or 1
	for offset = 1, #hl.get_workspaces() - 1 do
		local target = hl.get_workspace(string.format("e%+d", step * offset))
		if not target or target == workspace then
			return
		end
		if not target.is_empty then
			hl.dispatch(hl.dsp.focus({ workspace = target }))
			return
		end
	end
end

hl.bind(mainMod .. " + l", function()
	focusHorizontally("r")
end)

hl.bind(mainMod .. " + h", function()
	focusHorizontally("l")
end)

local function workspaceIsMonocle()
	return hl.get_active_workspace().tiled_layout == "monocle"
end

hl.bind(mainMod .. " + j", function()
	if workspaceIsMonocle() then
		hl.dispatch(hl.dsp.layout("cyclenext"))
	else
		hl.dispatch(hl.dsp.focus({ direction = "down" }))
	end
end)

hl.bind(mainMod .. " + k", function()
	if workspaceIsMonocle() then
		hl.dispatch(hl.dsp.layout("cycleprev"))
	else
		hl.dispatch(hl.dsp.focus({ direction = "up" }))
	end
end)

-- Move window  with secondMod + arrow keys
hl.bind(secondMod .. " + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(secondMod .. " + j", hl.dsp.window.move({ direction = "down" }))

hl.bind(secondMod .. " + l", function()
	if workspaceIsScrolling() then
		hl.dispatch(hl.dsp.layout("swapcol r"))
	else
		hl.dispatch(hl.dsp.window.move({ direction = "right" }))
	end
end)

hl.bind(secondMod .. " + h", function()
	if workspaceIsScrolling() then
		hl.dispatch(hl.dsp.layout("swapcol l"))
	else
		hl.dispatch(hl.dsp.window.move({ direction = "left" }))
	end
end)

-- Toggle window maximization
hl.bind(mainMod .. " + Z", hl.dsp.window.fullscreen({ mode = "maximized" }))
-- toggle floating
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + M", hl.dsp.workspace.toggle_special("magic"))
hl.bind(secondMod .. " + M", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind("CTRL + " .. mainMod .. " + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("CTRL + " .. mainMod .. " + L", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + bracketright", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + bracketleft", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(secondMod .. " + bracketright", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(secondMod .. " + bracketleft", hl.dsp.window.move({ workspace = "e-1" }))

-- Take screenshot
-- hl.bind(secondMod .. " + S", hl.dsp.exec_cmd('region=$(slurp -d) && grim -g "$region" - | wl-copy'))
hl.bind(
	secondMod .. " + S",
	hl.dsp.exec_cmd(
		"noctalia msg screenshot-region --freeze-screen --annotate --confirm-region --remember-last-region --no-show-cursor --no-skip-annotate-on-copy-save"
	)
)

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Submaps
--
-- Resizing
hl.bind(secondMod .. " + R", function()
	hl.dispatch(hl.dsp.exec_cmd("notify-send -t 2000 'Resize Mode Active'"))
	hl.dispatch(hl.dsp.submap("󰆾"))
end)
hl.define_submap("󰆾", function()
	-- Resize right (increase width)
	hl.bind("l", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })

	-- Resize left (decrease width)
	hl.bind("h", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })

	-- Resize up (decrease height)
	hl.bind("k", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })

	-- Resize down (increase height)
	hl.bind("j", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })

	hl.bind(mainMod .. " + l", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })

	-- Resize left (decrease width)
	hl.bind(mainMod .. " + h", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })

	-- Resize up (decrease height)
	hl.bind(mainMod .. " + k", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })

	-- Resize down (increase height)
	hl.bind(mainMod .. " + j", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })

	-- Use `reset` to go back to the global submap
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- power binds
-- Use hyprshutdown for a graceful exit when it is installed, otherwise fall back to the plain command
local function powerCmd(action)
	return string.format(
		"command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown --post-cmd '%s' || %s",
		action,
		action
	)
end

hl.bind(secondMod .. " + P", hl.dsp.submap("⏻"))

hl.define_submap("⏻", function()
	-- sleep
	hl.bind("s", function()
		hl.dispatch(hl.dsp.exec_cmd("systemctl suspend"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)

	-- shutdown
	hl.bind("p", hl.dsp.exec_cmd(powerCmd("systemctl poweroff")))

	-- reboot
	hl.bind("r", hl.dsp.exec_cmd(powerCmd("systemctl reboot")))

	-- logout
	hl.bind("SHIFT + l", hl.dsp.exec_cmd(powerCmd("loginctl terminate-user $USER")))

	-- Use `reset` to go back to the global submap
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- wallpaper binds
hl.bind(secondMod .. " + W", hl.dsp.submap(""))

hl.define_submap("", function()
	-- next wallpaper
	hl.bind("l", hl.dsp.exec_cmd("noctalia msg wallpaper-next"))

	-- previous wallpaper
	hl.bind("h", hl.dsp.exec_cmd("noctalia msg wallpaper-previous"))

	-- Use `reset` to go back to the global submap
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
