return  {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local tb = require("telescope.builtin")
      vim.keymap.set("n", "<C-p>", tb.find_files, { desc = "Find files" })
      vim.keymap.set("n", "<leader>gf", tb.live_grep, { desc = "Live grep" })
      vim.keymap.set("n", "<leader>ff", tb.current_buffer_fuzzy_find, { desc = "" })
      vim.keymap.set("n", "<leader>fb", tb.buffers, { desc = "Buffers" })  
      vim.keymap.set("n", "<leader>fh", tb.help_tags, { desc = "Help tags" })
    end,
  },
  {
    "nvim-telescope/telescope-ui-select.nvim",
     config = function()
      -- This is your opts table
      require("telescope").setup {
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown {
              -- even more opts
            }

          }
        }
      }
      -- To get ui-select loaded and working with telescope, you need to call
      -- load_extension, somewhere after setup function:
      require("telescope").load_extension("ui-select")  
    end,
  }
}
