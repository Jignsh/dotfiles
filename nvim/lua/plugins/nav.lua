return {
	{
		"SmiteshP/nvim-navic",
		dependencies = {
			"neovim/nvim-lspconfig",
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			local navic = require("nvim-navic")
			local lspconfig = require("lspconfig")

			navic.setup({
				highlight = true,
				separator = "  ",
				depth_limit = 5,
				depth_limit_indicator = "..",
			})

			local on_attach = function(client, bufnr)
				if client.server_capabilities.documentSymbolProvider then
					navic.attach(client, bufnr)
				end
			end

			-- Lua LSP
			lspconfig.lua_ls.setup({ on_attach = on_attach })

			-- TypeScript LSP (correct replacement for tsserver is tsserver/ts_ls depending on your lspconfig version)
			lspconfig.ts_ls.setup({
				on_attach = on_attach,
				root_dir = lspconfig.util.root_pattern("package.json", "tsconfig.json", ".git"),
			})

			-- force colors after colorscheme loads
			--
			-- show breadcrumbs in winbar
			vim.o.winbar = "%{%v:lua.require'nvim-navic'.get_location()%}"
		end,
	},

	{
		"SmiteshP/nvim-navbuddy",
		dependencies = {
			"SmiteshP/nvim-navic",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			local navbuddy = require("nvim-navbuddy")

			navbuddy.setup({
				window = {
					border = "rounded",
					size = "60%",
					position = "50%",
				},
				lsp = { auto_attach = true },
			})

			-- transparent background for navbuddy
			vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
			vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })

			vim.keymap.set("n", "<leader>nb", function()
				navbuddy.open()
			end, { desc = "Open Navbuddy" })
		end,
	},
}
