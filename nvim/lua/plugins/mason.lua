return {
	{
		"mason-org/mason.nvim",
		-- LazyVim adds these tools to its own list, which has stylua and shfmt
		opts = { ensure_installed = { "hadolint", "elixir-ls" } },
	},
}
