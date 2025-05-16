return {
	{
		'akinsho/toggleterm.nvim',
		version = "*",
		config = function()
			require("toggleterm").setup({
				start_in_insert = true,
				persist_size = false,
				direction = "vertical",
				shade_terminals = false,
			})

			vim.keymap.set('n', "ot", function()
				local dir = vim.fn.expand("%:p:h")
				local name = "term_" .. tostring(math.random(10000, 99999))
				local cmd = string.format("ToggleTerm size=80 dir=%s direction=vertical name=%s",
					dir, name)
				vim.cmd(cmd)
			end)


			vim.api.nvim_create_autocmd("TermOpen", {
				callback = function()
					vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { buffer = true })
				end,
			})
		end,
	}
}
