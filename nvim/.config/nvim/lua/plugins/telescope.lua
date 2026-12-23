return {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-bibtex.nvim",
    },
    config = function()
        local telescope = require("telescope")
        local builtin = require('telescope.builtin')

        telescope.setup({
            defaults = {
                -- This ensures Telescope doesn't try to highlight
                -- files it doesn't recognize (like the bib preview)
                preview = {
                    treesitter = false,
                },
            },
            extensions = {
                bibtex = {
                    depth = 2,
                    context = true,
                    context_fallback = true,
                    bibtex_static_preview = true,
                }
            }
        })

        telescope.load_extension("bibtex")

        -- Keymaps
        vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
        vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})
        vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})
        vim.keymap.set('n', '<leader>fc', "<cmd>Telescope bibtex<CR>", { desc = 'Find Citations' })
    end
}
