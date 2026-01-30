-- ~/.config/nvim/lua/plugins/kulala.lua
return {
	{
		"mistweaverco/kulala.nvim",
		ft = { "http", "rest" }, -- Only load for .http/.rest files
		opts = {
			-- Set true for global keymaps (all buffers)
			-- Recommended false so http/rest files only, avoiding other filetypes
			global_keymaps = false, -- Default false
			global_keymaps_prefix = "<leader>R", -- Global prefix (if enabled)
			kulala_keymaps_prefix = "", -- Prefix for http buffers (can be empty)
			-- See README for additional configuration options
		},
		keys = {
			{ "<leader>Rs", desc = "Send request" }, -- Send request under cursor
			{ "<leader>Ra", desc = "Send all requests" }, -- Send all requests in file
			{ "<leader>Rb", desc = "Open scratchpad" }, -- Open scratchpad
		},
	},
}
