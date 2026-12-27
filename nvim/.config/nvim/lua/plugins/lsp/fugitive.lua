-- Skip virtual revisions without overriding Neovim's global LSP functions.
for _, name in ipairs({ "gopls", "clangd" }) do
	local config = vim.lsp.config[name]
	local root_dir = config.root_dir
	vim.lsp.config(name, {
		root_dir = function(bufnr, on_dir)
			if vim.api.nvim_buf_get_name(bufnr):match("^fugitive://") then
				return
			end
			if type(root_dir) == "function" then
				return root_dir(bufnr, on_dir)
			end
			on_dir(root_dir or vim.fs.root(bufnr, config.root_markers))
		end,
	})
end

vim.api.nvim_create_autocmd({ "BufReadPre", "BufEnter" }, {
	group = vim.api.nvim_create_augroup("disable-lsp-for-fugitive", { clear = true }),
	pattern = "fugitive://*",
	callback = function(event)
		vim.diagnostic.enable(false, { bufnr = event.buf })
	end,
})
