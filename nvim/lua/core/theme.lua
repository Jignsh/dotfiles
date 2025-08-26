-- ========= cusotm overrides ==========

vim.cmd("colorscheme carbonfox")

-- highlight current line (cursorline)
-- vim.api.nvim_set_hl(0, "cursorline", { bg = "#2e3242" })
vim.api.nvim_set_hl(0, "cursorline", { bg = "none" })

-- optional: also tweak the number column highlight on the current line
vim.api.nvim_set_hl(0, "cursorlinenr", { fg = "#82aaff", bold = false })

-- line numbers for other lines
vim.api.nvim_set_hl(0, "linenr", { fg = "#a0a8c0" })

-- visual selection
vim.api.nvim_set_hl(0, "visual",    { bg = "#344775" })   -- muted bright blue
vim.api.nvim_set_hl(0, "visualnos", { bg = "#344775" })  

-- yank highlight (for contrast, subtle flash)
vim.api.nvim_set_hl(0, "yankhighlight", { bg = "#344775", fg = "#f0e6ff" })

-- transparency helper
local function apply_transparency()
  vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
  vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
  vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
  vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
end

-- if ok then
--   apply_transparency()
-- end

-- overrides the default background of theme
-- vim.cmd([[highlight Normal guibg=#1e2336]]) -- or #1f2233 for your cursorline scheme
