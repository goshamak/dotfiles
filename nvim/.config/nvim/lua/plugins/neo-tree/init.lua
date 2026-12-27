return { -- file tree
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons", -- optional, but recommended
	},
	lazy = false, -- neo-tree will lazily load itself
	init = function()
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
	end,
	opts = {
		filesystem = {
			use_libuv_file_watcher = true,
			components = {
				git_status = function(config, node, state)
					return require("plugins.neo-tree.git_status").git_status(config, node, state)
				end,
			},
		},
		window = {
			position = "float",
			popup = {
				position = "50%",
				size = {
					width = "70%",
					height = "80%",
				},
				border = "rounded",
			},
		},
	},
}
