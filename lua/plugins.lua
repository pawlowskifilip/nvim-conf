-- gitsigns
vim.pack.add({
	"https://github.com/lewis6991/gitsigns.nvim",
})
require("gitsigns").setup({ signcolumn = false })

-- lualine
vim.pack.add({
	"https://github.com/nvim-lualine/lualine.nvim",
})
require("lualine").setup({})

-- mason
vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
})
require("mason").setup({})

-- blink.cmp
vim.pack.add({
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
})
require("blink.cmp").setup({
	fuzzy = { implementation = "prefer_rust_with_warning" },
	signature = { enabled = true },
	keymap = {
		preset = "default",
		["<C-x>"] = { "show", "show_documentation", "hide_documentation" },
		["<C-b>"] = { "scroll_documentation_down", "fallback" },
		["<C-f>"] = { "scroll_documentation_up", "fallback" },
	},

	appearance = {
		use_nvim_cmp_as_default = true,
		nerd_font_variant = "normal",
	},

	completion = {
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 200,
		},
	},

	cmdline = {
		keymap = {
			preset = "inherit",
			["<CR>"] = { "accept_and_enter", "fallback" },
		},
	},

	sources = { default = { "lsp" } },
})

-- mini.icons
vim.pack.add({
	"https://github.com/nvim-mini/mini.nvim",
})
require("mini.icons").setup({})

-- oil
vim.pack.add({
	"https://github.com/stevearc/oil.nvim",
})

require("oil").setup({
	default_file_explorer = true,
	view_options = {
		show_hidden = true,
	},
})
-- colorscheme
vim.pack.add({
	"https://github.com/aktersnurra/no-clown-fiesta.nvim",
})
require("no-clown-fiesta").setup({
	theme = "dark", -- supported themes are: dark, dim, light
	transparent = false, -- Enable this to disable the bg color
})

-- fuzzyfinder fzf
vim.pack.add({
	{ src = "https://github.com/ibhagwan/fzf-lua" },
})

local actions = require("fzf-lua.actions")
require("fzf-lua").setup({
	winopts = { backdrop = 85 },
	keymap = {
		builtin = {
			["<C-f>"] = "preview-page-down",
			["<C-b>"] = "preview-page-up",
			["<C-x>"] = "toggle-preview",
		},
		fzf = {
			-- ["ctrl-a"] = "toggle-all",
			["ctrl-t"] = "first",
			["ctrl-g"] = "last",
			["ctrl-d"] = "half-page-down",
			["ctrl-u"] = "half-page-up",
		},
	},
	actions = {
		files = {
			--         ["ctrl-q"] = actions.file_sel_to_qf,
			--         ["ctrl-n"] = actions.toggle_ignore,
			-- ["ctrl-h"] = actions.toggle_hidden,
			["enter"] = actions.file_edit_or_qf,
		},
	},
})

-- formatter
vim.pack.add({
	"https://github.com/stevearc/conform.nvim",
})
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff_format" },
		rust = { "rustfmt" },
		go = { "gofmt" },
	},
	format_on_save = {
		timeout_ms = 500,
		-- lsp_fallback = true, -- jeśli brak formattera, użyj LSP
	},
})

-- Find and replace
vim.pack.add({
	"https://github.com/MagicDuck/grug-far.nvim",
})
require("grug-far").setup({
	-- options, see Configuration section below
	-- there are no required options atm
})
-- lspinfo
vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })
