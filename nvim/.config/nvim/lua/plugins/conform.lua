return {
    "stevearc/conform.nvim",
    config = function()
        local conform = require("conform")

        conform.setup({
            formatters_by_ft = {
                lua = { "stylua" },
                python = {
                    "ruff_organize_imports",
                    "ruff_format",
                },
                javascript = { "prettier" },
                typescript = { "prettier" },
                json = { "prettier" },
            },
            format_on_save = {
                timeout_ms = 2000,
                lsp_format = "fallback",
            },
        })

        vim.keymap.set("n", "<leader>f", function()
            conform.format({
                lsp_format = "fallback",
            })
        end)
    end,
}
