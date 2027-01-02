local is_nixos = vim.fn.filereadable("/etc/NIXOS") == 1
if not is_nixos then
	require("mason").setup()
	require("mason-tool-installer").setup({
		ensure_installed = {
			"tree-sitter-cli",
			"lua-language-server",
			"prettier",
			"prettierd",
			"selene",
			"shellcheck",
			"shfmt",
			"stylua",
			"eslint-lsp",
			"oxlint",
			"oxfmt",
			"tailwindcss-language-server",
			"vtsls",
			"rust-analyzer",
			"tinymist",
			"kotlin-lsp",
		},
		auto_update = false,
		run_on_start = true,
	})
end

local capabilities = {
	workspace = {
		fileOperations = {
			didRename = true,
			willRename = true,
		},
	},
}

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(capabilities),
})

require("kotlin").setup({})

vim.lsp.enable({
	"eslint",
	"oxlint",
	"lua_ls",
	"cssls",
	"vtsls",
	"tailwindcss",
	"glsl_analyzer",
	"rust_analyzer",
	"tinymist",
	"clangd",
	"nixd",
})
