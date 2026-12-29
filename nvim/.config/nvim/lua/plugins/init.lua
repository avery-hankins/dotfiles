return {
	-- { "folke/lazydev.nvim", lazy = false },
	{
		"folke/which-key.nvim",
		opts = {
			preset = "modern",
		}
	},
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
		"nvim-mini/mini.pick",
		opts = {},
	},
	{
		"nvim-mini/mini.notify",
		opts = {},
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
						local ai = ''
						local neocodeium = package.loaded['neocodeium']
						if neocodeium then
							ai = neocodeium.get_status() == 0 and '󱜙' or '󱙻'
						end

						local fileinfo = size > 0 and string.format('%s %s %s %s', icon, filetype, size_str, ai) or
								string.format('%s %s %s', icon, filetype, ai)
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
		"stevearc/oil.nvim", opts = {},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		lazy = true,
		opts = { ensure_installed = { "lua_ls", "tinymist" } },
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
	-- TODO switch to copilot.lua later via GitHub Education
	{
		"monkoose/neocodeium",
		event = "VeryLazy",
		config = function()
			local neocodeium = require("neocodeium")
			neocodeium.setup({
				-- Server starts lazily on first opt-in
				enabled = false,
				-- Buffers are opt-in: everything stays off until opt-in
				filter = function() return false end,
				-- 0 = never send other open buffers as request context.
				-- Raise (plugin default 10000) to trade privacy for
				-- cross-file completions.
				max_lines = 0,
			})
			local cmds = require("neocodeium.commands")

			-- Files opted in this session, re-applied on reopen
			local enabled_paths = {}
			vim.keymap.set("n", "<leader>ma", function()
				local path = vim.api.nvim_buf_get_name(0)
				if vim.b.neocodeium_enabled then
					cmds.disable_buffer()
					enabled_paths[path] = nil
				else
					cmds.enable() -- starts server on first use
					cmds.enable_buffer()
					enabled_paths[path] = true
				end
				vim.cmd.redrawstatus()
			end, { desc = "Toggle NeoCodeium completions (buffer)" })

			vim.api.nvim_create_autocmd("BufReadPost", {
				callback = function(args)
					if enabled_paths[vim.api.nvim_buf_get_name(args.buf)] then
						vim.b[args.buf].neocodeium_enabled = true
					end
				end,
			})

			vim.keymap.set("i", "<Tab>", function()
				if neocodeium.visible() then
					neocodeium.accept()
					return ""
				end
				return "<Tab>"
			end, { expr = true, silent = true })
			vim.keymap.set("i", "<A-]>", neocodeium.cycle_or_complete)
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		branch = 'main',
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({ "markdown", "markdown_inline", "typst", "lua", "python" })
			vim.treesitter.language.register("markdown", "mdx")
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					pcall(vim.treesitter.start, args.buf)
				end,
			})
		end,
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
		opts = {},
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
		opts = {},
	},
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
				model = "sonnet",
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
	{
		"andweeb/presence.nvim",                            -- consider https://github.com/vyfor/cord.nvim ???
		opts = {
			auto_update         = true,                       -- Update activity based on autocmd events (if `false`, map or manually execute `:lua package.loaded.presence:update()`)
			neovim_image_text   = "Eat your heart out VSCoders", -- Text displayed when hovered over the Neovim image
			-- neovim_image_text   = "The One True Text Editor", -- Text displayed when hovered over the Neovim image
			main_image          = "neovim",                   -- Main image display (either "neovim" or "file")
			client_id           = "793271441293967371",       -- Use your own Discord application client id (not recommended)
			log_level           = nil,                        -- Log messages at or above this level (one of the following: "debug", "info", "warn", "error")
			debounce_timeout    = 10,                         -- Number of seconds to debounce events (or calls to `:lua package.loaded.presence:update(<filename>, true)`)
			enable_line_number  = false,                      -- Displays the current line number instead of the current project
			blacklist           = {},                         -- A list of strings or Lua patterns that disable Rich Presence if the current file name, path, or workspace matches
			buttons             = true,                       -- Configure Rich Presence button(s), either a boolean to enable/disable, a static table (`{{ label = "<label>", url = "<url>" }, ...}`, or a function(buffer: string, repo_url: string|nil): table)
			file_assets         = {},                         -- Custom file asset definitions keyed by file names and extensions (see default config at `lua/presence/file_assets.lua` for reference)
			show_time           = true,                       -- Show the timer

			-- Rich Presence text options
			editing_text        = function(buffer)
				local filename = buffer and vim.fn.fnamemodify(buffer, ":t")
				return filename == "notes.typ" and "Taking notes" or "The answer is coding in the wind"
			end, -- Format string rendered when an editable file is loaded in the buffer (either string or function(filename: string): string)
			workspace_text      = function(project_name, buffer)
				local filename = buffer and vim.fn.fnamemodify(buffer, ":t")
				return filename == "notes.typ" and "In class" or "The lines they are a changin'"
			end,
			file_explorer_text  = "Browsing stuff",  -- Format string rendered when browsing a file explorer (either string or function(file_explorer_name: string): string)
			git_commit_text     = "Committing changes", -- Format string rendered when committing changes in git (either string or function(filename: string): string)
			plugin_manager_text = "Managing plugins", -- Format string rendered when managing plugins (either string or function(plugin_manager_name: string): string)
			reading_text        = "Reading stuff",   -- Format string rendered when a read-only or unmodifiable file is loaded in the buffer (either string or function(filename: string): string)
			-- workspace_text      = "Working on stuff", -- Format string rendered when in a git repository (either string or function(project_name: string|nil, filename: string): string)
			line_number_text    = "Line %s out of %s", -- Format string rendered when `enable_line_number` is set to true (either string or function(line_number: number, line_count: number): string)
		}
	},
	{ "sindrets/diffview.nvim" },
	{ "HakonHarnes/img-clip.nvim" },
	-- { "sheerun/vim-polyglot" },
}
