-- ~/.config/nvim/lua/plugins/telescope.lua
return {
	{
		"nvim-telescope/telescope.nvim",
		-- 建议用最新提交或去掉 tag（0.1.8 比较旧，预览更容易触发已废弃 API）
		-- tag = "0.1.8",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			defaults = {
				preview = {
					-- 关键：先关闭预览中的 Treesitter 高亮，避免触发旧 API 路径
					-- 即使你没装 nvim-treesitter，这里也能让 Telescope 预览稳定地回退到正则高亮
					treesitter = false,
					-- 可选：限制大文件以防卡顿
					filesize_limit = 10, -- MB
					timeout = 250,
				},
			},
		},
		config = function(_, opts)
			local telescope = require("telescope")
			telescope.setup(opts)

			-- 先 setup，再定义键位（避免在模块未初始化前调用导致 nil）
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<space>ff", builtin.find_files, { desc = "Telescope find files" })
			vim.keymap.set("n", "<space>fb", builtin.buffers, { desc = "Telescope find buffers" })
			vim.keymap.set("n", "<space>fc", function()
				builtin.find_files({ cwd = vim.fn.stdpath("config") })
			end)
			vim.keymap.set("n", "gi", builtin.lsp_implementations,
				{ desc = "Telescope goto lsp_implementations" })
			vim.keymap.set("n", "lr", builtin.lsp_references, { desc = "Telescope lsp references" })

			-- 如果你有用 fzf 扩展，记得在 setup 之后再加载：
			-- pcall(telescope.load_extension, "fzf")
		end,
	},
}
