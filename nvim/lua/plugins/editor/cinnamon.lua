return {
  "declancm/cinnamon.nvim",
  lazy = false,  -- load immediately at startup
  config = function()
    require("cinnamon").setup({
      options = {
        delay = 0,
        max_delta = { line = 500 },
        -- mode = "window"  -- cursor is hidden automatically in window mode
      }
    })
  end,
}
