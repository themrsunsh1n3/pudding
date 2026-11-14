local opt = vim.opt

opt.number = true
opt.relativenumber = true

opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = -1
opt.smartindent = true
opt.breakindent = true

opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

opt.mouse = "a"
opt.showmode = false
opt.signcolumn = "yes"
opt.cursorline = false
opt.scrolloff = 5
opt.winborder = "rounded"

opt.list = true
opt.listchars = {
	tab = "» ",
	trail = "·",
	nbsp = "␣",
}

opt.splitright = true
opt.splitbelow = true

opt.undofile = true
opt.confirm = true

opt.updatetime = 250
opt.timeoutlen = 500

vim.schedule(function()
	opt.clipboard = "unnamedplus"
end)

opt.spelllang = { "en_us" }

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("pudding-spelling", { clear = true }),
	pattern = { "markdown", "text", "gitcommit" },
	callback = function()
		vim.opt_local.spell = true
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("pudding-markdown", { clear = true }),
	pattern = "markdown",
	callback = function(event)
		vim.treesitter.start(event.buf)
	end,
})
