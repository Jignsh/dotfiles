return {
  -- Treesitter context-aware commentstring
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    lazy = true,
    ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
    config = function()
      require("ts_context_commentstring").setup({
        enable = true,
        enable_autocmd = false,
      })
    end,
  },

  -- Comment.nvim
  {
    "numToStr/Comment.nvim",
    lazy = true,
    dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
    keys = {
      { "<C-_>", mode = { "n", "v" }, desc = "Toggle line comment" },
      { "<A-S-a>", mode = { "n", "v" }, desc = "Toggle block comment" },
    },
    config = function()
      require("Comment").setup({
        padding = true,
        sticky = true,
        toggler = { line = "<C-_>", block = "<A-S-a>" },
        opleader = { line = "<C-_>", block = "<A-S-a>" },
        mappings = { basic = true, extra = true, extended = false },
        pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
      })
    end,
  },
}
