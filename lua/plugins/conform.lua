return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },

	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({
					async = true,
					lsp_format = "fallback",
				})
			end,
			mode = { "n", "v" },
			desc = "Format buffer",
		},
	},

	opts = {
		formatters_by_ft = {
			gleam = { "gleam" },
		},

		default_format_opts = {
			lsp_format = "fallback",
		},

		format_on_save = {
			timeout_ms = 2000,
			lsp_format = "fallback",
		},

		notify_on_error = true,
		notify_no_formatters = false,
	},
}
