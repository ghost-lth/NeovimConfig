return {
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function(_, opts)
			require("nvim-autopairs").setup(opts)

			-- If you also use nvim-cmp, add this
			local cmp_autopairs = require("nvim-autopairs.completion.cmp")
			local cmp_ok, cmp = pcall(require, "cmp")
			if cmp_ok then
				cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
			end
		end
	}

}
