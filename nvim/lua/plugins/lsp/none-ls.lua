return {
  {
    "nvimtools/none-ls.nvim",
    dependencies = {
      "nvimtools/none-ls-extras.nvim", -- required for eslint, prettier, etc.
    },
    config = function()
      local null_ls = require("null-ls")

      null_ls.setup({
        sources = {
          -- Formatters
          null_ls.builtins.formatting.stylua,
          null_ls.builtins.formatting.prettier,

          -- Diagnostics / linters (from extras plugin)
          require("none-ls.diagnostics.eslint"),

          -- Optional completion
          null_ls.builtins.completion.spell,
        },
      })

      vim.keymap.set("n", "<C-f>", function()
        vim.lsp.buf.format({ async = true })
      end, {})
    end,
  },
}
