local hipatterns = require("mini.hipatterns")
hipatterns.setup({
	highlighters = {
		hex_color = hipatterns.gen_highlighter.hex_color({
			filter = function(buf) return vim.bo[buf].filetype == "css" end,
		}),
	},
})
