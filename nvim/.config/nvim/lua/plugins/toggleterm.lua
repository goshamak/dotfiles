return { -- terminal toggler
	"akinsho/toggleterm.nvim",
	version = "*",
	-- opts = {},
	config = function()
		require("toggleterm").setup({
			size = vim.api.nvim_win_get_height(0) * 0.4,
			open_mapping = [[<c-\>]],
		})
	end,
}
