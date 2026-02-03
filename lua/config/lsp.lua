-- Mason setup
require("mason").setup()

-- Mason-LSPConfig setup
require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "pyright", "tinymist" },
	automatic_installation = true,
})

-- Common on_attach and capabilities
local on_attach = function(client, bufnr)
	local opts = { buffer = bufnr, silent = true, noremap = true }
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
	vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
end

local capabilities = vim.lsp.protocol.make_client_capabilities()

--- Lua (Neovim) ---
vim.lsp.config["lua_ls"] = {
	cmd = { "lua-language-server" },
	on_attach = on_attach,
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
	on_attach = on_attach,
	capabilities = capabilities,
}

--- Typst ---
vim.lsp.config["tinymist"] = {
	on_attach = on_attach,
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
