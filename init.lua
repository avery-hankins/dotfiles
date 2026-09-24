vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = "a"
vim.o.wrap = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.swapfile = true
vim.o.signcolumn = "yes"
vim.o.smartindent = true
vim.o.winborder = "rounded"
vim.o.splitright = true -- keep?
vim.o.splitbelow = true -- ^

-- https://github.com/folke/sidekick.nvim to replace agent panel?

require("config.lazy")

require("transparent").setup({
  extra_groups = {
    "NormalFloat",   -- plugins which have float panel such as Lazy, Mason, LspInfo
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
map('i', '<M-C-S-D-Space>', '<ESC><leader>') -- fix my typos

-- Run/Execute Commands --
map('n', '<leader>rr', ':<C-r>:<CR>', { desc = "Rerun last command" })
map('n', '<leader>rp', ':!uv run "%:p"<CR>', { desc = "Python script (uv)" })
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
map('n', '<leader>cj', ':e /Users/averyhankins/.config/jj/config.toml<CR>', { desc = "jj" })

-- Misc. Commands --
-- map('n', '<leader>o', ':update<CR> :source<CR>')
-- map('n', '<leader>a', ':lua require(\'nvim-tree.api\').tree.toggle(false, true)<CR>', { desc = "Tree Toggle" })
map('n', '<leader>a', ":NvimTreeToggle<CR>", { desc = "Tree Toggle" })
-- map('n', '<leader>z', ':NvimTreeFocus<CR>')
map('n', '<leader>w', ':write<CR>')
map('n', '<leader><leader>', ':write<CR>')
map('n', '<leader>q', ':NvimTreeClose<CR>:quit<CR>') -- TODO fancier on BufDelete function
map('n', '<leader>Q', ':quit!<CR>')
map('n', '<leader>s', ':e #<CR>', { desc = "go back" })

map({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>', { desc = "Clipboard yank" })
map({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>', { desc = "Clipbard delete" })
-- map({ 'n', 'v', 'x' }, '<leader>p', '"+p<CR>', { desc = "Clipbard paste" })

map({ 'n', 'v', 'x' }, "<leader>p", function()
  local success = pcall(vim.cmd, 'normal! "+p')
  if not success then
    require("img-clip").paste_image()
  end
end, { desc = "Clipboard paste" })

map('n', '<leader>f', ":Pick files<CR>")
map('n', '<leader>e', ":Oil<CR>")

map('n', '<leader>mf', vim.lsp.buf.format, { desc = "LSP Format" })
map('n', '<leader>mh', ":nohlsearch<CR>", { desc = "Clear search highlighting" })

-- Enable surrounding with dollar signs for LaTeX and Typst.
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "typst", "tex", "plaintex" },
  callback = function()
    -- $ = 36 in ASCII
    vim.b.surround_36 = "$\r$"
    -- % = 37 in ASCII
    vim.b.surround_37 = "$ \r $"
  end
})

vim.diagnostic.config({ virtual_text = true })

-- Diagnostics navigation --
map('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Next diagnostic" })
map('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Prev diagnostic" })
map('n', '<leader>x', vim.diagnostic.open_float, { desc = "Line diagnostics" })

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

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})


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
    -- vim.cmd("lua require('nvim-tree.api').tree.toggle(false, true)")

    if vim.api.nvim_buf_get_name(0) == "" then
      vim.cmd("NvimTreeFocus")
    end
  end,
})

--- agentpicker ---
-- TODO multiple agents at once

-- Function to check if a buffer is valid and loaded
local function buf_is_valid(buf)
  return buf and vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_is_loaded(buf)
end

-- Function to check if a window is valid
local function win_is_valid(win)
  return win and vim.api.nvim_win_is_valid(win)
end

-- General toggle buffer function
local function toggle_buf(buf_var, win_var, create_fn)
  -- Case b: Window exists and is open - close it
  if win_is_valid(win_var) then
    vim.api.nvim_win_close(win_var, true)
    return nil, nil
  end

  -- Case c: Buffer exists but window is closed - restore it
  if buf_is_valid(buf_var) then
    create_fn(buf_var)
    local new_win = vim.api.nvim_get_current_win()
    vim.api.nvim_win_set_buf(new_win, buf_var)
    vim.api.nvim_feedkeys("a", "n", true) -- go back into term mode
    return buf_var, new_win
  end

  -- Case a: Nothing exists - create new
  local new_buf, new_win = create_fn(nil)

  -- Optional: set buffer-local options
  vim.bo[new_buf].buflisted = false

  -- Optional: auto-cleanup when buffer is deleted
  vim.api.nvim_create_autocmd("BufDelete", {
    buffer = new_buf,
    once = true,
    callback = function()
      buf_var = nil
      win_var = nil
    end
  })

  return new_buf, new_win
end

local terminal_buf = nil
local terminal_win = nil

local function toggle_terminal()
  local new_buf, new_win = toggle_buf(terminal_buf, terminal_win, function(existing_buf)
    if existing_buf then
      vim.cmd('15 split')
      return existing_buf, nil
    else
      vim.cmd('15 split')
      vim.cmd('term')
      vim.api.nvim_feedkeys("a", "n", true)
      local buf = vim.api.nvim_get_current_buf()
      local win = vim.api.nvim_get_current_win()
      return buf, win
    end
  end)

  if new_buf then
    terminal_buf = new_buf
    terminal_win = new_win
  end
end

local terminal2_buf = nil
local terminal2_win = nil

local function toggle_terminal_vert()
  local new_buf, new_win = toggle_buf(terminal2_buf, terminal2_win, function(existing_buf)
    if existing_buf then
      vim.cmd('30 vsplit')
      return existing_buf, nil
    else
      vim.cmd('30 vsplit')
      vim.cmd('term')
      vim.api.nvim_feedkeys("a", "n", true)
      local buf = vim.api.nvim_get_current_buf()
      local win = vim.api.nvim_get_current_win()
      return buf, win
    end
  end)

  if new_buf then
    terminal2_buf = new_buf
    terminal2_win = new_win
  end
end

map('n', '<leader>tt', toggle_terminal, { desc = "Toggle Terminal" })
map('n', '<leader>ty', toggle_terminal_vert, { desc = "Toggle Terminal (Vertical)" })

local agentpicker_buf = nil
local agentpicker_win = nil

local function toggle_agentpicker()
  local new_buf, new_win = toggle_buf(agentpicker_buf, agentpicker_win, function(existing_buf)
    if existing_buf then
      vim.cmd('vertical botright split')
      return existing_buf, nil
    else
      vim.cmd('vertical botright split')
      vim.cmd('term')
      vim.api.nvim_feedkeys("aagentpicker && exit\n", "n", true)
      local buf = vim.api.nvim_get_current_buf()
      local win = vim.api.nvim_get_current_win()
      return buf, win
    end
  end)

  if new_buf then
    agentpicker_buf = new_buf
    agentpicker_win = new_win
  end
end

vim.keymap.set('n', '<leader>ta', toggle_agentpicker, { desc = 'Toggle agent' })
vim.keymap.set('n', '<leader>tc', toggle_agentpicker, { desc = 'Toggle agent' })
