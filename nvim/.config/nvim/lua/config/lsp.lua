-- Mason setup
require("mason").setup()

-- Mason-LSPConfig setup
require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "pyright", "tinymist" },
	automatic_installation = true,
})

-- Keymaps for any attached LSP client
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local opts = { buffer = args.buf, silent = true, noremap = true }
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
	end,
})

local capabilities = vim.lsp.protocol.make_client_capabilities()

--- Lua (Neovim) ---
vim.lsp.config["lua_ls"] = {
	cmd = { "lua-language-server" },
	capabilities = capabilities,
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim" } },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
			telemetry = { enable = false },
		},
	},
}

--- Python ---
vim.lsp.config["pyright"] = {
	capabilities = capabilities,
}

--- Typst ---
vim.lsp.config["tinymist"] = {
	capabilities = capabilities,
	settings = {
		exportPdf = "onSave", -- optional tinymist setting
		formatterMode = "typstyle",
	},
}

--- Enable all installed servers ---
for _, server in ipairs(require("mason-lspconfig").get_installed_servers()) do
	vim.lsp.enable(server)
end
