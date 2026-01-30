return {
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		config = function()
			require("lspsaga").setup({
				lightbulb = {
					enable = false, -- Disable the lightbulb indicator
				},
			})

			-- Safely trigger peek_definition to avoid recursion in floating windows
			local function safe_peek_definition()
				local win_config = vim.api.nvim_win_get_config(0)
				if win_config.relative ~= "" then
					-- Already in a floating window; skip
					return
				end
				vim.cmd("Lspsaga peek_definition")
			end

			vim.keymap.set("n", "gp", safe_peek_definition, { noremap = true, silent = true })
		end,
	}
}
