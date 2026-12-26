return {
	{
		"nvim-flutter/flutter-tools.nvim",
		lazy = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"stevearc/dressing.nvim", -- opcional: mejores menús para elegir dispositivo
			"mfussenegger/nvim-dap", -- asegura cargar nvim-dap y nvim-dap-ui (configurados en kickstart/plugins/debug.lua)
		},
		config = function()
			require("flutter-tools").setup({
				widget_guides = { enabled = true }, -- líneas verticales para leer árboles de widgets
				closing_tags = {
					enabled = true,
					prefix = " // ",
				},
				outline = {
					auto_open = false, -- abrir con :FlutterOutlineToggle
				},
				debugger = {
					enabled = true, -- integra automáticamente con nvim-dap
					exception_breakpoints = {},
					register_configurations = function(_)
						local dap = require("dap")
						dap.configurations.dart = dap.configurations.dart or {}
						local ok, vscode = pcall(require, "dap.ext.vscode")
						if ok then
							for _, cfg in ipairs(vscode.getconfigs()) do
								if cfg.type == "dart" then
									table.insert(dap.configurations.dart, cfg)
								end
							end
						end
					end,
				},
				lsp = {
					color = { enabled = true },
					settings = {
						showTodos = true,
						completeFunctionCalls = true,
						renameFilesWithClasses = "prompt",
						updateImportsOnRename = true,
					},
				},
			})
		end,
	},
}
