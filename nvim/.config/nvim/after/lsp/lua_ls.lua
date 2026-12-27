return {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			completion = {
				callSnippet = "Replace",
			},
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				checkThirdParty = false,
				-- lazydev supplies only the libraries used by this workspace.
			},
			telemetry = {
				enable = false,
			},
		},
	},
}
