local telescope = require("telescope")
local builtin = require("telescope.builtin")
local themes = require("telescope.themes")
local map = vim.keymap.set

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
map("n", "<leader>ss", builtin.builtin, { desc = "Search Telescope pickers" })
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

map("n", "<leader>cnc", function()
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
