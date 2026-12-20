return {
	"lewis6991/gitsigns.nvim",
	opts = {
		signs = {
			add = { text = "┃" },
			change = { text = "┃" },
			delete = { text = "_" },
			topdelete = { text = "‾" },
			changedelete = { text = "~" },
			untracked = { text = "┆" },
		},
		on_attach = function(bufnr)
			local gs = package.loaded.gitsigns

			vim.keymap.set("n", "<leader>gh", gs.preview_hunk, {
				buffer = bufnr,
				desc = "Preview hunk",
			})
			vim.keymap.set("n", "<leader>gr", gs.reset_hunk, {
				buffer = bufnr,
				desc = "Reset hunk",
			})
			vim.keymap.set("n", "<leader>gs", gs.stage_hunk, {
				buffer = bufnr,
				desc = "Stage hunk",
			})
			vim.keymap.set("n", "<leader>gn", function()
				gs.nav_hunk("next")
			end, {
				buffer = bufnr,
				desc = "Next hunk",
			})
			vim.keymap.set("n", "<leader>gN", function()
				gs.nav_hunk("prev")
			end, {
				buffer = bufnr,
				desc = "Prev hunk",
			})
			vim.keymap.set("n", "<leader>gl", function()
				gs.setqflist(nil, { open = false }, function(err)
					if err then
						vim.notify(err, vim.log.levels.ERROR)
						return
					end

					require("telescope.builtin").quickfix()
				end)
			end, {
				buffer = bufnr,
				desc = "Hunk list",
			})
		end,
	},
}
