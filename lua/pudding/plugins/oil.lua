require("oil").setup({
	columns = {
		"icon",
		"size",
	},

	view_options = {
		show_hidden = true,
	},
})

vim.keymap.set("n", "-", "<cmd>Oil<CR>", {
	desc = "Open parent directory",
})
