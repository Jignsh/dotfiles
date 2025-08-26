-- =============================
--  Neovim Config (init.lua)
-- =============================

-- Set Leader before everything 
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Import all configs
require("core.autocmds")
require("core.keymaps")
require("core.options")
require("plugins")
require("core.theme")

-- after/ftplugin/typescript.lua

-- Local variables in functions / useState etc
vim.api.nvim_set_hl(0, "@variable.tsx", { fg = "#8abeb7" })

-- Import/default variables
vim.api.nvim_set_hl(0, "@variable.builtin.tsx", { fg = "#b5bd68", italic = true })

-- JSX values inside {}
vim.api.nvim_set_hl(0, "@lsp.type.variable.typescriptreact", { fg = "#f0c674" })



-- after/ftplugin/typescript.lua
vim.api.nvim_set_hl(0, "@variable.tsx", { fg = "#81a2be" })               -- local variables
vim.api.nvim_set_hl(0, "@variable.builtin.tsx", { fg = "#c3e88d", italic = true })  -- imports
vim.api.nvim_set_hl(0, "@lsp.type.variable.typescriptreact", { fg = "#ffb86c" })  -- JSX {}
