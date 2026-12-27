return {
	"mbbill/undotree",
	config = function()
		vim.keymap.set("n", "<leader>u", function()
			vim.cmd.UndotreeToggle()
			-- vim.cmd('call feedkeys("\\<C-h>")')
		end, { desc = "Open [U]ndo tree" })
	end,
}
