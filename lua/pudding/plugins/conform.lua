local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		html = { "prettier" },
		css = { "prettier" },
		scss = { "prettier" },
		less = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		yaml = { "prettier" },
		toml = { "tombi" },
		typst = { "typstyle" },
		cs = { "csharpier" },
		rust = { "rustfmt" },
		zig = { "zigfmt" },
		python = { "ruff_format" },
		c = { "clang-format" },
		cpp = { "clang-format" },
		elixir = { "mix" },
		eelixir = { "mix" },
		heex = { "mix" },
		java = { lsp_format = "prefer" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		fish = { "fish_indent" },
		nu = { "nufmt" },
		nix = { "alejandra" },
		just = { "just" },
		kotlin = { "ktfmt" },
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
