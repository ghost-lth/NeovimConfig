return {
	{
		'nvimdev/lspsaga.nvim',
		event = "LspAttach",
		config = function()
			require("lspsaga").setup({})

			vim.keymap.set("n", "gp", "<cmd>Lspsaga peek_definition<CR>")
		end,
	}
}
