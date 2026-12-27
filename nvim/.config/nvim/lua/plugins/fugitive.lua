local function map_selection()
	local buf = vim.api.nvim_get_current_buf()
	if vim.bo[buf].filetype ~= "fugitive" then
		return
	end

	-- Keep Fugitive's own navigation for staged files and individual hunks.
	local open = vim.fn.maparg("<CR>", "n", false, true)
	if open.buffer ~= 1 or open.callback then
		return
	end
	open.lhs = "<Plug>(FugitiveOpenSelection)"
	open.lhsraw = vim.keycode(open.lhs)
	vim.fn.mapset("n", false, open)
	local function open_selection()
		local win = vim.api.nvim_get_current_win()
		vim.cmd.normal({ args = { open.lhsraw } })
		if
			vim.api.nvim_get_current_win() ~= win
			and vim.api.nvim_win_is_valid(win)
			and vim.api.nvim_win_get_buf(win) == buf
		then
			vim.api.nvim_win_close(win, false)
		end
	end
	for _, key in ipairs({ "<CR>", "<2-LeftMouse>" }) do
		vim.keymap.set("n", key, open_selection, { buffer = buf, silent = true })
	end
end

local function git_status()
	vim.cmd.Git()
	if vim.bo.filetype ~= "fugitive" then
		return
	end
	map_selection()
	-- Fugitive restores its default keys when the index is reloaded.
	local group = vim.api.nvim_create_augroup("FugitiveStatusSelection", { clear = false })
	vim.api.nvim_clear_autocmds({ group = group, buffer = 0 })
	vim.api.nvim_create_autocmd("FileType", { group = group, buffer = 0, callback = map_selection })
end

return {
	"tpope/vim-fugitive",
	cmd = {
		"Git",
		"G",
		"Gdiffsplit",
		"Gread",
		"Gwrite",
		"Ggrep",
		"GMove",
		"GDelete",
		"GBrowse",
	},
	keys = {
		{ "<leader>Gs", git_status, desc = "Git status" },
		{ "<leader>Gc", "<cmd>Git commit<cr>", desc = "Git commit" },
		{ "<leader>Gp", "<cmd>Git -c pager.push=cat push<cr>", desc = "Git push" },
		{ "<leader>GP", "<cmd>Git pull<cr>", desc = "Git pull" },
		{ "<leader>Gb", "<cmd>Git blame<cr>", desc = "Git blame" },
		{ "<leader>Gd", "<cmd>vertical Gdiffsplit<cr>", desc = "Git diff" },
		{ "<leader>Gh", "<cmd>leftabove vertical Gdiffsplit HEAD<cr>", desc = "Git diff with HEAD" },
		{ "<leader>Gw", "<cmd>Gwrite<cr>", desc = "Git stage current file" },
		{ "<leader>Gr", "<cmd>Gread<cr>", desc = "Git checkout current file" },
		{ "<leader>Gl", "<cmd>Git log --oneline --decorate --graph --all<cr>", desc = "Git log" },
	},
}
