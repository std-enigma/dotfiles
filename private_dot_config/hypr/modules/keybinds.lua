-- Keybindings
-- See https://wiki.hypr.land/configuring/core/binds/

local vars = require("modules.variables")

local mainMod = vars.mainMod
local noctCall = "noctalia msg "

-- TODO: Add screencapture keybinds as well
-- TODO: Add colorpicker keybinds as well

----------------------
---- APPLICATIONS ----
----------------------

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(vars.terminal), { desc = "Open terminal" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(vars.fileManager), { desc = "Open file manager" })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(vars.browser), { desc = "Open browser" })

--------------------
----  NOCTALIA  ----
--------------------

-- Launchers and panels
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"), { desc = "Open app launcher" })
hl.bind(
	mainMod .. " + PERIOD",
	hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"),
	{ desc = "Open emoji picker" }
)
hl.bind(
	mainMod .. " + SHIFT + T",
	hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"),
	{ desc = "Open wallpaper picker" }
)

-- Window switcher
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd(noctCall .. "window-switcher"), { desc = "Window switcher" })

-- Control center and notifications
hl.bind(
	mainMod .. " + C",
	hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"),
	{ desc = "Toggle control center" }
)
hl.bind(
	mainMod .. " + N",
	hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"),
	{ desc = "Toggle notifications" }
)
hl.bind(
	"CONTROL + SHIFT + ESCAPE",
	hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center system"),
	{ desc = "Open system monitor" }
)

-- Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"), { desc = "Toggle clipboard history" })

-- Session
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(noctCall .. "session lock"), { desc = "Lock session" })
hl.bind("CONTROL + ALT + DELETE", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"), { desc = "Open session menu" })

-- Settings
hl.bind(mainMod .. " + COMMA", hl.dsp.exec_cmd(noctCall .. "settings-toggle"), { desc = "Open settings" })

-------------------------
---- WINDOW HANDLING ----
-------------------------

-- Close / kill
hl.bind("ALT + F4", hl.dsp.window.close(), { desc = "Close window" })
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { desc = "Close window" })
hl.bind(mainMod .. " + ALT + F4", hl.dsp.window.kill(), { desc = "Force kill window" })

-- Float / layout / fullscreen
hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }), { desc = "Toggle floating" })
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), { desc = "Toggle split direction" }) -- dwindle only
hl.bind("SHIFT + F11", hl.dsp.window.fullscreen(), { desc = "Toggle fullscreen" })

-- Float and pin in one step
hl.bind(mainMod .. " + SHIFT + F", function()
	local active_window = hl.get_active_window()
	if not active_window then
		return
	end

	local is_floating = active_window.floating
	local is_pinned = active_window.pinned

	if not is_floating and not is_pinned then
		hl.dispatch(hl.dsp.window.float())
	end

	hl.dispatch(hl.dsp.window.pin())

	if is_floating and is_pinned then
		hl.dispatch(hl.dsp.window.float())
	end
end, { desc = "Toggle float and pin" })

-- Window groups
hl.bind(mainMod .. " + G", hl.dsp.group.toggle(), { desc = "Toggle window group" })
hl.bind(mainMod .. " + CONTROL + H", hl.dsp.group.prev(), { desc = "Focus previous in group" })
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.group.next(), { desc = "Focus next in group" })

-- Cycle windows and raise
hl.bind("ALT + TAB", function()
	hl.dispatch(hl.dsp.window.cycle_next())
	hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, { desc = "Cycle window and raise" })

-----------------------
---- WINDOW FOCUS ----
-----------------------

hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "left" }), { desc = "Focus left" })
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }), { desc = "Focus right" })
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "up" }), { desc = "Focus up" })
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "down" }), { desc = "Focus down" })

------------------------
---- WINDOW MOVEMENT ----
------------------------

-- Move windows between tiles, or drag them when floating
hl.bind(mainMod .. " + SHIFT + CONTROL + Left", function()
	local active_window = hl.get_active_window()
	if not active_window then
		return
	end
	local args = active_window.floating and { x = -30, y = 0, relative = true } or { direction = "left" }
	hl.dispatch(hl.dsp.window.move(args))
end, { repeating = true, desc = "Move window left" })
hl.bind(mainMod .. " + SHIFT + CONTROL + Right", function()
	local active_window = hl.get_active_window()
	if not active_window then
		return
	end
	local args = active_window.floating and { x = 30, y = 0, relative = true } or { direction = "right" }
	hl.dispatch(hl.dsp.window.move(args))
end, { repeating = true, desc = "Move window right" })
hl.bind(mainMod .. " + SHIFT + CONTROL + Up", function()
	local active_window = hl.get_active_window()
	if not active_window then
		return
	end
	local args = active_window.floating and { x = 0, y = -30, relative = true } or { direction = "up" }
	hl.dispatch(hl.dsp.window.move(args))
end, { repeating = true, desc = "Move window up" })
hl.bind(mainMod .. " + SHIFT + CONTROL + Down", function()
	local active_window = hl.get_active_window()
	if not active_window then
		return
	end
	local args = active_window.floating and { x = 0, y = 30, relative = true } or { direction = "down" }
	hl.dispatch(hl.dsp.window.move(args))
end, { repeating = true, desc = "Move window down" })

