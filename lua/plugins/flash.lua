return {
	{
		'folke/flash.nvim',
		event = "VeryLazy",
		config = function()
			vim.keymap.set('n', '<leader>w', function()
				require("flash").jump({
					pattern = [[\<\w\w\w*\>]],
					label = {
						after = false,
						before = true,
						style = 'overlay',
					},
					search = {
						mode = 'search',
						max_length = 0,
					},
				})
			end, { desc = 'flash' })
		end
	}
}
