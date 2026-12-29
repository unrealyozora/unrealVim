---@type vim.lsp.Config
return {
	settings = {
		cmd = {
			"clangd",
			"--background-index",
			"--header-insertion=iwyu",
			"--completion-style=detailed",
			"--fallback-style=llvm",
		},
	},
}
