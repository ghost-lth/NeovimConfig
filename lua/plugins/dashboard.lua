return {
	{
		'nvimdev/dashboard-nvim',
		dependencies = { { 'nvim-tree/nvim-web-devicons' } },
		event = 'VimEnter',
		config = function()
			-- Custom highlight groups for Tokyo Night theme matching
			vim.api.nvim_set_hl(0, 'DashboardHeader', { fg = '#86e1fc' }) -- Cyan
			vim.api.nvim_set_hl(0, 'DashboardIcon', { fg = '#82aaff' })   -- Blue
			vim.api.nvim_set_hl(0, 'DashboardDesc', { fg = '#c099ff' })   -- Purple
			vim.api.nvim_set_hl(0, 'DashboardKey', { fg = '#c3e88d' })    -- Green
			vim.api.nvim_set_hl(0, 'DashboardFooter', { fg = '#828bb8' }) -- Gray

			local db = require("dashboard")
			db.setup({
				theme = 'doom',
				config = {
					header = {
						"                                                       ",
						"                                                       ",
						"  ╔═══════════════════════════════════════════════╗  ",
						"  ║                                               ║  ",
						"  ║          ███╗   ██╗██╗   ██╗██╗███╗   ███╗   ║  ",
						"  ║          ████╗  ██║██║   ██║██║████╗ ████║   ║  ",
						"  ║          ██╔██╗ ██║██║   ██║██║██╔████╔██║   ║  ",
						"  ║          ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║   ║  ",
						"  ║          ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║   ║  ",
						"  ║          ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝   ║  ",
						"  ║                                               ║  ",
						"  ║      [ Mr.Terry's Terminal Commander ]       ║  ",
						"  ║                                               ║  ",
						"  ╚═══════════════════════════════════════════════╝  ",
						"                                                       ",
						"                                                       ",
					},
					center = {
						{
							icon = '   ',
							icon_hl = 'DashboardIcon',
							desc = 'Ask AI                   ',
							desc_hl = 'DashboardDesc',
							key = 'a',
							key_hl = 'DashboardKey',
							key_format = ' %s',
							action = 'AvanteAsk'
						},
						{
							icon = '   ',
							icon_hl = 'DashboardIcon',
							desc = 'Find File                ',
							desc_hl = 'DashboardDesc',
							key = 'f',
							key_hl = 'DashboardKey',
							key_format = ' %s',
							action = 'Telescope find_files'
						},
						{
							icon = '   ',
							icon_hl = 'DashboardIcon',
							desc = 'Find Config              ',
							desc_hl = 'DashboardDesc',
							key = 'c',
							key_hl = 'DashboardKey',
							key_format = ' %s',
							action = 'lua require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })'
						},
						{
							icon = '   ',
							icon_hl = 'DashboardIcon',
							desc = 'File Explorer            ',
							desc_hl = 'DashboardDesc',
							key = 'l',
							key_hl = 'DashboardKey',
							key_format = ' %s',
							action = 'lua require("nvim-tree.api").tree.toggle()'
						},
						{
							icon = '   ',
							icon_hl = 'DashboardIcon',
							desc = 'New File                 ',
							desc_hl = 'DashboardDesc',
							key = 'n',
							key_hl = 'DashboardKey',
							key_format = ' %s',
							action = 'enew'
						},
						{
							icon = '   ',
							icon_hl = 'DashboardIcon',
							desc = 'Recent Files             ',
							desc_hl = 'DashboardDesc',
							key = 'r',
							key_hl = 'DashboardKey',
							key_format = ' %s',
							action = 'Telescope oldfiles'
						},
						{
							icon = '   ',
							icon_hl = 'DashboardIcon',
							desc = 'Quit Neovim              ',
							desc_hl = 'DashboardDesc',
							key = 'q',
							key_hl = 'DashboardKey',
							key_format = ' %s',
							action = 'qa'
						},
					},
					footer = function()
						-- Get plugin stats from lazy.nvim
						local stats = require("lazy").stats()
						local loaded = stats.loaded
						local total = stats.count
						local startup_time = math.floor(stats.startuptime * 100) / 100

						-- Curated developer quotes
						local quotes = {
							"💡 Talk is cheap. Show me the code. - Linus Torvalds",
							"🚀 The best error message is the one that never shows up.",
							"✨ Code never lies, comments sometimes do.",
							"🎯 Make it work, make it right, make it fast.",
							"⚡ Simplicity is the soul of efficiency.",
						}

						-- Select random quote
						math.randomseed(os.time())
						local quote = quotes[math.random(#quotes)]

						return {
							"",
							"━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━",
							"⚡ Loaded " .. loaded .. "/" .. total .. " plugins in " .. startup_time .. "ms",
							quote,
							"",
						}
					end
				}
			})
		end
	}
}
