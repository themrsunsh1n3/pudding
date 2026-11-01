require("pi").setup({
	context = {
		diagnostics = {
			enabled = true,
		},
	},
})

local map = vim.keymap.set

map("n", "<leader>aia", "<cmd>PiAsk<CR>", {
	desc = "Ask Pi",
})

map("n", "<leader>aic", "<cmd>PiCancel<CR>", {
	desc = "Cancel Pi request",
})
