return {
  "EdenEast/nightfox.nvim",
  lazy = true,
  config = function()
    require("nightfox").setup({
      options = { transparent = true },
      groups = {
        carbonfox = {
          Visual = { bg = "#1e2640", fg = "NONE" },
          CursorLine = { bg = "NONE" },
          CursorLineNr = { fg = "#8caaee", style = "bold" },
        },
      },
    })
  end,
}
