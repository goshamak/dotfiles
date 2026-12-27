return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"mason-org/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		{ "j-hui/fidget.nvim", opts = {} },
		"saghen/blink.cmp",
	},
	config = function()
		-- Server overrides live in after/lsp/<name>.lua.
		local servers = {
			"clangd",
			"gopls",
			"lua_ls",
			"pyright",
			"ruff",
			"rust_analyzer",
			"sqls",
			"stylua",
			"tinymist",
			"ts_ls",
			"zls",
		}

		require("plugins.lsp.mason")(servers)
		require("plugins.lsp.diagnostics")
		require("plugins.lsp.keymaps")
		vim.lsp.config("*", { capabilities = require("plugins.lsp.capabilities") })
		require("plugins.lsp.fugitive")
		vim.lsp.enable(servers)
	end,
}
