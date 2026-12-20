
vim.cmd("set expandtab")
vim.cmd("set shiftwidth=4")

vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")

vim.cmd("set nowrap")

vim.wo.relativenumber = true
vim.wo.number = true

vim.opt.guicursor = ""

vim.opt.smartindent = true

vim.opt.linebreak = true

vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8

vim.opt.updatetime = 50

vim.cmd [[
  highlight Normal guibg=none
  highlight NonText guibg=none
  highlight Normal ctermbg=none
  highlight NonText ctermbg=none
]]

vim.api.nvim_set_hl(0, "NormalFloat", { link = "Pmenu" })
vim.api.nvim_set_hl(0, "FloatBorder", { link = "Pmenu" })

vim.diagnostic.config({
    signs = false,
    virtual_text = true,
    underline = true,
    float = { border = 'rounded', max_width = 80, wrap = true },
})

vim.o.winborder = "rounded"

vim.opt.clipboard = "unnamedplus"

vim.g.netrw_sizestyle = "h"

