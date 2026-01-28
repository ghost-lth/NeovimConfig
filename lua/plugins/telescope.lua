-- ~/.config/nvim/lua/plugins/telescope.lua
return {
	{
		"nvim-telescope/telescope.nvim",
		-- 建议用最新提交或去掉 tag（0.1.8 比较旧，预览更容易触发已废弃 API）
		-- tag = "0.1.8",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		opts = {
			defaults = {
				-- Layout configuration - optimized for fzf fuzzy search
				layout_strategy = "horizontal",
				layout_config = {
					horizontal = {
						preview_width = 0.65,     -- Preview takes 65% of width (MORE space!)
						results_width = 0.35,     -- Results take 35% of width (less needed with fzf)
					},
					width = 0.90,               -- Use 90% of screen width
					height = 0.85,              -- Use 85% of screen height
					preview_cutoff = 40,        -- Show preview if window > 40 cols
				},
				preview = {
					-- 关键：先关闭预览中的 Treesitter 高亮，避免触发旧 API 路径
					-- 即使你没装 nvim-treesitter，这里也能让 Telescope 预览稳定地回退到正则高亮
					treesitter = false,
					-- 可选：限制大文件以防卡顿
					filesize_limit = 10, -- MB
					timeout = 250,
				},
			},
			extensions = {
				fzf = {
					fuzzy = true, -- false will only do exact matching
					override_generic_sorter = true, -- override the generic sorter
					override_file_sorter = true, -- override the file sorter
					case_mode = "smart_case", -- or "ignore_case" or "respect_case"
					-- the default case_mode is "smart_case"
				}
			},
		},
		config = function(_, opts)
			local telescope = require("telescope")
			telescope.setup(opts)

			-- 先 setup，再定义键位（避免在模块未初始化前调用导致 nil）
			local builtin = require("telescope.builtin")

			vim.keymap.set("n", "<space>ff", function()
				require("telescope.builtin").find_files({
				})
			end, { desc = "Telescope find files (include hidden)" })

			vim.keymap.set("n", "<space>fb", builtin.buffers, { desc = "Telescope find buffers" })

			vim.keymap.set("n", "<space>fc", function()
				require("telescope.builtin").find_files({
					cwd = vim.fn.stdpath("config"), -- 查 ~/.config/nvim
					-- 让 find_files 只列出 .http/.rest
					find_command = { "rg", "--files", "--glob", "*.http", "--glob", "*.rest", "--glob", "*.lua" },
				})
			end, { desc = "Telescope find config (.http/.rest)" })


			vim.keymap.set("n", "gi", builtin.lsp_implementations,
				{ desc = "Telescope goto lsp_implementations" })
			vim.keymap.set("n", "lr", builtin.lsp_references, { desc = "Telescope lsp references" })

			-- 如果你有用 fzf 扩展，记得在 setup 之后再加载：
			pcall(telescope.load_extension, "fzf")
		end,
	},
}
