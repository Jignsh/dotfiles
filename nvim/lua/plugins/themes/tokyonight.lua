
return {
  "folke/tokyonight.nvim",
  lazy = false, -- load immediately
  priority = 1000, -- make sure it loads first
  opts = {
    style = "night",
    transparent = true,
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    --    vim.cmd("colorscheme tokyonight")
  end,
}
