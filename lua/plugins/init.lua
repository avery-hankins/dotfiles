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
	{ "challenger-deep-theme/vim",    lazy = false },
	{ "zenbones-theme/zenbones.nvim", lazy = false, dependencies = "rktjmp/lush.nvim" },
	{
		"f-person/auto-dark-mode.nvim",
		opts = {
			set_dark_mode = function()
				vim.api.nvim_set_option_value("background", "dark", {})
				vim.cmd("colorscheme challenger_deep")
				vim.api.nvim_set_hl(0, "SnacksImageMath", { fg = "#CA91E1" })
			end,
			set_light_mode = function()
				vim.api.nvim_set_option_value("background", "light", {})
				vim.cmd("colorscheme zenbones")
				vim.g.zenbones = { lightness = 'bright' }
				vim.api.nvim_set_hl(0, "SnacksImageMath", { fg = "#000000" })
			end,
			update_interval = 3000,
			fallback = "dark"
		}
	},
	{ "neovim/nvim-lspconfig" },
	{ "williamboman/mason.nvim", config = true },
	{
		"nvim-mini/mini.pick", -- should be repo account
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
	{ "augmentcode/augment.vim" },
	{
		"ThePrimeagen/99",
		config = function()
			local _99 = require("99")

			-- For logging that is to a file if you wish to trace through requests
			-- for reporting bugs, i would not rely on this, but instead the provided
			-- logging mechanisms within 99.  This is for more debugging purposes
			local cwd = vim.uv.cwd()
			local basename = vim.fs.basename(cwd)
			_99.setup({
				-- provider = _99.ClaudeCodeProvider,  -- default: OpenCodeProvider
				provider = _99.Providers.ClaudeCodeProvider,
				logger = {
					level = _99.DEBUG,
					path = "/tmp/" .. basename .. ".99.debug",
					print_on_error = true,
				},

				--- Completions: #rules and @files in the prompt buffer
				completion = {
					-- I am going to disable these until i understand the
					-- problem better.  Inside of cursor rules there is also
					-- application rules, which means i need to apply these
					-- differently
					-- cursor_rules = "<custom path to cursor rules>"

					--- A list of folders where you have your own SKILL.md
					--- Expected format:
					--- /path/to/dir/<skill_name>/SKILL.md
					---
					--- Example:
					--- Input Path:
					--- "scratch/custom_rules/"
					---
					--- Output Rules:
					--- {path = "scratch/custom_rules/vim/SKILL.md", name = "vim"},
					--- ... the other rules in that dir ...
					---
					custom_rules = {
						"scratch/custom_rules/",
					},

					--- Configure @file completion (all fields optional, sensible defaults)
					files = {
						-- enabled = true,
						-- max_file_size = 102400,     -- bytes, skip files larger than this
						-- max_files = 5000,            -- cap on total discovered files
						-- exclude = { ".env", ".env.*", "node_modules", ".git", ... },
					},

					--- What autocomplete do you use.  We currently only
					--- support cmp right now
					source = "cmp",
				},

				--- WARNING: if you change cwd then this is likely broken
				--- ill likely fix this in a later change
				---
				--- md_files is a list of files to look for and auto add based on the location
				--- of the originating request.  That means if you are at /foo/bar/baz.lua
				--- the system will automagically look for:
				--- /foo/bar/AGENT.md
				--- /foo/AGENT.md
				--- assuming that /foo is project root (based on cwd)
				md_files = {
					"AGENT.md",
					"CLAUDE.md",
				},
			})

			-- take extra note that i have visual selection only in v mode
			-- technically whatever your last visual selection is, will be used
			-- so i have this set to visual mode so i dont screw up and use an
			-- old visual selection
			--
			-- likely ill add a mode check and assert on required visual mode
			-- so just prepare for it now
			vim.keymap.set("v", "<leader>9v", function()
				_99.visual()
			end, { desc = "99: Visual selection" })

			--- if you have a request you dont want to make any changes, just cancel it
			vim.keymap.set("v", "<leader>9s", function()
				_99.stop_all_requests()
			end, { desc = "99: Stop all requests" })
		end,
	},
	-- { "sheerun/vim-polyglot" },
}
