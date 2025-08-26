
return {
  {
    "folke/trouble.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      position = "bottom",           -- Position of the Trouble window
      height = 20,                   -- Height of the Trouble window
      icons = true,                  -- Enable icons
      fold_open = "",               -- Icon for open folds
      fold_closed = "",             -- Icon for closed folds
      auto_open = false,             -- Disable auto-opening
      auto_close = true,             -- Enable auto-closing
      use_diagnostic_signs = true,   -- Use diagnostic signs
      mode = "workspace_diagnostics", -- Default mode
      severity_sort = true,          -- Sort diagnostics by severity
      indent_lines = true,           -- Enable line indentation
    },
    keys = {
      { "<leader>xx", "<cmd>TroubleToggle<CR>", desc = "Toggle Trouble" },
      { "<leader>xw", "<cmd>TroubleToggle workspace_diagnostics<CR>", desc = "Workspace Diagnostics" },
      { "<leader>xd", "<cmd>TroubleToggle document_diagnostics<CR>", desc = "Document Diagnostics" },
      { "<leader>xl", "<cmd>TroubleToggle loclist<CR>", desc = "Location List" },
      { "<leader>xq", "<cmd>TroubleToggle quickfix<CR>", desc = "Quickfix List" },
    },
  },
}
