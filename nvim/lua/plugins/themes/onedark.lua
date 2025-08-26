return {
  "navarasu/onedark.nvim",
  lazy = true,
  config = function()
    require("onedark").setup({ 
      style = "darker", -- OPT: dark | darker | cool | deep | warm | warmer
      transparent = true
    })
  end,
}
