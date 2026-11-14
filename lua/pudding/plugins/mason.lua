require("mason").setup({})

require("mason-tool-installer").setup({
	ensure_installed = {
		"stylua",
		"luacheck",
		"prettier",
		"clang-format",
		"shfmt",
		"shellcheck",
		"htmlhint",
		"stylelint",
		"yamllint",
		"markdownlint-cli2",
		"oxlint",
	},

	run_on_start = true,
	auto_update = false,
})
