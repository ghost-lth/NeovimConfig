-- ~/.config/nvim/lua/plugins/kulala.lua
return {
	{
		"mistweaverco/kulala.nvim",
		ft = { "http", "rest" }, -- 只在 .http/.rest 文件加载
		opts = {
			-- 如果你希望全局键位（所有 buffer 都可用），设为 true
			-- 但一般建议保持 false，仅在 http/rest 文件里启用，避免污染其他文件类型
			global_keymaps = false, -- 默认 false
			global_keymaps_prefix = "<leader>R", -- 全局前缀（如果启用）
			kulala_keymaps_prefix = "", -- 针对 http buffer 的前缀（可留空）
			-- 其他配置项可参考 README “Configuration options”
		},
		keys = {
			{ "<leader>Rs", desc = "Send request" }, -- 发送光标处请求
			{ "<leader>Ra", desc = "Send all requests" }, -- 发送当前文件全部请求
			{ "<leader>Rb", desc = "Open scratchpad" }, -- 打开 scratchpad（临时请求面板）
		},
	},
}
