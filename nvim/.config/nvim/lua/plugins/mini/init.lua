return {
	"echasnovski/mini.nvim",
	config = function()
		require("mini.ai").setup({ n_lines = 500 })
		require("plugins.mini.hipatterns")
		require("plugins.mini.statusline")

		-- INFO: unset mini's mapping, so i can navigate in code with
		-- multiple tags (function declarations)
		vim.keymap.set("n", "g]", "g]", {
			noremap = true,
			silent = true,
			desc = "Select Tag",
		})
	end,
}
