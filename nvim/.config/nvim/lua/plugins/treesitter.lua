return { -- Highlight, edit, and navigate code
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")
		ts.install({
			"bash",
			"c",
			"diff",
			"html",
			"lua",
			"luadoc",
			"markdown",
			"markdown_inline",
			"query",
			"rust",
			"vim",
			"vimdoc",
			"zig",
			"javascript",
		})

		local function attach(buf, lang)
			if
				not vim.api.nvim_buf_is_loaded(buf)
				or vim.treesitter.language.get_lang(vim.bo[buf].filetype) ~= lang
			then
				return
			end
			if vim.treesitter.query.get(lang, "highlights") then
				vim.treesitter.start(buf, lang)
				if lang == "ruby" then
					vim.bo[buf].syntax = "ruby"
				end
			end
			if lang ~= "ruby" and vim.treesitter.query.get(lang, "indents") then
				vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("treesitter_setup", { clear = true }),
			callback = function(event)
				local lang = vim.treesitter.language.get_lang(event.match)
				if not lang then
					return
				end
				if vim.treesitter.language.add(lang) then
					attach(event.buf, lang)
					return
				end
				local parser = require("nvim-treesitter.parsers")[lang]
				if parser and parser.install_info and parser.tier ~= 4 then
					ts.install({ lang }):await(vim.schedule_wrap(function(err, ok)
						if not err and ok then
							attach(event.buf, lang)
						end
					end))
				end
			end,
		})
	end,
}
