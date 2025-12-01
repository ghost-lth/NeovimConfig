return {
	{
		"nvimdev/lspsaga.nvim",
		event = "LspAttach",
		config = function()
			require("lspsaga").setup({
				lightbulb = {
					enable = false,  -- 关闭小灯泡
				},
			})

			-- 安全触发 peek_definition，避免在浮窗中递归调用
			local function safe_peek_definition()
				local win_config = vim.api.nvim_win_get_config(0)
				if win_config.relative ~= "" then
					-- 当前是浮窗窗口，跳过
					return
				end
				vim.cmd("Lspsaga peek_definition")
			end

			vim.keymap.set("n", "gp", safe_peek_definition, { noremap = true, silent = true })
		end,
	}
}
