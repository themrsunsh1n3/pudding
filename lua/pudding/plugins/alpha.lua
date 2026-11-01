local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

local config_file = vim.env.MYVIMRC
if not config_file or config_file == "" then
	config_file = vim.fn.stdpath("config") .. "/init.lua"
end

dashboard.section.header.val = {
	"██████╗ ██╗   ██╗██████╗ ██████╗ ██╗███╗   ██╗ ██████╗ ",
	"██╔══██╗██║   ██║██╔══██╗██╔══██╗██║████╗  ██║██╔════╝ ",
	"██████╔╝██║   ██║██║  ██║██║  ██║██║██╔██╗ ██║██║  ███╗",
	"██╔═══╝ ██║   ██║██║  ██║██║  ██║██║██║╚██╗██║██║   ██║",
	"██║     ╚██████╔╝██████╔╝██████╔╝██║██║ ╚████║╚██████╔╝",
	"╚═╝      ╚═════╝ ╚═════╝ ╚═════╝ ╚═╝╚═╝  ╚═══╝ ╚═════╝ ",
}

dashboard.section.buttons.val = {
	dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<CR>"),
	dashboard.button("c", "  Edit config", "<cmd>edit " .. vim.fn.fnameescape(config_file) .. "<CR>"),
	dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
}

alpha.setup(dashboard.config)
