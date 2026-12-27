return function(servers)
	-- Neovim enables servers explicitly. Mason only manages installation.
	require("mason-lspconfig").setup({ automatic_enable = false })

	local tools = vim.list_extend(vim.deepcopy(servers), {
		"clang-format",
		"sqlfmt",
		"typstyle",
		"codespell",
		"golangci-lint",
	})
	require("mason-tool-installer").setup({ ensure_installed = tools })
end
