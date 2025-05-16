return {
	{
		'folke/flash.nvim',
		event = "VeryLazy",
		config = function()
			vim.keymap.set('n', '<leader>w', function()
				require("flash").jump()
			end, { desc = 'flash' })
		end
	}
}
