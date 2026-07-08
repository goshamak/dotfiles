vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("n", "<leader>q", function()
	local winid = vim.fn.getloclist(0, { winid = 0 }).winid
	if winid ~= 0 then
		vim.cmd("lclose")
	else
		vim.diagnostic.setloclist()
	end
end, { desc = "Toggle diagnostic [Q]ickfix list" })

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

vim.keymap.set("n", "<leader>e", function()
	vim.cmd("Neotree toggle")
end, { desc = "Open [E]xplorer" })
vim.keymap.set("n", "<leader>E", function()
	if vim.api.nvim_buf_get_name(0) ~= "" and vim.bo.modified then
		vim.cmd("w")
	end
	require("neo-tree.command").execute({
		toggle = true,
		reveal = true,
	})
end, { desc = "Open [E]xplorer on an open file and save" })

vim.keymap.set("n", "<leader>gs", function()
	require("neo-tree.command").execute({
		toggle = true,
		source = "git_status",
	})
end, { desc = "Show [G]it [S]tatus" })

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copy to system buffer" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Copy to system buffer starting from character" })

vim.keymap.set("n", "<C-f>", function()
	vim.cmd("silent !tmux neww tmux-sessionizer")
end)

vim.keymap.set("x", "<leader>p", [["_dP]])

vim.keymap.set({ "n", "x" }, "<leader>gj", function()
	vim.cmd(
		[[silent s/\v^(\s*)(\u\w*)\s+([^`]+)/\=submatch(1).submatch(2).' '.submatch(3).' `json:"'.substitute(substitute(submatch(2), '\C\(\l\)\(\u\)', '\1_\2', 'g'), '\C\(\u\)\(\u\l\)', '\1_\2', 'g')->tolower().'"`'/e]]
	)
	vim.cmd("nohlsearch")
	vim.cmd("normal! j")
end, { desc = "Create [G]o [J]son struct tag" })

vim.keymap.set({ "n", "x" }, "<leader>gr", function()
	vim.cmd(
		[[silent s/\v^(\s*)(\u\w*)\s+([^`]+)/\=submatch(1).submatch(2).' '.submatch(3).' `redis:"'.substitute(substitute(submatch(2), '\C\(\l\)\(\u\)', '\1_\2', 'g'), '\C\(\u\)\(\u\l\)', '\1_\2', 'g')->tolower().'"`'/e]]
	)
	vim.cmd("nohlsearch")
	vim.cmd("normal! j")
end, { desc = "Create [G]o [R]edis struct tag" })

vim.keymap.set({ "n", "x" }, "<leader>gd", function()
	vim.cmd(
		[[silent s/\v^(\s*)(\u\w*)\s+([^`]+)/\=submatch(1).submatch(2).' '.submatch(3).' `db:"'.substitute(substitute(submatch(2), '\C\(\l\)\(\u\)', '\1_\2', 'g'), '\C\(\u\)\(\u\l\)', '\1_\2', 'g')->tolower().'"`'/e]]
	)
	vim.cmd("nohlsearch")
	vim.cmd("normal! j")
end, { desc = "Create [G]o [D]atabase struct tag" })
