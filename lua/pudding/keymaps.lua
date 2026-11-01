local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>", {
	desc = "Clear search highlights",
})

map("t", "<Esc><Esc>", "<C-\\><C-n>", {
	desc = "Exit terminal mode",
})

map("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })

map("n", "<leader>pu", function()
	vim.pack.update()
end, {
	desc = "Update plugins",
})

map("n", "<leader>tsc", function()
	vim.opt_local.spell = not vim.opt_local.spell:get()
end, {
	desc = "Toggle spell checking",
})
