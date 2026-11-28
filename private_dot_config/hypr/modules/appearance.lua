-- Look and feel
-- See https://wiki.hypr.land/configuring/core/config-options/

hl.config({
	general = {
		gaps_in = 3,
		gaps_out = 8,

		border_size = 2,

		-- Enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = true,

		layout = "dwindle",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
		},

		blur = {
			enabled = true,
		},
	},
})
