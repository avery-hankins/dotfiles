return {
	-- { "folke/lazydev.nvim", lazy = false },
	{
		"folke/which-key.nvim",
		opts = {
			preset = "modern",
		}
	},
	-- omni cmp and blink?
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/vim-vsnip",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-nvim-lsp",
		}
	},
	{ "challenger-deep-theme/vim", lazy = false },
	{ "folke/neoconf.nvim",        cmd = "Neoconf" }, -- TODO figure out what to do with this?
	{ "neovim/nvim-lspconfig" },
	{ "williamboman/mason.nvim",   config = true },
	{
		"echasnovski/mini.pick", -- should be repo account
		config = function()
			-- Configure mini.pick
			require("mini.pick").setup()
		end,
	},
	{
		"nvim-mini/mini.notify",
		config = function()
			require("mini.notify").setup()
		end,
	},
	{
		'nvim-mini/mini.statusline',
		version = false,
		dependencies = { 'nvim-mini/mini-git', 'nvim-mini/mini.diff' },
		config = function()
			require("mini.git").setup()
			require("mini.diff").setup()
			require("mini.statusline").setup()

			MiniStatusline.setup({
				content = {
					-- Content for active window
					active = function()
						local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
						local git           = MiniStatusline.section_git({ trunc_width = 40 })
						local diff          = MiniStatusline.section_diff({ trunc_width = 75 })
						local diagnostics   = MiniStatusline.section_diagnostics({ trunc_width = 75 })
						local lsp           = MiniStatusline.section_lsp({ trunc_width = 75 })
						local filename      = MiniStatusline.section_filename({ trunc_width = 140 })
						local filetype      = vim.bo.filetype
						local size          = vim.fn.getfsize(vim.fn.expand('%'))
						local size_str
						if size > 1024 then
							size = size / 1024
							if size > 1024 then
								size = size / 1024
								size_str = string.format('%.1fMiB', size)
							else
								size_str = string.format('%.1fKiB', size)
							end
						else
							if size > 0 then
								size_str = string.format('%dB', size)
							else
								size_str = ''
							end
						end
						local icon = require('nvim-web-devicons').get_icon(vim.fn.expand('%:t'), filetype, { default = true }) or ''
						local auggie
						if vim.g.augment_disable_completions then auggie = "󱙻" else auggie = "󱜙" end

						local fileinfo = size > 0 and string.format('%s %s %s %s', icon, filetype, size_str, auggie) or
								string.format('%s %s %s', icon, filetype, auggie)
						-- local fileinfo      = MiniStatusline.section_fileinfo({ trunc_width = 120 })
						local location = MiniStatusline.section_location({ trunc_width = 75 })
						local search   = MiniStatusline.section_searchcount({ trunc_width = 75 })

						return MiniStatusline.combine_groups({
							{ hl = mode_hl,                 strings = { mode } },
							-- { hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics, lsp } },
							{ hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics } }, -- do I need LSP info?
							'%<',                                                            -- Mark general truncate point
							{ hl = 'MiniStatuslineFilename', strings = { filename } },
							'%=',                                                            -- End left alignment
							{ hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
							{ hl = mode_hl,                  strings = { search, location } },
						})
					end
				}
			})
		end,
	},
	{
		"stevearc/oil.nvim",
		config = function()
			require("oil").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = true,
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"tinymist",
				},
			})
		end,
	},
	{
		'chomosuke/typst-preview.nvim',
		lazy = false,
		version = '1.*',
		opts = {},
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			-- configuration comes here
			bigfile = { enabled = false },
			dashboard = { enabled = false },
			explorer = { enabled = false },
			indent = { enabled = false },
			input = { enabled = false },
			picker = { enabled = false },
			notifier = { enabled = false },
			quickfile = { enabled = false },
			scope = { enabled = false },
			scroll = { enabled = false },
			statuscolumn = { enabled = false },
			words = { enabled = false },
			image = {
				enabled = true,
				doc = {
					inline = false,
					float = true,
				}
			},
		},
	},
	{ "tpope/vim-surround" },
	{
		"nvim-treesitter/nvim-treesitter",
		branch = 'master',
		lazy = false,
		build = ":TSUpdate",
		opts = {
			ensure_installed = { "mdx" }
		}
	},
	--[[ {
		'stevearc/aerial.nvim',
		opts = {},
		-- Optional dependencies
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons"
		},
	} ]] --
	{ "nvim-tree/nvim-web-devicons" },
	{
		"hedyhli/outline.nvim",
		lazy = true,
		cmd = { "Outline", "OutlineOpen" },
		keys = {
			{ "<leader>o", "<cmd>Outline!<CR>", desc = "Toggle outline" },
		},
		opts = {
			-- Your setup opts here
		},
	},
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		-- config = function()
		-- 	require("lint").setup()
		-- end,
	},
	{ "xiyaowong/transparent.nvim" },
	{ "prisma/vim-prisma" },
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("nvim-tree").setup {}
		end,
	},
	{ "augmentcode/augment.vim" }
	-- { "sheerun/vim-polyglot" },
	-- prime p99?
}
