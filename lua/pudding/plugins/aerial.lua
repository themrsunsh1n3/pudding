vim.pack.add({
	"https://github.com/stevearc/aerial.nvim",
})

require("aerial").setup({

	layout = {
		default_direction = "left",
	},

	on_attach = function(bufnr)
		vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", { buffer = bufnr })
		vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", { buffer = bufnr })
	end,
})

vim.keymap.set("n", "<leader>ta", "<cmd>AerialToggle!<CR>", {
	desc = "Toggle Aerial",
})
