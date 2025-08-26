return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local colors = {
      blue = "#82aaff",
      teal = "#40c9a2",
      purple = "#bb9af7",
      red = "#f7768e",
      amber = "#e0af68",
      gray = "#a0a8c0",
      dark = "#151820",
      muted = "#555b6e",
      green = "#9ece6a",
      yellow = "#e0af68",
    }

    -- Dynamic Git branch coloring based on gitsigns diff
    local function branch_color()
      local diff = vim.b.gitsigns_status_dict
      if diff then
        if diff.added == 0 and diff.changed == 0 and diff.removed == 0 then
          return { fg = colors.green, bg = colors.dark }
        elseif diff.changed > 0 or diff.added > 0 then
          return { fg = colors.yellow, bg = colors.dark }
        else
          return { fg = colors.red, bg = colors.dark }
        end
      end
      return { fg = colors.gray, bg = colors.dark }
    end

    require("lualine").setup({
      options = {
        theme = {
          normal = {
            a = { fg = colors.blue, bg = colors.dark, gui = "bold" },
            b = { fg = colors.gray, bg = colors.dark },
            c = { fg = colors.gray, bg = colors.dark },
          },
          insert = {
            a = { fg = colors.teal, bg = colors.dark, gui = "bold" },
          },
          visual = {
            a = { fg = colors.purple, bg = colors.dark, gui = "bold" },
          },
          replace = {
            a = { fg = colors.red, bg = colors.dark, gui = "bold" },
          },
          command = {
            a = { fg = colors.amber, bg = colors.dark, gui = "bold" },
          },
          inactive = {
            a = { fg = colors.muted, bg = colors.dark },
            b = { fg = colors.muted, bg = colors.dark },
            c = { fg = colors.muted, bg = colors.dark },
          },
        },
        section_separators = "",
        component_separators = "",
      sections = {
      },
        lualine_a = {
          { "mode", color = { gui = "bold" } },
        },
        lualine_b = {
          { "branch", icon = "", color = branch_color },
        },
        lualine_c = {
          { "filename", color = { fg = colors.blue, gui = "bold" } },
        },
        lualine_x = {
          { "diagnostics", sources = { "nvim_diagnostic" },
            symbols = { error = " ", warn = " ", info = " " } },
          { "encoding" },
          { "filetype", icon_only = true },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    })
  end,
}
