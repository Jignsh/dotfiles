-- lua/plugins/init.lua
-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
-- This will automatically load all plugin specs inside lua/plugins/*/
require("lazy").setup({
  spec = {
    { import = "plugins.ui" },
    { import = "plugins.navigation" },
    { import = "plugins.editor" },
    { import = "plugins.themes" },
    { import = "plugins.lsp" },
    { import = "plugins.auto_comp" },
    { import = "plugins.dap" },
    { import = "plugins.tabout" },
    { import = "plugins.vim-move" },
    { import = "plugins.color-tokens" },
    { import = "plugins.comments" },
    { import = "plugins.nav" },
    { import = "plugins.gitsigns" },
  },
  defaults = { lazy = false },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = { enabled = true }, -- auto check for plugin updates
})
