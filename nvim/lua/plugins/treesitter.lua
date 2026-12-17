return {
	{
		"nvim-treesitter/nvim-treesitter",
		init = function()
			-- MDX
			vim.filetype.add({ extension = { mdx = "mdx" } })
			vim.treesitter.language.register("markdown", "mdx")
		end,
		-- LazyVim adds these parsers to its own list
		opts = {
			ensure_installed = {
				"cmake",
				"cpp",
				"css",
				"gitignore",
				"graphql",
				"http",
				"java",
				"scss",
				"sql",
				"svelte",
				"typescript",
				"elixir",
				"heex",
				"eex",
				"dockerfile",
			},
		},
	},
}
