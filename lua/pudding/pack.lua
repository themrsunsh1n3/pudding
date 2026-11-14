vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("pudding-pack-builds", { clear = true }),
	callback = function(event)
		local data = event.data

		if data.spec.name ~= "telescope-fzf-native.nvim" then
			return
		end

		if data.kind ~= "install" and data.kind ~= "update" then
			return
		end

		if vim.fn.executable("make") ~= 1 then
			vim.notify("Building telescope-fzf-native requires make", vim.log.levels.WARN)
			return
		end

		local result = vim.system({ "make" }, {
			cwd = data.path,
			text = true,
		}):wait()

		if result.code ~= 0 then
			vim.notify("Failed to build telescope-fzf-native:\n" .. (result.stderr or ""), vim.log.levels.ERROR)
		end
	end,
})

vim.pack.add({
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
	{ src = "https://github.com/stevearc/conform.nvim" },
	{
		src = "https://github.com/Saghen/blink.cmp",
		version = "v1",
	},
	{ src = "https://github.com/mfussenegger/nvim-lint" },
	{ src = "https://github.com/j-hui/fidget.nvim" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/akinsho/toggleterm.nvim" },
	{ src = "https://github.com/folke/trouble.nvim" },
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim" },
	{ src = "https://github.com/windwp/nvim-autopairs" },
	{ src = "https://github.com/NMAC427/guess-indent.nvim" },
	{ src = "https://github.com/lukas-reineke/indent-blankline.nvim" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
	{ src = "https://github.com/folke/todo-comments.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/goolord/alpha-nvim" },
	{ src = "https://github.com/folke/lazydev.nvim" },
	{ src = "https://github.com/rebelot/kanagawa.nvim" },
	{ src = "https://github.com/ember-theme/nvim", name = "ember.nvim" },
	{ src = "https://github.com/olimorris/onedarkpro.nvim" },
})

if vim.fn.executable("make") == 1 then
	vim.pack.add({
		{ src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
	})
end
