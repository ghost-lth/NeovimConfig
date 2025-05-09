return {
	{
		'nvimdev/dashboard-nvim',
		dependencies = { { 'nvim-tree/nvim-web-devicons' } },
		event = 'VimEnter',
		config = function()
			local db = require("dashboard")
			db.setup({
				theme = 'doom',
				config = {

					header = {
						"██╗    ██╗███████╗ ██╗      ██████╗ ██████╗ ███╗   ███╗ ███████╗",
						"██║    ██║██╔════╝ ██║     ██╔════╝██╔═══██╗████╗ ████║ ██╔════╝",
						"██║ █╗ ██║█████╗   ██║     ██║     ██║   ██║██╔████╔██║ █████╗  ",
						"██║███╗██║██╔══╝   ██║     ██║     ██║   ██║██║╚██╔╝██║ ██╔══╝  ",
						"╚███╔███╔╝███████╗ ███████╗╚██████╗╚██████╔╝██║ ╚═╝ ██║ ███████╗",
						" ╚══╝╚══╝ ╚══════╝ ╚══════╝ ╚═════╝ ╚═════╝ ╚═╝     ╚═╝ ╚══════╝",
						"             [ W E L C O M E ,   Mr.Terry ]       ",
					},
					center = {
						{
							icon = ' ',
							icon_hl = 'Title',
							desc = 'Find File           ',
							desc_hl = 'String',
							keymap = 'SPC f f',
							key_hl = 'Number',
							key = '.',
							key_format = ' %s',
							action = 'lua print(2)'
						},
						{
							icon = ' ',
							icon_hl = 'Title',
							desc = 'Find Config           ',
							desc_hl = 'String',
							keymap = 'SPC f c',
							key_hl = 'Number',
							key = '.',
							key_format = ' %s',
							action = 'lua print(2)'
						},
						{
							icon = ' ',
							icon_hl = 'Title',
							desc = 'Goto Implement           ',
							desc_hl = 'String',
							keymap = 'normal mode gi',
							key = '.',
							key_hl = 'Number',
							key_format = ' %s',
							action = 'lua print(2)'
						},
						{
							icon = ' ',
							icon_hl = 'Title',
							desc = 'List Dir           ',
							desc_hl = 'String',
							keymap = 'normal mode ls',
							key = '.',
							key_hl = 'Number',
							key_format = ' %s',
							action = 'lua print(2)'
						},
						{
							icon = ' ',
							icon_hl = 'Title',
							desc = 'List Reference           ',
							desc_hl = 'String',
							keymap = 'normal mode ls',
							key = '.',
							key_hl = 'Number',
							key_format = ' %s',
							action = 'lua print(2)'
						},
						{
							icon = ' ',
							icon_hl = 'Title',
							desc = 'Find Buffer           ',
							desc_hl = 'String',
							keymap = 'SPC f b',
							key_hl = 'Number',
							key = '.',
							key_format = ' %s',
							action = 'lua print(2)'
						},

					},
					footer = {} -- your footer
				}
			})
		end
	}
}
