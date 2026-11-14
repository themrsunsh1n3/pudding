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
