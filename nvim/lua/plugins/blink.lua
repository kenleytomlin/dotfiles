return {
	{
		"saghen/blink.cmp",
		opts = {
			keymap = {
				preset = "enter", -- <CR> confirms the selected item, or adds a new line if there is none
				["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
				["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
			},
			completion = {
				-- Select nothing until <Tab>, and insert nothing until <CR>
				list = { selection = { preselect = false, auto_insert = false } },
			},
		},
	},
}
