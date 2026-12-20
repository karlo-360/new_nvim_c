return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "helix",
	},
	keys = {
		{
			"?",
			function()
				require("which-key").show({ global = true })
			end,
			desc = "local keymaps",
		},
	},
}
