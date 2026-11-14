require("which-key").setup({
	delay = 0,

	icons = {
		mappings = vim.g.have_nerd_font,
	},

	spec = {
		{ "<leader>s", group = "Search", mode = { "n", "x" } },
		{ "<leader>t", group = "Toggle" },
		{ "gr", group = "LSP actions" },
	},
})
