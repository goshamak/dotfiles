local git = require("neo-tree.git")
local parser = require("neo-tree.git.parser")
local default_status = require("neo-tree.sources.common.components").git_status
local hl = require("neo-tree.ui.highlights")

-- Neo-tree replaces the status table when Git changes. Let old snapshots expire.
local cache = setmetatable({}, { __mode = "k" })

local function summarize(root, statuses)
	if cache[statuses] then
		return cache[statuses]
	end

	local dirs = {}
	for path, code in pairs(statuses) do
		-- Neo-tree's synthetic parent entries are tables, not file status strings.
		if type(code) == "string" and code ~= "!" then
			local x, y = code:sub(1, 1), code:sub(2, 2)
			local conflict = parser.status_code_is_conflict(x, y)
			local staged = x ~= "." and x ~= "?" and not conflict
			local unstaged = code == "?" or y ~= "."
			for dir in vim.fs.parents(path) do
				if dir == root then
					break
				end
				local info = dirs[dir] or {}
				dirs[dir] = info
				info.staged = info.staged or staged
				info.unstaged = info.unstaged or unstaged
				info.conflict = info.conflict or conflict
			end
		end
	end
	cache[statuses] = dirs
	return dirs
end

local function git_status(config, node, state)
	-- The name component also calls git_status without symbols to get its color.
	if node.type ~= "directory" or not config.symbols then
		return default_status(config, node, state)
	end

	-- Keep the original change icon visible even when the directory is expanded.
	local opts = vim.tbl_extend("force", config, { hide_when_expanded = false })
	local icons = default_status(opts, node, state)
	local root, tree = git.find_existing_worktree(node.path)
	local info = tree and tree.status and summarize(root, tree.status)[node.path]
	if not info or not (info.staged or info.conflict) then
		return icons
	end

	local symbol, highlight
	if info.conflict then
		symbol, highlight = config.symbols.conflict, hl.GIT_CONFLICT
	elseif info.unstaged then
		symbol, highlight = config.symbols.unstaged, hl.GIT_UNSTAGED
	else
		symbol, highlight = config.symbols.staged, hl.GIT_STAGED
	end

	-- A directory containing untracked files can have a single '?' component.
	if icons.text then
		icons = { icons }
	end
	for _, icon in ipairs(icons) do
		if icon.highlight == highlight then
			return icons
		end
	end
	if symbol and symbol ~= "" then
		table.insert(icons, { text = symbol .. " ", highlight = highlight })
	end
	return icons
end

return { git_status = git_status }
