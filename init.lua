vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = "a"
vim.o.wrap = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.swapfile = true
vim.o.signcolumn = "yes"
vim.o.smartindent = true
vim.o.winborder = "rounded"
vim.o.splitright = true -- keep?
vim.o.splitbelow = true -- ^

-- TODO: autofill surrounders, typing one $ does both
-- TODO: typst shortuct for mat(delim: "[")
-- TODO: git dotfiles

-- TODO: try out: opencode, droid, auggie, codex (can I even get this?)
-- TODO: configure Claude code more fully

vim.g.augment_workspace_folders = { '~/Documents/random_programs/pvc_lastfm', '~/Documents/BoilerMap' }

require("config.lazy")
vim.cmd("colorscheme challenger_deep")
require("transparent").setup({
	extra_groups = {
		"NormalFloat", -- plugins which have float panel such as Lazy, Mason, LspInfo
		"NvimTreeNormal" -- NvimTree
	},
})
vim.cmd("TransparentEnable")
require("config.lsp")

local wk = require("which-key")
local map = vim.keymap.set

vim.g.mapleader = " "
wk.add({
	{ "<leader>r", group = "Run/Execute" }, -- group
	{ "<leader>c", group = "Goto Config" },
	{ "<leader>t", group = "Terminal" },
	{ "<leader>m", group = "Make" } -- better name?
})

map('t', '<ESC>', '<C-\\><C-N>', { desc = "Escape terminal" })

-- Run/Execute Commands --
map('n', '<leader>rr', ':<C-r>:<CR>', { desc = "Rerun last command" })
map('n', '<leader>rp', ':!uv run %:p<CR>', { desc = "Python script (uv)" })
map('n', '<leader>rb',
	':30 vsplit<CR>:split<CR>:terminal<CR>acd ~/Documents/BoilerMap/src/frontend && npm start<CR><C-\\><C-N><C-w>k:terminal<CR>acd ~/Documents/BoilerMap/src/backend && npm start<CR><C-\\><C-N><C-w>h',
	{ desc = "BoilerMap" })
map('n', '<leader>rn',
	':30 vsplit<CR>:split<CR>:terminal<CR>acd ~/Documents/BoilerMap-avery/src/frontend && npm start<CR><C-\\><C-N><C-w>k:terminal<CR>acd ~/Documents/BoilerMap-avery/src/backend && npm start<CR><C-\\><C-N><C-w>h',
	{ desc = "BoilerMap-avery" })
map('n', '<leader>rt', ':TypstPreview<CR>', { desc = "Start typst preview" })
map('n', '<leader>rct', ':!typst c %:p<CR>', { desc = "Compile typst (pdf)" })
map('n', '<leader>rcc', ':!cargo run<CR>', { desc = "Run project (rust)" })

-- Navigation Commands --
map('n', '<leader>h', '<C-w>h', { desc = "Move Left" })
map('n', '<leader>j', '<C-w>j', { desc = "Move Down" })
map('n', '<leader>k', '<C-w>k', { desc = "Move Up" })
map('n', '<leader>l', '<C-w>l', { desc = "Move Right" })

-- Term. stuff --

-- Config Commands --
-- TODO replace with better dotfiles support?
-- -- TODO highlight TODO automatically?
map('n', '<leader>cc', ':e /Users/averyhankins/.config/nvim/init.lua<CR>', { desc = "Neovim" })
map('n', '<leader>cd', ':e oil:///Users/averyhankins/.config/nvim<CR>', { desc = "Neovim root dir" })
map('n', '<leader>cp', ':e /Users/averyhankins/.config/nvim/lua/plugins/init.lua<CR>', { desc = "Nvim Plugins" })
map('n', '<leader>cf', ':e /Users/averyhankins/.config/fish/config.fish<CR>', { desc = "fish" })
map('n', '<leader>cg', ':e /Users/averyhankins/.config/ghostty/config<CR>', { desc = "Ghostty" })
map('n', '<leader>ce', ':e /Users/averyhankins/.config/eutils/preferences.json<CR>', { desc = "Ghostty" })

-- Misc. Commands --
-- map('n', '<leader>o', ':update<CR> :source<CR>')
map('n', '<leader>a', ':lua require(\'nvim-tree.api\').tree.toggle(false, true)<CR>', { desc = "Tree Toggle" })
-- map('n', '<leader>z', ':NvimTreeFocus<CR>')
map('n', '<leader>w', ':write<CR>')
map('n', '<leader>q', ':NvimTreeClose<CR>:quit<CR>')
map('n', '<leader>Q', ':quit!<CR>')
map('n', '<leader>s', ':e #<CR>')

