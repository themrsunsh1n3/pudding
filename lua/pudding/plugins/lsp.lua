local group = vim.api.nvim_create_augroup("pudding-lsp", { clear = true })

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = group,
	callback = function(event)
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if not client then
			return
		end

		vim.keymap.set("n", "grD", vim.lsp.buf.declaration, {
			buffer = event.buf,
			desc = "Go to declaration",
		})

		if client:supports_method("textDocument/inlayHint", event.buf) then
			vim.keymap.set("n", "<leader>th", function()
				local filter = { bufnr = event.buf }

				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
			end, {
				buffer = event.buf,
				desc = "Toggle inlay hints",
			})
		end
	end,
})

vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	group = group,
	callback = function(event)
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = event.buf })) do
			if client:supports_method("textDocument/documentHighlight", event.buf) then
				vim.lsp.buf.document_highlight()
				return
			end
		end
	end,
})

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufLeave" }, {
	group = group,
	callback = function(event)
		vim.lsp.util.buf_clear_references(event.buf)
	end,
})

vim.api.nvim_create_autocmd("LspDetach", {
	group = group,
	callback = function(event)
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = event.buf })) do
			if
				client.id ~= event.data.client_id
				and client:supports_method("textDocument/documentHighlight", event.buf)
			then
				return
			end
		end

		vim.lsp.util.buf_clear_references(event.buf)
	end,
})

local servers = require("pudding.plugins.languages")
local managed_servers = {}

for name, config in pairs(servers) do
	vim.lsp.config(name, config)

	if name ~= "nushell" then
		table.insert(managed_servers, name)
	end
end

table.sort(managed_servers)

require("mason-lspconfig").setup({
	ensure_installed = managed_servers,
	automatic_enable = managed_servers,
})

vim.lsp.enable("nushell")
