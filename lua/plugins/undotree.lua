return {
    "jiaoshijie/undotree",
    opts = {

    },
    keys = {
		vim.keymap.set("n", "<leader>u", "<cmd>lua require('undotree').toggle()<cr>" , { desc = "Undo tree" })
    }
}
