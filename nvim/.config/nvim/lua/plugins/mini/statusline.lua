local statusline = require("mini.statusline")
-- Use a relative path even for files outside the working directory.
local function filename()
	local name = vim.api.nvim_buf_get_name(0)
	if name:match("^fugitive://") and vim.fn.exists("*FugitiveReal") == 1 then
		name = vim.fn.FugitiveReal(name)
	elseif name == "" or vim.bo.buftype ~= "" or name:match("^%a+://") then
		return "%t%m%r"
	end
	local dir, prefix = vim.fn.getcwd(), ""
	while not vim.fs.relpath(dir, name) and dir ~= "/" do
		dir, prefix = vim.fs.dirname(dir), prefix .. "../"
	end
	local path = prefix .. (vim.fs.relpath(dir, name) or name)
	return path:gsub("%%", "%%%%") .. "%m%r"
end

statusline.setup({
	use_icons = vim.g.have_nerd_font,
	content = {
		inactive = function() return "%#MiniStatuslineInactive#" .. filename() .. "%=" end,
	},
})
statusline.section_filename = filename
statusline.section_diff = function() return "" end
statusline.section_diagnostics = function() return "" end
statusline.section_lsp = function() return "" end
statusline.section_fileinfo = function() return "" end

---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function()
	return "%2l:%-2v"
end
