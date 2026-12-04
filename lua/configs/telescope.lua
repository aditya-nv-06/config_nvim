return {
	defaults = {
		prompt_prefix = " 󰍉  ",
		selection_caret = " 󰜴 ",
		entry_prefix = "   ",
		layout_strategy = "horizontal",
		layout_config = {
			horizontal = {
				prompt_position = "top",
				preview_width = 0.55,
				mirror = false,
			},
			vertical = {
				prompt_position = "top",
				preview_height = 0.45,
				mirror = false,
			},
			width = 0.90,
			height = 0.86,
			preview_cutoff = 100,
		},
		sorting_strategy = "ascending",
		winblend = 0,
		border = true,
		borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
		path_display = { "smart" },
		dynamic_preview_title = true,
		color_devicons = true,
		file_ignore_patterns = {
			"%.git/",
			"node_modules/",
			"dist/",
			"build/",
			"coverage/",
			"%.next/",
		},
	},
	pickers = {
		find_files = {
			hidden = true,
		},
		live_grep = {
			additional_args = function()
				return { "--hidden" }
			end,
		},
		buffers = {
			ignore_current_buffer = true,
			sort_mru = true,
			previewer = false,
		},
	},
}
