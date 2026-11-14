vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

vim.opt.termguicolors = true

require("pudding.options")
require("pudding.keymaps")
require("pudding.diagnostics")
require("pudding.pack")
require("pudding.plugins.icons")
require("pudding.plugins.autopairs")
require("pudding.plugins.indent")
require("pudding.plugins.mason")
require("pudding.plugins.blink")
require("pudding.plugins.fidget")
require("pudding.plugins.telescope")
require("pudding.plugins.lazydev")
require("pudding.plugins.lsp")
require("pudding.plugins.conform")
require("pudding.plugins.lint")
require("pudding.plugins.oil")
require("pudding.plugins.term")
require("pudding.plugins.trouble")
require("pudding.plugins.whichkey")
require("pudding.plugins.blankline")
require("pudding.plugins.gitsigns")
require("pudding.plugins.todo")
require("pudding.plugins.lualine")
require("pudding.plugins.alpha")

require("pudding.plugins.kanagawa")
vim.cmd.colorscheme("kanagawa-dragon")
