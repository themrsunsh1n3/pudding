return {
	lua_ls = {
		settings = {
			Lua = {
				format = {
					enable = false,
				},
			},
		},
	},
	ts_ls = {},
	html = {},
	cssls = {},
	jsonls = {},
	yamlls = {},
	tombi = {},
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
}