------------------------
---- WINDOW RESIZING ----
------------------------

hl.bind(
	mainMod .. " + SHIFT + Left",
	hl.dsp.window.resize({ x = -30, y = 0, relative = true }),
	{ repeating = true, desc = "Resize left" }
)
hl.bind(
	mainMod .. " + SHIFT + Right",
	hl.dsp.window.resize({ x = 30, y = 0, relative = true }),
	{ repeating = true, desc = "Resize right" }
)
hl.bind(
	mainMod .. " + SHIFT + Up",
	hl.dsp.window.resize({ x = 0, y = -30, relative = true }),
	{ repeating = true, desc = "Resize up" }
)
hl.bind(
	mainMod .. " + SHIFT + Down",
	hl.dsp.window.resize({ x = 0, y = 30, relative = true }),
	{ repeating = true, desc = "Resize down" }
)

----------------
---- MOUSE ----
----------------

-- Drag and resize with modifier held
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, desc = "Drag window" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, desc = "Resize window" })
hl.bind(mainMod .. " + Z", hl.dsp.window.drag(), { mouse = true, desc = "Drag window" })
hl.bind(mainMod .. " + X", hl.dsp.window.resize(), { mouse = true, desc = "Resize window" })

---------------------
---- WORKSPACES  ----
---------------------

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
-- Move window to a workspace without following with mainMod + ALT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { desc = "Go to workspace " .. i })
	hl.bind(
		mainMod .. " + SHIFT + " .. key,
		hl.dsp.window.move({ workspace = i }),
		{ desc = "Move window to workspace " .. i }
	)
	hl.bind(
		mainMod .. " + ALT + " .. key,
		hl.dsp.window.move({ workspace = i, follow = false }),
		{ desc = "Send window to workspace " .. i }
	)
end

-- Previous / next / empty workspace
hl.bind(mainMod .. " + CONTROL + Left", hl.dsp.focus({ workspace = "r-1" }), { desc = "Previous workspace" })
hl.bind(mainMod .. " + CONTROL + Right", hl.dsp.focus({ workspace = "r+1" }), { desc = "Next workspace" })
hl.bind(mainMod .. " + CONTROL + Down", hl.dsp.focus({ workspace = "empty" }), { desc = "Empty workspace" })

-- Move window to previous / next workspace
hl.bind(
	mainMod .. " + CONTROL + ALT + Left",
	hl.dsp.window.move({ workspace = "r-1" }),
	{ desc = "Move window to previous workspace" }
)
hl.bind(
	mainMod .. " + CONTROL + ALT + Right",
	hl.dsp.window.move({ workspace = "r+1" }),
	{ desc = "Move window to next workspace" }
)

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { desc = "Next used workspace" })
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { desc = "Previous used workspace" })

-----------------------------
---- SPECIAL WORKSPACE ----
-----------------------------

-- Scratchpad on "magic"
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"), { desc = "Toggle scratchpad" })
hl.bind(
	mainMod .. " + SHIFT + S",
	hl.dsp.window.move({ workspace = "special:magic" }),
	{ desc = "Move window to scratchpad" }
)
hl.bind(
	mainMod .. " + ALT + S",
	hl.dsp.window.move({ workspace = "special:magic", follow = false }),
	{ desc = "Send window to scratchpad" }
)

--------------------------
---- MEDIA AND SYSTEM ----
--------------------------

-- Volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(noctCall .. "volume-up"),
	{ locked = true, repeating = true, desc = "Volume up" }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd(noctCall .. "volume-down"),
	{ locked = true, repeating = true, desc = "Volume down" }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd(noctCall .. "volume-mute"),
	{ locked = true, repeating = true, desc = "Mute audio" }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd(noctCall .. "mic-mute"),
	{ locked = true, repeating = true, desc = "Mute microphone" }
)
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd(noctCall .. "brightness-up"),
	{ locked = true, repeating = true, desc = "Brightness up" }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd(noctCall .. "brightness-down"),
	{ locked = true, repeating = true, desc = "Brightness down" }
)

-- Media playback (requires playerctl)
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(noctCall .. "media next"), { locked = true, desc = "Next track" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, desc = "Play/pause media" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, desc = "Play/pause media" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true, desc = "Previous track" })

-- Cycle keyboard layouts
hl.bind(
	mainMod .. " + K",
	hl.dsp.exec_cmd("hyprctl switchxkblayout all next"),
	{ locked = true, desc = "Next keyboard layout" }
)
