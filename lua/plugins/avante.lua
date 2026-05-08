return {
	{
		"yetone/avante.nvim",
		build = "make",
		event = "VeryLazy",
		version = false,
		---@module 'avante'
		---@type avante.Config
		opts = {
			provider = "opencode",
			windows = {
				width = 40,
			},
			mappings = {
				ask = "<leader>aa",
			},
			acp_providers = {
				opencode = {
					command = "/opt/homebrew/bin/opencode",
					args = { "acp" },
					env = {
						OPENCODE_DISABLE_AUTOUPDATE = "1",
						OPENCODE_EXPERIMENTAL_LSP_TOOL = "true",
					},
				},
			},
		},
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
	},
}
