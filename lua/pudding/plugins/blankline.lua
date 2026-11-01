local highlights = {
	"RainbowRed",
	"RainbowYellow",
	"RainbowBlue",
	"RainbowOrange",
	"RainbowGreen",
	"RainbowViolet",
	"RainbowCyan",
}

local colors = {
	RainbowRed = "#E06C75",
	RainbowYellow = "#E5C07B",
	RainbowBlue = "#61AFEF",
	RainbowOrange = "#D19A66",
	RainbowGreen = "#98C379",
	RainbowViolet = "#C678DD",
	RainbowCyan = "#56B6C2",
}

local hooks = require("ibl.hooks")

hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
	for name, color in pairs(colors) do
		vim.api.nvim_set_hl(0, name, { fg = color })
	end
end)

require("ibl").setup({
	indent = {
		highlight = highlights,
	},
})
