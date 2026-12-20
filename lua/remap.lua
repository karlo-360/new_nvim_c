vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.keymap.set("n", "<Esc>", "<cmd>noh<CR>")

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("n", "{", "{zz")
vim.keymap.set("n", "}", "}zz")

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

--vim.keymap.set("n", "J", "mzJ'z")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>;v", vim.cmd.Ex, { desc = "Directory" })
vim.keymap.set("n", "<leader>;d", "<cmd>lua Snacks.dashboard()<CR>", { desc = "Directory" })

vim.keymap.set("n", "<leader>w", "<cmd>set wrap!<CR>", { desc = "Wrap!" })

-- remplazar sin cambiar lo que tenias copiado
vim.keymap.set("x", "<leader>p", '"_dP', { desc = "Replace text" })
vim.keymap.set("x", "<leader>a", "gas", { remap = true, desc = "align" })

vim.keymap.set("n", "<leader>t", "<cmd>terminal<CR>i", { desc = "Open terminal" })

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float)
-- siguiete y anterior pestania
-- vim.keymap.set("n", "gk", "gt")
-- vim.keymap.set("n", "gj", "gT")
