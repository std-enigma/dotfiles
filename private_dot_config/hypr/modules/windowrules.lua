-- Window and layer rules
-- See https://wiki.hypr.land/configuring/core/rules/

-- TODO: Add window rules for gaming apps

-- Picture-in-Picture
-- Automatically handles PiP windows (like browser videos) by forcing them to float,
-- pinning them to all workspaces, and maintaining a constant proportional size
-- regardless of monitor orientation (landscape/portrait).
hl.window_rule({
	match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
	float = true,
	keep_aspect_ratio = true,
	-- Calculates size to be 25% of the smaller dimension, ensuring it never
	-- gets too large or awkwardly shaped on different display rotations.
	size = { "max(monitor_w, monitor_h)*0.25", "min(monitor_w, monitor_h)*0.25" },
	pin = true,
})

-- Apply specific floating and size constraints to the main Noctalia app window.
-- Using 70% of monitor dimensions ensures a consistent, square-like look.
hl.window_rule({
	match = { class = "dev.noctalia.Noctalia" },
	float = true,
	size = { "monitor_w*0.70", "monitor_h*0.70" },
})

-- Ark Archive Manager
-- Forces Ark to a specific, manageable size so it doesn't take up
-- unnecessary space when extracting or inspecting compressed files.
hl.window_rule({
	match = { class = "^(org\\.kde\\.ark)$" },
	float = true,
	size = { "max(monitor_w, monitor_h)*0.40", "min(monitor_w, monitor_h)*0.40" },
})

-- Custom sizing and behavior for the Dolphin file manager.
-- Forces the main window to float with a specific proportional size.
-- The 'negative' title filter ensures that utility dialogs (like file
-- operations, properties, or settings) are excluded from this rule so they behave naturally.
hl.window_rule({
	match = {
		class = "^(org\\.kde\\.dolphin)$",
		title = "negative:^(Moving.*|Create New.*|Extract.*|Compress.*|Copying.*|Progress.*|Configure.*|Properties.*|Choose\\sApplication.*)$",
	},
	float = true,
	size = { "max(monitor_w, monitor_h)*0.50", "min(monitor_w, monitor_h)*0.55" },
})

-- Float Utility Windows
-- Automatically forces system-level utility applications to float.
-- These apps (settings, volume mixers, connection managers) are usually
-- small and better suited for floating windows rather than taking up
-- precious space in a tiled layout.
local floatApps = {
	-- Appearance, Display, and System settings
	{ class = "^(kvantummanager|qt[56]ct|nwg-look|nwg-displays)$" },

	-- Audio, Bluetooth, and Network managers
	{ class = "^(org.pulseaudio.pavucontrol|blueman-manager|nm-applet|nm-connection-editor)$" },

	-- Wine/Proton management tools
	{ title = "^(Winetricks.*|Protontricks.*)$" },

	-- Administrative auth prompts (prevent them from being tiled and hidden)
	{ class = "^(.*polkit.*)$" },
}

for _, m in ipairs(floatApps) do
	hl.window_rule({ match = m, float = true })
end

-- Define a list of matches for various "modal" or "dialog" style windows.
-- This ensures that pop-ups, file pickers, and system prompts appear floating
-- by default, preventing them from tiling and ruining your workspace layout.
local modalMatches = {
	-- File and system dialogs
	{
		title = "^(Open|Authentication Required|Add Folder to Workspace|Choose Files|Save As|Confirm to replace files|File Operation Progress|File Upload|Choose wallpaper|Library)(.*)$",
	},
	{ initial_title = "^(Open File)$" },

	-- XDG and system pickers
	{ class = "^([Xx]dg-desktop-portal-gtk)$" },
	{ class = "^(hyprland-share-picker)$" },

	-- Application-specific dialogs and utilities
	{ class = "^(.*dialog.*)$" },
	{ title = "^(.*dialog.*)$" },
	{ title = "^(.*(Preferences|Settings|About|Help).*)$" }, -- Added for better app support
	{ class = "^(.*(Preferences|Settings|About|Help).*)$" }, -- Added for better app support
}

-- Apply the 'float = true' rule to every pattern defined in the modalMatches list.
for _, m in ipairs(modalMatches) do
	hl.window_rule({ match = m, float = true })
end

-- Ignore maximize requests from all apps.
-- Prevents applications from unexpectedly resizing to fill the whole screen.
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland.
-- Targets ghost/empty windows often created by older apps, preventing them from
-- stealing focus or behaving incorrectly while floating.
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Disable animations for Noctalia-specific UI components.
-- This makes UI elements like the bar, dock, and OSD feel more responsive/instant
-- by removing the transition delay during opening or closing.
hl.layer_rule({
	name = "noctalia-no-anim",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
})
