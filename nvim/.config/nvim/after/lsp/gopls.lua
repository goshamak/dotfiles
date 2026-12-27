-- Keep nvim-lspconfig's Go workspace, module cache and standard library detection.
return {
	workspace_required = true,
	settings = {
		gopls = {
			analyses = { unusedparams = true },
			staticcheck = true,
			gofumpt = true,
		},
	},
}
