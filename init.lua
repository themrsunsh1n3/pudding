vim.g.mapleader = " "
vim.g.maplocalleader = " "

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
opt.cursorline = true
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

vim.filetype.add({
	extension = {
		m = "objc",
	},
})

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

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("pudding-go", { clear = true }),
	pattern = { "go", "gomod", "gowork" },
	callback = function()
		vim.opt_local.expandtab = false
		vim.opt_local.listchars = {
			tab = "  ",
			trail = "·",
			nbsp = "␣",
		}
	end,
})

local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>", {
	desc = "Clear search highlights",
})

map("t", "<Esc><Esc>", "<C-\\><C-n>", {
	desc = "Exit terminal mode",
})

map("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })

map("n", "<leader>pu", function()
	vim.pack.update()
end, {
	desc = "Update plugins",
})

vim.diagnostic.config({
	severity_sort = true,

	virtual_text = true,

	underline = {
		severity = { min = vim.diagnostic.severity.WARN },
	},

	float = {
		source = "if_many",
	},

	jump = {
		on_jump = function(diagnostic, bufnr)
			if not diagnostic then
				return
			end

			vim.diagnostic.open_float({
				bufnr = bufnr,
				scope = "cursor",
				focus = false,
			})
		end,
	},
})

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
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim" },
	{ src = "https://github.com/windwp/nvim-autopairs" },
	{ src = "https://github.com/NMAC427/guess-indent.nvim" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
	{ src = "https://github.com/folke/todo-comments.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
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

require("nvim-autopairs").setup({})
require("guess-indent").setup({})
require("fidget").setup({})
require("todo-comments").setup({})
require("lualine").setup({})
require("oil").setup({
	columns = {
		"icon",
		"size",
	},

	view_options = {
		show_hidden = true,
	},
})

vim.keymap.set("n", "-", "<cmd>Oil<CR>", {
	desc = "Open parent directory",
})

require("toggleterm").setup({
	direction = "float",
})

vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<CR>", {
	desc = "Toggle floating terminal",
	silent = true,
})

require("gitsigns").setup({
	signs = {
		delete = { text = "_" },
		topdelete = { text = "‾" },
	},

	signs_staged = {
		delete = { text = "_" },
		topdelete = { text = "‾" },
	},
})

vim.cmd.colorscheme("kanagawa-dragon")

local telescope = require("telescope")
local builtin = require("telescope.builtin")
local themes = require("telescope.themes")
telescope.setup({
	extensions = {
		["ui-select"] = {
			themes.get_dropdown(),
		},
	},
})
telescope.load_extension("ui-select")
pcall(telescope.load_extension, "fzf")

map("n", "<leader>sh", builtin.help_tags, { desc = "Search help" })
map("n", "<leader>sk", builtin.keymaps, { desc = "Search keymaps" })
map("n", "<leader>sf", builtin.find_files, { desc = "Search files" })
map("n", "<leader>sp", builtin.builtin, { desc = "Search Telescope pickers" })
map({ "n", "x" }, "<leader>sw", builtin.grep_string, { desc = "Search word or selection" })
map("n", "<leader>sg", builtin.live_grep, { desc = "Search project text" })
map("n", "<leader>sd", builtin.diagnostics, { desc = "Search diagnostics" })
map("n", "<leader>sr", builtin.resume, { desc = "Resume search" })
map("n", "<leader>s.", builtin.oldfiles, { desc = "Search recent files" })
map("n", "<leader>sc", builtin.commands, { desc = "Search commands" })
map("n", "<leader><leader>", builtin.buffers, { desc = "Find buffers" })
map("n", "<leader>tp", function()
	builtin.colorscheme({ enable_preview = true, ignore_builtins = true })
end, { desc = "Pick colorscheme" })
map("n", "<leader>ss", builtin.spell_suggest, { desc = "Search spelling suggestions" })

map("n", "<leader>/", function()
	builtin.current_buffer_fuzzy_find(themes.get_dropdown({
		winblend = 10,
		previewer = false,
	}))
end, {
	desc = "Search current buffer",
})

map("n", "<leader>s/", function()
	builtin.live_grep({
		grep_open_files = true,
		prompt_title = "Live Grep in Open Files",
	})
end, {
	desc = "Search open files",
})

map("n", "<leader>cc", function()
	builtin.find_files({
		cwd = vim.fn.stdpath("config"),
		prompt_title = "Neovim configuration",
		hidden = true,
	})
end, {
	desc = "Find Neovim config files",
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("pudding-telescope-lsp", { clear = true }),
	callback = function(event)
		local function lsp_map(keys, action, desc)
			map("n", keys, action, {
				buffer = event.buf,
				desc = desc,
			})
		end

		lsp_map("grr", builtin.lsp_references, "Find references")
		lsp_map("gri", builtin.lsp_implementations, "Find implementations")
		lsp_map("grd", builtin.lsp_definitions, "Find definitions")
		lsp_map("grt", builtin.lsp_type_definitions, "Find type definitions")
		lsp_map("gO", builtin.lsp_document_symbols, "Find document symbols")
		lsp_map("gW", builtin.lsp_dynamic_workspace_symbols, "Find workspace symbols")
	end,
})

require("mason").setup({})
require("mason-tool-installer").setup({
	ensure_installed = {
		"tsc",
		"stylua",
		"luacheck",
		"prettier",
		"goimports",
		"clang-format",
		"shfmt",
		"shellcheck",
		"markdownlint-cli2",
		"checkmake",
	},

	run_on_start = true,
	auto_update = false,
})

require("blink.cmp").setup({
	keymap = {
		preset = "none",

		["<Tab>"] = { "snippet_forward", "select_next", "fallback" },
		["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },
		["<CR>"] = { "accept", "fallback" },

		["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
		["<C-e>"] = { "cancel", "fallback" },
	},

	completion = {
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 500,
		},
	},

	sources = {
		default = { "lsp", "path" },
	},

	fuzzy = {
		implementation = "lua",
	},

	signature = {
		enabled = true,
	},
})

require("lazydev").setup({
	library = {
		{
			path = "${3rd}/luv/library",
			words = { "vim%.uv" },
		},
	},
})

local servers = {
	lua_ls = {
		settings = {
			Lua = {
				format = {
					enable = false,
				},
			},
		},
	},
	tsc = {},
	html = {},
	cssls = {},
	jsonls = {},
	yamlls = {},
	tombi = {},
	gopls = {
		settings = {
			gopls = {
				staticcheck = true,
				hints = {
					assignVariableTypes = true,
					compositeLiteralFields = true,
					constantValues = true,
					functionTypeParameters = true,
					parameterNames = true,
					rangeVariableTypes = true,
				},
			},
		},
	},
	rust_analyzer = {
		settings = {
			["rust-analyzer"] = {
				check = {
					command = "clippy",
				},
			},
		},
	},
	zls = {},
	basedpyright = {},
	ruff = {
		on_attach = function(client)
			client.server_capabilities.hoverProvider = false
		end,
	},
	clangd = {
		cmd = {
			"clangd",
			"--background-index",
			"--clang-tidy",
		},
	},
	bashls = {},
	fish_lsp = {},
	marksman = {},
	autotools_ls = {},
}

local group = vim.api.nvim_create_augroup("pudding-lsp", { clear = true })

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.api.nvim_create_autocmd("LspAttach", {
	group = group,
	callback = function(event)
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if not client then
			return
		end

		vim.keymap.set("n", "grD", vim.lsp.buf.declaration, {
			buffer = event.buf,
			desc = "Go to declaration",
		})

		if client:supports_method("textDocument/inlayHint", event.buf) then
			vim.keymap.set("n", "<leader>th", function()
				local filter = { bufnr = event.buf }

				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
			end, {
				buffer = event.buf,
				desc = "Toggle inlay hints",
			})
		end
	end,
})

vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	group = group,
	callback = function(event)
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = event.buf })) do
			if client:supports_method("textDocument/documentHighlight", event.buf) then
				vim.lsp.buf.document_highlight()
				return
			end
		end
	end,
})

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufLeave" }, {
	group = group,
	callback = function(event)
		vim.lsp.util.buf_clear_references(event.buf)
	end,
})