map({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>', { desc = "Clipboard yank" })
map({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>', { desc = "Clipbard delete" })
map({ 'n', 'v', 'x' }, '<leader>p', '"+p<CR>', { desc = "Clipbard paste" })

map('n', '<leader>f', ":Pick files<CR>")
map('n', '<leader>e', ":Oil<CR>")

map('n', '<leader>mf', vim.lsp.buf.format, { desc = "LSP Format" })
map('n', '<leader>mh', ":nohlsearch<CR>", { desc = "Clear search highlighting" })
map('n', '<leader>ma', function() vim.g.augment_disable_completions = not vim.g.augment_disable_completions end,
	{ desc = "Toggle Augment completions" })

-- Enable surrounding with dollar signs for LaTeX and Typst.
-- Uses surround.vim. See ":h surround.txt" for details.
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "typst", "tex", "plaintex" },
	callback = function()
		-- $ = 36 in ASCII
		vim.b.surround_36 = "$\r$"
		-- % = 37 in ASCII
		vim.b.surround_37 = "$ \r $"
		vim.g.augment_disable_completions = true
	end
})

vim.diagnostic.config({ virtual_text = true })

--[[require("aerial").setup({
  -- optionally use on_attach to set keymaps when aerial has attached to a buffer
  on_attach = function(bufnr)
    -- Jump forwards/backwards with '{' and '}'
    vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", { buffer = bufnr })
    vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", { buffer = bufnr })
  end,
})
-- You probably also want to set a keymap to toggle aerial
vim.keymap.set("n", "<leader>a", "<cmd>AerialToggle!<CR>")]] --

-- auto complete
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client:supports_method('textDocument/completion') then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})
vim.cmd("set completeopt+=noselect")
-- TODO set up keybinds with this ^

-- boink cmp, blink? -- "oneliner" from video
-- dev icons?
-- inline / toggleable / hoverable errors?

--- Linters ---
-- require("lint").linters_by_ft = {

local lint = require("lint")

lint.linters_by_ft = {
	javascript = { "eslint_d" },
	javascriptreact = { "eslint_d" },
	typescript = { "eslint_d" },
	python = { "ruff" },
}

-- Optionally trigger linting on save
vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
	callback = function()
		lint.try_lint()
	end,
})

vim.api.nvim_create_user_command("Lint", function()
	require("lint").try_lint()
end, {})

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		-- vim.cmd("NvimTreeOpen")
		vim.cmd("lua require('nvim-tree.api').tree.toggle(false, true)")

		if vim.api.nvim_buf_get_name(0) == "" then
			vim.cmd("NvimTreeFocus")
		end
	end,
})

--- agentpicker ---
-- TODO multiple agents at once

-- Store the buffer and window IDs
local agentpicker_buf = nil
local agentpicker_win = nil

-- Function to check if a buffer is valid and loaded
local function buf_is_valid(buf)
	return buf and vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_is_loaded(buf)
end

-- Function to check if a window is valid
local function win_is_valid(win)
	return win and vim.api.nvim_win_is_valid(win)
end

-- Toggle function
local function toggle_terminal()
	-- Case b: Window exists and is open - close it
	if win_is_valid(terminal_win) then
		vim.api.nvim_win_close(terminal_win, true)
		terminal_win = nil
		return
	end

	-- Case c: Buffer exists but window is closed - restore it
	if buf_is_valid(terminal_buf) then
		-- Open the buffer in a split (adjust this to your preferred layout)
		vim.cmd('15 split')
		terminal_win = vim.api.nvim_get_current_win()
		vim.api.nvim_win_set_buf(terminal_win, terminal_buf)
		vim.api.nvim_feedkeys("a", "n", true) -- go back into term mode
		return
	end

	-- Case a: Nothing exists - create new terminal
	vim.cmd('15 split')
	vim.cmd('term')
	vim.api.nvim_feedkeys("a", "n", true)
	terminal_buf = vim.api.nvim_get_current_buf()
	terminal_win = vim.api.nvim_get_current_win()

	-- Optional: set buffer-local options
	vim.bo[terminal_buf].buflisted = false

	-- Optional: auto-cleanup when buffer is deleted
	vim.api.nvim_create_autocmd("BufDelete", {
		buffer = terminal_buf,
		once = true,
		callback = function()
			terminal_buf = nil
			terminal_win = nil
		end
	})
end

map('n', '<leader>tt', toggle_terminal, { desc = "Toggle Terminal" })

-- Toggle function
local function toggle_agentpicker()
	-- Case b: Window exists and is open - close it
	if win_is_valid(agentpicker_win) then
		vim.api.nvim_win_close(agentpicker_win, true)
		agentpicker_win = nil
		return
	end

	-- Case c: Buffer exists but window is closed - restore it
	if buf_is_valid(agentpicker_buf) then
		-- Open the buffer in a split (adjust this to your preferred layout)
		vim.cmd('vertical botright split')
		agentpicker_win = vim.api.nvim_get_current_win()
		vim.api.nvim_win_set_buf(agentpicker_win, agentpicker_buf)
		vim.api.nvim_feedkeys("a", "n", true) -- go back into term mode
		return
	end

	-- Case a: Nothing exists - create new terminal
	vim.cmd('vertical botright split')
	vim.cmd('term')
	vim.api.nvim_feedkeys("aagentpicker && exit\n", "n", true)
	agentpicker_buf = vim.api.nvim_get_current_buf()
	agentpicker_win = vim.api.nvim_get_current_win()

	-- Optional: set buffer-local options
	vim.bo[agentpicker_buf].buflisted = false

	-- Optional: auto-cleanup when buffer is deleted
	vim.api.nvim_create_autocmd("BufDelete", {
		buffer = agentpicker_buf,
		once = true,
		callback = function()
			agentpicker_buf = nil
			agentpicker_win = nil
		end
	})
end

-- Set up the keybinding
vim.keymap.set('n', '<leader>ta', toggle_agentpicker, { desc = 'Toggle agent' })
vim.keymap.set('n', '<leader>tc', toggle_agentpicker, { desc = 'Toggle agent' })
