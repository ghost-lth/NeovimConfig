return {
	{
		'nvim-telescope/telescope.nvim',
		tag = '0.1.8',
		dependencies = {
			'nvim-lua/plenary.nvim',
		},
		config = function()
			local builtin = require('telescope.builtin')
			vim.keymap.set('n', '<space>ff', builtin.find_files, { desc = 'Telescope find files' })
			vim.keymap.set('n', '<space>fb', builtin.buffers, { desc = 'Telescope find_buffers' })
			vim.keymap.set('n', '<space>fc', function()
				builtin.find_files {cwd = vim.fn.stdpath('config')}
			end)
			vim.keymap.set('n', 'gi', function ()
					builtin.lsp_implementations()
			end, { desc = 'Telescope goto lsp_implementations'})
			vim.keymap.set('n', 'lr', function ()
					builtin.lsp_references()
			end)
		end
	}
}