vim.api.nvim_create_autocmd("LspDetach", {
	group = group,
	callback = function(event)
		for _, client in ipairs(vim.lsp.get_clients({ bufnr = event.buf })) do
			if
				client.id ~= event.data.client_id
				and client:supports_method("textDocument/documentHighlight", event.buf)
			then
				return
			end
		end

		vim.lsp.util.buf_clear_references(event.buf)
	end,
})

for name, config in pairs(servers) do
	vim.lsp.config(name, config)
end

local names = vim.tbl_keys(servers)

require("mason-lspconfig").setup({
	ensure_installed = names,
	automatic_enable = names,
})

local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		html = { "prettier" },
		css = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		yaml = { "prettier" },
		toml = { "tombi" },
		go = { "goimports" },
		rust = { "rustfmt" },
		zig = { "zigfmt" },
		python = { "ruff_format" },
		c = { "clang-format" },
		cpp = { "clang-format" },
		objc = { "clang-format" },
		objcpp = { "clang-format" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		fish = { "fish_indent" },
		markdown = { "prettier" },
	},

	default_format_opts = {
		lsp_format = "fallback",
	},

	format_on_save = {
		timeout_ms = 3000,
	},
})

vim.keymap.set({ "n", "x" }, "<leader>f", function()
	conform.format({
		async = true,
	})
end, {
	desc = "Format buffer or selection",
})

local lint = require("lint")

lint.linters_by_ft = {
	lua = { "luacheck" },
	markdown = { "markdownlint-cli2" },
	make = { "checkmake" },
}

vim.list_extend(lint.linters.luacheck.args, {
	"--globals",
	"vim",
})

local function run_lint()
	lint.try_lint(nil, { cwd = vim.fs.root(0, ".git") })
end

vim.api.nvim_create_autocmd("BufWritePost", {
	group = vim.api.nvim_create_augroup("pudding-lint", { clear = true }),
	callback = run_lint,
})

vim.api.nvim_create_user_command("Lint", run_lint, { desc = "Lint the current buffer" })
