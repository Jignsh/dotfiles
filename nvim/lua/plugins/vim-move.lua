return {
	"matze/vim-move",
	config = function()
		vim.g.move_key_modifier = "A"
		local opts = { noremap = true, silent = true }

		-- normal mode line duplication
		vim.keymap.set("n", "<A-S-j>", "yyp", opts)
		vim.keymap.set("n", "<A-S-k>", "yyP", opts)

		-- visual mode block duplication (force linewise, no empty line)
		vim.keymap.set("x", "<A-S-j>", ":t'><CR>gv=gv", opts) -- duplicate below selection
		vim.keymap.set("x", "<A-S-k>", ":t'<-1<CR>gv=gv", opts) -- duplicate above selection
	end,
}
