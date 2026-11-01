require("mason").setup({})

require("mason-tool-installer").setup({
	ensure_installed = {
		"stylua",
		"luacheck",
		"prettier",
		"typstyle",
		"csharpier",
		"clang-format",
		"shfmt",
		"shellcheck",
		"alejandra",
		"ktfmt",
		"htmlhint",
		"stylelint",
		"yamllint",
		"markdownlint-cli2",
		"statix",
		"checkstyle",
		"detekt",
		"oxlint",
	},

	run_on_start = true,
	auto_update = false,
})
