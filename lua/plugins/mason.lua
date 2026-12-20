return {
    "williamboman/mason-lspconfig.nvim",
    opts = {
        ensure_installed = {
            "lua_ls",
            "gopls",
            "clangd",
            "html",
            "pyright",
            "cssls",
        },
    },
    keys = {
        {
            "<leader>gU",
            function()
                require("config.gitui").open({ cwd = vim.fn.getcwd() })
            end,
            desc = "GitUI (cwd)",
        },
        {
            "<leader>gu",
            function()
                require("config.gitui").open({
                    cwd = Snacks.git.get_root() or vim.fn.getcwd(),
                })
            end,
            desc = "GitUI (Root Dir)",
        },
    },
    dependencies = {
        {
            "mason-org/mason.nvim",
            opts = {
                ui = {
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗",
                    },
                },
            },
        },

        {
            "neovim/nvim-lspconfig",
            config = function()
                -- local opts = { noremap = true, silent = true }

                vim.keymap.set("n", "<leader>lh", function()
                    vim.lsp.buf.hover({
                        border = 'rounded', max_width = 80, max_height = 20,
                    })
                end, { desc = "Hover" })
                vim.keymap.set("n", "<leader>ld", vim.lsp.buf.definition, { desc = "Definition" })
                vim.keymap.set("n", "<leader>lD", vim.lsp.buf.declaration, { desc = "Declaration" })
                vim.keymap.set("n", "<leader>li", vim.lsp.buf.implementation, { desc = "Implementation" })
                vim.keymap.set("n", "<leader>lt", vim.lsp.buf.type_definition, { desc = "Type definition" })
                vim.keymap.set("n", "<leader>lR", vim.lsp.buf.references, { desc = "References" })
                vim.keymap.set("n", "<leader>ls", vim.lsp.buf.signature_help, { desc = "Signature help" })
                vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, { desc = "Rename" })
                vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, { desc = "Code action" })
                vim.keymap.set("n", "<leader>lf", function()
                    vim.lsp.buf.format({ async = true })
                end, { desc = "Formatear buffer" })
            end,
        },
    },
}
