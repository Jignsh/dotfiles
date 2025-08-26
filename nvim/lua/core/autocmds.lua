
-- Apply it on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Custom yank highlight",
  callback = function()
    vim.highlight.on_yank({
      higroup = "YankHighlight",
      timeout = 200,
    })
  end,
})
