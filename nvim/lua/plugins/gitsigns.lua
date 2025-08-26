
return {
  -- Gitsigns: inline diff, blame, hunk actions
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs = {
        add          = { text = "│", texthl = "GitSignsAdd" },
        change       = { text = "│", texthl = "GitSignsChange" },
        delete       = { text = "_", texthl = "GitSignsDelete" },
        topdelete    = { text = "‾", texthl = "GitSignsDelete" },
        changedelete = { text = "~", texthl = "GitSignsChange" },
      },
      current_line_blame = true,
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol",
        delay = 250,
        ignore_whitespace = false,
      },
      current_line_blame_formatter = "<author> • <author_time:%R> • <summary>",
      numhl = false,
      linehl = false,
      word_diff = false,
      attach_to_untracked = true,
    },
    config = function(_, opts)
      local gs = require("gitsigns")
      gs.setup(opts)

      local map = vim.keymap.set
      -- Hunk actions
      map("n", "<leader>hs", gs.stage_hunk, { desc = "Stage Hunk" })
      map("n", "<leader>hr", gs.reset_hunk, { desc = "Reset Hunk" })
      map("v", "<leader>hs", function() gs.stage_hunk { vim.fn.line("."), vim.fn.line("v") } end, { desc = "Stage Hunk Visual" })
      map("v", "<leader>hr", function() gs.reset_hunk { vim.fn.line("."), vim.fn.line("v") } end, { desc = "Reset Hunk Visual" })
      map("n", "<leader>hp", gs.preview_hunk, { desc = "Preview Hunk" })
      map("n", "<leader>hb", function() gs.blame_line { full = true } end, { desc = "Blame Line Full" })
      map("n", "<leader>hd", gs.diffthis, { desc = "Diff This Buffer" })
      map("n", "<leader>hR", gs.reset_buffer, { desc = "Reset Buffer" })
    end,
  },

  -- Diffview: side-by-side diff / merge conflicts / history
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      diff_binaries = false,
      use_icons = true,
      file_panel = {
        listing_style = "tree",
        tree_options = { flatten_dirs = true, folder_statuses = "only_folded" },
      },
      view = {
        default = {
          layout = "diff2_horizontal", -- side-by-side diff
          disable_diagnostics = false,
          winbar_info = false,
        },
        merge_tool = {
          layout = "diff3_horizontal", -- three-way merge
          disable_diagnostics = true,
          winbar_info = true,
        },
        file_history = {
          layout = "diff2_horizontal",
          disable_diagnostics = false,
          winbar_info = false,
        },
      },
      key_bindings = {
        view = { ["<leader>q"] = "<cmd>DiffviewClose<CR>" },
        file_panel = { ["<leader>q"] = "<cmd>DiffviewClose<CR>" },
      },
    },
  },

  -- Telescope Git pickers (optional, for browsing commits/branches)
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  -- Lazygit integration (optional, full interactive Git UI)
  {
    "kdheepak/lazygit.nvim",
    cmd = "LazyGit",
    config = function()
      vim.cmd([[command! LazyGit lua require("lazygit").lazygit()]])
    end,
  },
}
