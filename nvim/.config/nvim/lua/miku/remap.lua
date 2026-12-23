vim.g.mapleader = " "

-- File Explorer (Netrw) - You can change this to Oil if you prefer
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Move highlighted lines in Visual Mode (The "Magic" Move)
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Keep cursor in place when joining lines
vim.keymap.set("n", "J", "mzJ`z")

-- Keep cursor in middle when scrolling
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Keep cursor in middle when searching terms
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Paste over text without losing current copy buffer ("_dP)
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Yank to system clipboard (requires xclip/wl-clipboard on Linux)
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- Delete to void register (doesn't change clipboard)
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

-- Map Ctrl-C to Esc (to trigger InsertLeave hooks properly)
vim.keymap.set("i", "<C-c>", "<Esc>")

-- Disable Q (it's annoying)
vim.keymap.set("n", "Q", "<nop>")

-- TMUX SESSIONIZER (Since you have the script)
vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")
-- Note: These next two assume your script handles flags like -s and --vsplit
vim.keymap.set("n", "<M-h>", "<cmd>silent !tmux-sessionizer -s 0 --vsplit<CR>")
vim.keymap.set("n", "<M-H>", "<cmd>silent !tmux neww tmux-sessionizer -s 0<CR>")

-- Quickfix Navigation
vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

-- Search and Replace the word you are currently on
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Make file executable
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- Format buffer (requires LSP to be attached)
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

-- GO ERROR HANDLING SNIPPETS
vim.keymap.set("n", "<leader>ee", "oif err != nil {<CR>}<Esc>Oreturn err<Esc>")
vim.keymap.set("n", "<leader>ea", "oassert.NoError(err, \"\")<Esc>F\";a")
vim.keymap.set("n", "<leader>ef", "oif err != nil {<CR>}<Esc>Olog.Fatalf(\"error: %s\\n\", err.Error())<Esc>jj")
vim.keymap.set("n", "<leader>el", "oif err != nil {<CR>}<Esc>O.logger.Error(\"error\", \"error\", err)<Esc>F.;i")

-- Normal mode: Fire up Telescope to fuzzy find papers
vim.keymap.set('n', '<leader>fc', '<cmd>Telescope bibtex<CR>', { desc = 'Fuzzy Find Citations' })

-- Insert mode: Ergonomic trigger for native omni-completion
-- Instead of typing \cite{ and then <C-x><C-o>, just hit <C-l> (or whatever key you prefer)
vim.keymap.set('i', '<C-l>', '<C-x><C-o>', { desc = 'Trigger VimTeX Omni-completion' })

-- ==========================================
-- PLUGINS YOU PROBABLY DON'T HAVE YET
-- (Uncomment these only if you install the plugins)
-- ==========================================

-- vim.keymap.set("n", "<leader>vwm", function() require("vim-with-me").StartVimWithMe() end)
-- vim.keymap.set("n", "<leader>svwm", function() require("vim-with-me").StopVimWithMe() end)
-- vim.keymap.set("n", "<leader>ca", function() require("cellular-automaton").start_animation("make_it_rain") end)
