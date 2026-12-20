return {
	"nvim-telescope/telescope.nvim",
	tag = "v0.2.0",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"nvim-telescope/telescope-ui-select.nvim",
		"BurntSushi/ripgrep",
		{
			"stevearc/aerial.nvim",
			opts = {
				backends = { "treesitter", "lsp", "markdown", "asciidoc", "man" },
			},
		},
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
	},

	config = function()
		local telescope = require("telescope")

		telescope.setup({
			extensions = {
				["ui-select"] = require("telescope.themes").get_dropdown({}),
			},
		})
		telescope.load_extension("aerial")
		telescope.load_extension("ui-select")

		local builtin = require("telescope.builtin")
		vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Telescope find files" })
		vim.keymap.set("n", "<leader>ps", builtin.live_grep, { desc = "Telescope live grep" })
		vim.keymap.set("n", "<leader>pb", builtin.buffers, { desc = "Telescope buffers" })
		vim.keymap.set("n", "<leader>ph", builtin.help_tags, { desc = "Telescope help tags" })
		vim.keymap.set("n", "<leader>pd", builtin.diagnostics, { desc = "Telescope diagnostics" })
		vim.keymap.set("n", "<leader>pa", "<cmd>Telescope aerial<cr>", { desc = "Telescope symbol" })
		vim.keymap.set("n", "<leader>pn", "<cmd>Telescope notify<cr>", { desc = "Telescope notify" })
	end,
}
