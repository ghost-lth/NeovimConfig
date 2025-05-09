return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason").setup()
			require("mason-lspconfig").setup({
				ensure_installed = { "omnisharp" },
			})
		end,
	},
	{
		'hrsh7th/nvim-cmp',
		dependencies = {
			'neovim/nvim-lspconfig',
			'hrsh7th/cmp-nvim-lsp',
			'hrsh7th/cmp-buffer',
			'hrsh7th/cmp-path',
			'hrsh7th/cmp-cmdline',
		},
		config = function()
			local cmp = require 'cmp'
			cmp.setup(
				{
					window = {
						completion = cmp.config.window.bordered(),
						documentation = cmp.config.window.bordered(),
					},
					mapping = cmp.mapping.preset.insert({
						['<C-b>'] = cmp.mapping.scroll_docs(-4),
						['<C-f>'] = cmp.mapping.scroll_docs(4),
						['<C-Space>'] = cmp.mapping.complete(),
						['<C-e>'] = cmp.mapping.abort(),
						['<CR>'] = cmp.mapping.confirm({ select = true }),
					}),
					sources = cmp.config.sources(
						{
							{ name = 'nvim_lsp' },
						},
						{
							{ name = 'buffer' },
						})
				}
			)

			local capabilities = require('cmp_nvim_lsp').default_capabilities()
			local lspconfig = require("lspconfig")
			lspconfig.omnisharp.setup({
				cmd = { 'omnisharp' },
				vim.api.nvim_create_autocmd('LspAttach', {
					callback = function(args)
						local client = vim.lsp.get_client_by_id(args.data.client_id)
						if not client then return end

						if client.supports_method('textDocument/formatting', 0) then
							vim.api.nvim_create_autocmd('BufWritePre', {
								buffer = args.buf,
								callback = function()
									vim.lsp.buf.format()
								end,
							})
						end
					end,
				}),
				setting = {
					omnisharp = {
						-- Roslyn 扩展选项，用于增强智能感知和补全功能
						RoslynExtensionsOptions = {
							EnableAnalyzersSupport = true, -- 启用 Roslyn 分析器支持
							EnableImportCompletion = true, -- 启用 using 自动补全
							EnableAsyncCompletion = true, -- 启用异步补全支持
						},

						EnableEditorConfigSupport = true,
						EnableMsBuildLoadProjectsOnDemand = true, -- 项目按需加载，加快启动速度
						MSBuild = {
							EnablePackageAutoRestore = true,
						},
						FormattingOptions = {
							enableEditorConfigSupport = true,
						},
					}
				},
				capabilities = capabilities,
			})
		end
	}
}
