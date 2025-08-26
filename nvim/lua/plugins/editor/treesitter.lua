return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "lua", "vim", "bash", "python", "javascript", "typescript", "json", "html", "css" },
      highlight = { enable = true },
      indent = { enable = true, disable = { "lua" }},
    })
  end,
}
