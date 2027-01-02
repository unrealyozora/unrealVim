gh = function(x)
	return "https://github.com/" .. x
end

local is_nixos = vim.fn.filereadable("/etc/NIXOS") == 1

local plugins = {
	-- UI
	{ src = gh("catppuccin/nvim") },
	{ src = gh("nvim-mini/mini.icons") },
	{ src = gh("nvim-lualine/lualine.nvim") },
	{ src = gh("folke/snacks.nvim") },
	{ src = gh("b0o/incline.nvim") },
	{ src = gh("folke/trouble.nvim") },
	{ src = gh("esmuellert/codediff.nvim") },
	{ src = gh("rachartier/tiny-cmdline.nvim") },
	{ src = gh("nvim-neo-tree/neo-tree.nvim") },
	{ src = gh("MunifTanjim/nui.nvim") },
	{ src = gh("nvim-lua/plenary.nvim") },
	-- util
	{ src = gh("stevearc/oil.nvim") },
	{ src = gh("wsdjeg/rooter.nvim") },
	{ src = gh("smart-splits-nvim/backend-wezterm") },
	{ src = gh("smart-splits-nvim/smart-splits.nvim") },
	--editor
	{ src = gh("stevearc/conform.nvim") },
	{ src = gh("nvim-treesitter/nvim-treesitter") },
	{ src = gh("mks-h/treesitter-autoinstall.nvim") },
	{ src = gh("nvim-mini/mini.pairs") },
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("^1") },
	{ src = gh("lewis6991/gitsigns.nvim") },
	{ src = gh("nvim-mini/mini.diff") },
	{ src = gh("tpope/vim-fugitive") },
	-- LSP
	{ src = gh("neovim/nvim-lspconfig") },
	{ src = gh("mason-org/mason.nvim") },
	{ src = gh("WhoIsSethDaniel/mason-tool-installer.nvim") },
	{ src = gh("AlexandrosAlexiou/kotlin.nvim") },
	{ src = gh("mfussenegger/nvim-dap") },
}

if not is_nixos then
	table.insert(plugins, { src = gh("mason-org/mason.nvim") })
	table.insert(plugins, { src = gh("WhoIsSethDaniel/mason-tool-installer.nvim") })
end

vim.pack.add(plugins)


require("tom.plugins.ui")
require("tom.plugins.neotree")
require("tom.plugins.treesitter")
require("tom.plugins.editor")
require("tom.plugins.lsp")
require("tom.plugins.util")
require("tom.plugins.keymaps")
