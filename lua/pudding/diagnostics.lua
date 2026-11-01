vim.diagnostic.config({
	update_in_insert = false,
	severity_sort = true,

	virtual_text = true,
	virtual_lines = false,

	underline = {
		severity = { min = vim.diagnostic.severity.WARN },
	},

	float = {
		border = "rounded",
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
