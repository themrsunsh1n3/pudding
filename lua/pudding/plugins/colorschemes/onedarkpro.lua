return function()
	local plugin = vim.pack.get({ "onedarkpro.nvim" }, { info = false })[1]

	vim.opt.runtimepath:remove(plugin.path)
	vim.opt.runtimepath:prepend(plugin.path)

	package.loaded["lualine.themes.onedark"] = nil
end
