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

local visible_status = 2
vim.keymap.set("n", "<leader>h", function()
	if vim.o.laststatus == 0 then
		vim.o.laststatus = visible_status
	else
		visible_status = vim.o.laststatus
		vim.o.laststatus = 0
	end
end, { desc = "Toggle statusline" })

-- Wheel events over an inactive window bypass scrollbind. Route them
-- through the focused diff window without moving keyboard focus.
for _, direction in ipairs({ "Up", "Down", "Left", "Right" }) do
	local key = "<ScrollWheel" .. direction .. ">"
	vim.keymap.set({ "n", "x", "i" }, key, function()
		local win = vim.fn.getmousepos().winid
		if not (vim.wo.diff and vim.wo.scrollbind) or win == vim.api.nvim_get_current_win()
			or not vim.api.nvim_win_is_valid(win) or win == 0 or not (vim.wo[win].diff and vim.wo[win].scrollbind) then
			return key
		end
		local pos = vim.fn.win_screenpos(0)
		vim.api.nvim_input_mouse("wheel", direction:lower(), "", 0, pos[1] - 1, pos[2] - 1)
		return ""
	end, { expr = true, silent = true, desc = "Scroll linked diff windows" })
end
