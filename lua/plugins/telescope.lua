-- ~/.config/nvim/lua/plugins/telescope.lua
return {
	{
		"nvim-telescope/telescope.nvim",
		-- Recommend using latest commit or removing the tag (0.1.8 is old and preview may hit deprecated APIs).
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
					-- Key: disable Treesitter highlighting in preview to avoid deprecated API paths.
					-- Even without nvim-treesitter, this keeps preview stable with regex highlighting.
					treesitter = false,
					-- Optional: limit large files to reduce stutter.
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

			-- Setup first, then define keymaps (avoid nil before module init).
			local builtin = require("telescope.builtin")
			local function git_root()
				local buffer_path = vim.api.nvim_buf_get_name(0)
				local search_path = buffer_path ~= "" and vim.fs.dirname(buffer_path) or vim.uv.cwd()
				local git_dir = vim.fs.find(".git", { path = search_path, upward = true })[1]

				return git_dir and vim.fs.dirname(git_dir) or vim.uv.cwd()
			end

			vim.keymap.set("n", "<space>ff", function()
				require("telescope.builtin").find_files({
					cwd = git_root(),
				})
			end, { desc = "Telescope find files (include hidden)" })

			vim.keymap.set("n", "<space>fb", builtin.buffers, { desc = "Telescope find buffers" })

			vim.keymap.set("n", "<space>fc", function()
				require("telescope.builtin").find_files({
					cwd = vim.fn.stdpath("config"), -- Search ~/.config/nvim
					-- Limit find_files to .http/.rest/.lua
					find_command = { "rg", "--files", "--glob", "*.http", "--glob", "*.rest", "--glob", "*.lua" },
				})
			end, { desc = "Telescope find config (.http/.rest)" })


			vim.keymap.set("n", "gi", builtin.lsp_implementations,
				{ desc = "Telescope goto lsp_implementations" })
			vim.keymap.set("n", "lr", builtin.lsp_references, { desc = "Telescope lsp references" })

			-- If you use the fzf extension, load it after setup.
			pcall(telescope.load_extension, "fzf")
		end,
	},
}
