local lint = require("lint")

lint.linters_by_ft = {
	lua = { "luacheck" },
	html = { "htmlhint" },
	css = { "stylelint" },
	yaml = { "yamllint" },
	markdown = { "markdownlint-cli2" },
	nix = { "statix" },
	elixir = { "credo" },
	java = { "checkstyle" },
	kotlin = { "detekt" },
	javascript = { "oxlint" },
	typescript = { "oxlint" },
}

vim.list_extend(lint.linters.luacheck.args, {
	"--globals",
	"vim",
})

local function find_config(names)
	local filename = vim.api.nvim_buf_get_name(0)

	return vim.fs.find(names, {
		path = vim.fs.dirname(filename),
		upward = true,
		type = "file",
	})[1]
end

local lint_cache = vim.fn.stdpath("cache") .. "/pudding-lint"
vim.fn.mkdir(lint_cache, "p")

local stylelint_fallback = lint_cache .. "/stylelint.json"

vim.fn.writefile({
	vim.json.encode({
		rules = {
			["block-no-empty"] = true,
			["color-no-invalid-hex"] = true,
			["declaration-block-no-duplicate-properties"] = true,
			["property-no-unknown"] = true,
			["unit-no-unknown"] = true,
			["selector-type-no-unknown"] = true,
		},
	}),
}, stylelint_fallback)

local function has_stylelint_config()
	if
		find_config({
			"stylelint.config.js",
			"stylelint.config.mjs",
			"stylelint.config.cjs",
			"stylelint.config.ts",
			".stylelintrc",
			".stylelintrc.json",
			".stylelintrc.yaml",
			".stylelintrc.yml",
			".stylelintrc.js",
			".stylelintrc.cjs",
		})
	then
		return true
	end

	local packages = vim.fs.find("package.json", {
		path = vim.fs.dirname(vim.api.nvim_buf_get_name(0)),
		upward = true,
		type = "file",
		limit = math.huge,
	})

	for _, path in ipairs(packages) do
		local ok, package = pcall(vim.json.decode, table.concat(vim.fn.readfile(path), "\n"))

		if ok and type(package) == "table" and package.stylelint ~= nil then
			return true
		end
	end

	return false
end

local stylelint = lint.linters.stylelint

lint.linters.stylelint = function()
	local config = vim.deepcopy(stylelint)

	if not has_stylelint_config() then
		vim.list_extend(config.args, {
			"--config",
			stylelint_fallback,
		})
	end

	return config
end

lint.linters.checkstyle.args = {
	"-f",
	"sarif",
	"-c",
	function()
		return find_config({ "checkstyle.xml" }) or "/google_checks.xml"
	end,
}

local detekt = lint.linters.detekt

lint.linters.detekt = function()
	local config = vim.deepcopy(detekt)

	config.append_fname = false
	config.args = {
		"--input",
		vim.api.nvim_buf_get_name(0),
		"--build-upon-default-config",
	}

	local project_config = find_config({ "detekt.yml" })
	if project_config then
		vim.list_extend(config.args, { "--config", project_config })
	end

	return config
end

local root_markers = {
	htmlhint = { ".htmlhintrc", "package.json", ".git" },
	stylelint = {
		"stylelint.config.mjs",
		"stylelint.config.cjs",
		"stylelint.config.js",
		".stylelintrc.json",
		"package.json",
		".git",
	},
	yamllint = { ".yamllint", ".yamllint.yaml", ".yamllint.yml", ".git" },
	["markdownlint-cli2"] = {
		".markdownlint-cli2.jsonc",
		".markdownlint.jsonc",
		".markdownlint.json",
		".git",
	},
	statix = { "statix.toml", "flake.nix", ".git" },
	credo = { "mix.exs" },
	checkstyle = {
		"checkstyle.xml",
		"pom.xml",
		"build.gradle.kts",
		"build.gradle",
		".git",
	},
	detekt = {
		"detekt.yml",
		"build.gradle.kts",
		"build.gradle",
		".git",
	},
	oxlint = {
		".oxlintrc.json",
		".oxlintrc.jsonc",
		"oxlint.config.ts",
		"oxlint.config.mts",
		"package.json",
		".git",
	},
}

local function run_lint(bufnr)
	if vim.bo[bufnr].buftype ~= "" then
		return
	end

	vim.api.nvim_buf_call(bufnr, function()
		local filename = vim.api.nvim_buf_get_name(0)
		if filename == "" then
			return
		end

		local linters = lint.linters_by_ft[vim.bo.filetype] or {}

		for _, name in ipairs(linters) do
			local root = vim.fs.root(filename, root_markers[name] or { ".git" })

			if name ~= "credo" or root then
				lint.try_lint(name, {
					cwd = root or vim.fs.dirname(filename),
				})
			end
		end
	end)
end

vim.api.nvim_create_autocmd("BufWritePost", {
	group = vim.api.nvim_create_augroup("pudding-lint", { clear = true }),
	callback = function(event)
		run_lint(event.buf)
	end,
})

vim.api.nvim_create_user_command("Lint", function()
	run_lint(0)
end, {
	desc = "Lint the current buffer",
})
