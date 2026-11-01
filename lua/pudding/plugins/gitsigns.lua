require("gitsigns").setup({
	signs = {
		delete = { text = "_" },
		topdelete = { text = "‾" },
	},

	signs_staged = {
		delete = { text = "_" },
		topdelete = { text = "‾" },
	},

	current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
})
