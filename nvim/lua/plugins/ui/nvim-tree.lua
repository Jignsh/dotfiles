
return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local nvim_tree = require("nvim-tree")
    local api = require("nvim-tree.api")

    nvim_tree.setup({
      on_attach = function(bufnr)
        local function opts(desc)
          return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
        end

        -- keep the default mappings (including `o` for expand/collapse)
        api.config.mappings.default_on_attach(bufnr)
      end,
    })

    -- Smart toggle for <Leader>e
    vim.keymap.set("n", "<leader>e", function()
      local view = require("nvim-tree.view")
      if view.is_visible() then
        if vim.bo.filetype == "NvimTree" then
          -- Focus is on tree → close
          api.tree.close()
        else
          -- Tree is open but focus is in editor → move focus to tree
          api.tree.focus()
        end
      else
        -- Tree not visible → open and focus
        api.tree.open()
        api.tree.focus()
      end
    end, { desc = "Smart toggle file explorer", silent = true })
  end,
}
