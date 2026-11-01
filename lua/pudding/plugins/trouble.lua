require("trouble").setup({})

vim.keymap.set("n", "<leader>td", "<cmd>Trouble diagnostics toggle<CR>", {
	desc = "Toggle diagnostics list",
})
