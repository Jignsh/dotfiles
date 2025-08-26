-- Escape with jk
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })

-- Quick save/quit
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })

-- Move by word (Ctrl+←/→)
vim.keymap.set("n", "<Esc>[1;5D", "b", { noremap = true, silent = true })
vim.keymap.set("n", "<Esc>[1;5C", "e", { noremap = true, silent = true })

-- Delete word in Insert mode
-- vim.keymap.set("i", "\x1b\x08", "<C-o>db", { noremap = true, silent = true }) -- Ctrl+BS
-- Delete previous word like a normal text editor
vim.keymap.set("i", "\x1b\x08", "<C-w>", { noremap = true, silent = true })
vim.keymap.set("i", "\x1b[3;5~", "<C-o>dw", { noremap = true, silent = true })


-- Disable Line Joins 
vim.keymap.set("n", "J", "<Nop>", { noremap = true, silent = true })
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP Hover Docs" })
