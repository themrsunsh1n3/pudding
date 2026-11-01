require("which-key").setup({
	delay = 0,

	icons = {
		mappings = vim.g.have_nerd_font,
	},

	spec = {
		{ "<leader>s", group = "Search", mode = { "n", "x" } },
		{ "<leader>t", group = "Toggle" },
		{ "<leader>h", group = "Git hunk", mode = { "n", "x" } },
		{ "<leader>a", group = "AI", mode = { "n", "x" } },
		{ "<leader>ai", group = "Pi" },
		{ "gr", group = "LSP actions" },
	},
})
