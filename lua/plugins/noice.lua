return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		{
			"rcarriga/nvim-notify",
			opts = {
				render = "minimal",
				timeout = 3000,
				stages = "static",
				top_down = true,
			},
		},
	},
	config = function()
		require("noice").setup({
			presets = {
				lsp_doc_border = true, -- borde en hover/signature de LSP
			},
			routes = {
				{
					filter = {
						event = "lsp",
						kind = "progress",
						find = "pyright",
					},
					opts = {
						skip = true,
						stop = true,
					},
				},
			},
			lsp = {
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
					["cmp.entry.get_documentation"] = true,
				},
			},
			views = {
				cmdline_popup = {
					position = {
						row = 3,
						col = "50%",
					},
					size = {
						-- width = 60,
						height = "auto",
					},
				},
			},
		})
	end,
}
