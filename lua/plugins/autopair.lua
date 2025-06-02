return {
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function(_, opts)
			require("nvim-autopairs").setup(opts)

			-- 如果你还用了 nvim-cmp，可以加上这个
			local cmp_autopairs = require("nvim-autopairs.completion.cmp")
			local cmp_ok, cmp = pcall(require, "cmp")
			if cmp_ok then
				cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
			end
		end
	}

}
