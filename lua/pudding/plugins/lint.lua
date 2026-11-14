local lint = require("lint")

lint.linters_by_ft = {
	lua = { "luacheck" },
	markdown = { "markdownlint-cli2" },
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
