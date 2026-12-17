-- The LazyVim python extra supplies pyright (completion, types), ruff (lint, format) and :VenvSelect
return {
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				pyright = {
					-- Use the nearest .venv, so that uv projects and workspaces resolve their packages
					on_init = function(client)
						local venv = vim.fs.find(".venv", {
							path = client.root_dir or vim.fn.getcwd(),
							upward = true,
							type = "directory",
						})[1]
						local python = venv and venv .. "/bin/python"
						if python and vim.uv.fs_stat(python) then
							client.settings = vim.tbl_deep_extend("force", client.settings or {}, {
								python = { pythonPath = python },
							})
						end
					end,
					settings = {
						-- ruff organizes the imports
						pyright = { disableOrganizeImports = true },
					},
				},
			},
		},
	},
}
