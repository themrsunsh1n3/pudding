require("mason").setup({})

require("mason-tool-installer").setup({
	ensure_installed = {
		"stylua",
		"luacheck",
		"prettier",
		"clang-format",
		"shfmt",
		"shellcheck",
		"markdownlint-cli2",
	},

	run_on_start = true,
	auto_update = false,
})
