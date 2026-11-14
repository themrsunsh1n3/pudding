local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettier" },
		html = { "prettier" },
		css = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		yaml = { "prettier" },
		toml = { "tombi" },
		rust = { "rustfmt" },
		zig = { "zigfmt" },
		python = { "ruff_format" },
		c = { "clang-format" },
		cpp = { "clang-format" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		fish = { "fish_indent" },
		markdown = { "prettier" },
	},

	default_format_opts = {
		lsp_format = "fallback",
	},

	format_on_save = {
		timeout_ms = 3000,
	},
})

vim.keymap.set({ "n", "x" }, "<leader>f", function()
	conform.format({
		async = true,
	})
end, {
	desc = "Format buffer or selection",
})
