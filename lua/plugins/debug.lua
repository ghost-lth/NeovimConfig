return {
	{
		'mfussenegger/nvim-dap',
		dependencies = {
			'rcarriga/nvim-dap-ui',
			'nvim-neotest/nvim-nio',
		},
		config = function()
			local dap = require('dap')
			local dapui = require('dapui')

			require('dapui').setup()

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end

			vim.keymap.set('n', '<space>b', dap.toggle_breakpoint)
			vim.keymap.set('n', '<F5>', dap.continue)
			vim.keymap.set('n', '<F10>', dap.step_over)
			vim.keymap.set('n', '<F11>', dap.step_into)
			vim.keymap.set('n', '<space>?', function()
				dapui.eval(nil, { enter = true })
			end)

			dap.adapters.coreclr = {
				type = 'executable',
				command = vim.fn.stdpath('data') .. '/mason/packages/netcoredbg/netcoredbg/netcoredbg',
				args = { '--interpreter=vscode' }
			}
			dap.configurations.cs = {
				{
					type = 'coreclr',
					name = 'Attach to Agent',
					request = 'attach',
					processId = function()
						return vim.fn.input('Enter process ID: ')
					end,
				},
			}
		end
	}
}
