require("flow").setup({})

local function theme(name, colorscheme, background, extra)
	return {
		name = name,
		colorscheme = colorscheme,
		before = string.format("vim.o.background = %q\n%s", background or "dark", extra or ""),
	}
end

local themery = require("themery")

themery.setup({
	livePreview = true,

	themes = {
		theme("Kanagawa Dragon", "kanagawa-dragon"),
		theme("Kanagawa Wave", "kanagawa-wave"),
		theme("Kanagawa Lotus", "kanagawa-lotus", "light"),

		theme("Gruvbox Dark", "gruvbox"),
		theme("Gruvbox Light", "gruvbox", "light"),

		theme("Ayu Dark", "ayu", "dark", [[vim.g.ayucolor = "dark"]]),
		theme("Ayu Mirage", "ayu", "dark", [[vim.g.ayucolor = "mirage"]]),
		theme("Ayu Light", "ayu", "light", [[vim.g.ayucolor = "light"]]),

		theme("Mellow", "mellow"),

		theme("Ember", "ember"),
		theme("Ember Soft", "ember-soft"),
		theme("Ember Light", "ember-light", "light"),
		theme("Ember Lighter", "ember-lighter", "light"),

		theme("Melange Dark", "melange"),
		theme("Melange Light", "melange", "light"),

		theme("One Dark", "onedark", "dark", [[require("pudding.plugins.colorschemes.onedark")()]]),
		theme("One Dark Pro", "onedark", "dark", [[require("pudding.plugins.colorschemes.onedarkpro")()]]),

		theme("TokyoNight Night", "tokyonight-night"),
		theme("TokyoNight Storm", "tokyonight-storm"),
		theme("TokyoNight Moon", "tokyonight-moon"),
		theme("TokyoNight Day", "tokyonight-day", "light"),

		theme("Rose Pine", "rose-pine-main"),
		theme("Rose Pine Moon", "rose-pine-moon"),
		theme("Rose Pine Dawn", "rose-pine-dawn", "light"),

		theme("VSCode Dark", "vscode"),
		theme("VSCode Light", "vscode", "light"),

		theme("Vesper", "vesper"),
		theme("Miasma", "miasma"),

		theme("Mellifluous Dark", "mellifluous"),
		theme("Mellifluous Light", "mellifluous", "light"),

		theme("Flow", "flow"),
		theme("Flow Mono", "flow-mono"),

		theme("Bluloco Dark", "bluloco-dark"),
		theme("Bluloco Light", "bluloco-light", "light"),

		theme("TokyoDark", "tokyodark"),
		theme("Moonfly", "moonfly"),

		theme("Ashen", "ashen"),
		theme("Vague", "vague"),
		theme("Cyberdream", "cyberdream"),
		theme("Zenbones", "zenbones"),
	},
})

if not themery.getCurrentTheme() then
	themery.setThemeByName("Kanagawa Dragon", true)
end

vim.keymap.set("n", "<leader>tp", "<cmd>Themery<CR>", {
	desc = "Pick theme",
})
