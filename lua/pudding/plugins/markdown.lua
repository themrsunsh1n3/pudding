require("render-markdown").setup({})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("pudding-markdown", { clear = true }),
	pattern = "markdown",
	callback = function(event)
		vim.treesitter.start(event.buf)
	end,
})

vim.keymap.set("n", "<leader>tm", "<cmd>RenderMarkdown buf_toggle<CR>", {
	desc = "Toggle Markdown rendering",
})
