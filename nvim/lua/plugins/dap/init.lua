return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"leoluz/nvim-dap-go", -- Go support
			"rcarriga/nvim-dap-ui", -- UI
			"theHamsta/nvim-dap-virtual-text", -- Virtual text
			"williamboman/mason.nvim", -- For js-debug-adapter installation
			"nvim-neotest/nvim-nio", -- required by dap-ui
		},
		config = function()
			local dap = require("dap")
			local ui = require("dapui")
			local dapvt = require("nvim-dap-virtual-text")

			-- Setup DAP UI and virtual text
			ui.setup()
			dapvt.setup()

			-- Go DAP support
			require("dap-go").setup()

			-- Node.js / TypeScript DAP via Mason js-debug-adapter (old Mason structure)

			local mason_path = vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug"

			dap.adapters.pwa_node = {
				type = "executable",
				command = "node",
				args = { mason_path .. "/src/dapDebugServer.js" },
			}

			for _, lang in ipairs({ "javascript", "typescript" }) do
				dap.configurations[lang] = {
					{
						name = "Launch file",
						type = "pwa_node",
						request = "launch",
						program = "${file}",
						cwd = vim.fn.getcwd(),
						console = "integratedTerminal",
					},
				}
			end

			-- Keymaps for DAP
			local map = vim.keymap.set
			map("n", "<space>b", dap.toggle_breakpoint)
			map("n", "<space>gb", dap.run_to_cursor)
			map("n", "<space>?", function()
				ui.eval(nil, { enter = true })
			end)
			map("n", "<F1>", dap.continue)
			map("n", "<F2>", dap.step_into)
			map("n", "<F3>", dap.step_over)
			map("n", "<F4>", dap.step_out)
			map("n", "<F5>", dap.step_back)
			map("n", "<F13>", dap.restart)
			map("n", "<Leader>dr", dap.repl.open)
			map("n", "<Leader>dl", dap.run_last)

			-- Auto open/close UI
			dap.listeners.after.event_initialized["dapui_config"] = function()
				ui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				ui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				ui.close()
			end
		end,
	},
}
