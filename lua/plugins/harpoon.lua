return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },

    config = function()
        local harpoon = require("harpoon")

        harpoon:setup({
            settings = {
                save_on_toggle = true,
            },
        })

        vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, { desc = "add buff"})
        vim.keymap.set("n", "<leader><leader>", function()
            harpoon.ui:toggle_quick_menu(harpoon:list(), {
                border = "rounded",
            })
        end, { desc = "harpoon menu"})

        vim.keymap.set("n", "K", function() harpoon:list():prev() end, { desc = "prev buffer"})
        vim.keymap.set("n", "J", function() harpoon:list():next() end, { desc = "next buffer"})
    end
}
