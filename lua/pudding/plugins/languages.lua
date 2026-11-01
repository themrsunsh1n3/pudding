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
	tinymist = {
		settings = {
			lint = {
				enabled = true,
				when = "onSave",
			},
		},
	},
	roslyn_ls = {},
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
	elixirls = {},
	jdtls = {},
	bashls = {},
	fish_lsp = {},
	nushell = {},
	-- nil_ls = {},
	nil_ls = vim.uv.os_uname().sysname ~= "Darwin" and {} or nil,
	just = {
		root_markers = {
			"justfile",
			"Justfile",
			".justfile",
			".git",
		},
	},
	kotlin_lsp = {},
	marksman = {},
}
