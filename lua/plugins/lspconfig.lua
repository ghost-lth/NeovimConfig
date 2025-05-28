return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			'neovim/nvim-lspconfig',
			'Hoffs/omnisharp-extended-lsp.nvim'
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
				cmd = { 'dotnet', vim.fn.stdpath('data') .. '/mason/packages/omnisharp/libexec/OmniSharp.dll' },
				settings = {
					RoslynExtensionsOptions = {
						EnableAnalyzersSupport = true,
						EnableImportCompletion = true,
						EnableAsyncCompletion = true,
						DocumentAnalysisTimeoutMs = 30000,
						EnableDecompilationSupport = true,
					},
					MsBuild = {
						EnablePackageAutoRestore = true,
					},
					FormattingOptions = {
						EnableEditorConfigSupport = true,
					},
				},
				capabilities = capabilities,
				vim.keymap.set("n", "gd", require("omnisharp_extended").telescope_lsp_definition,
					{ noremap = true }),
				vim.keymap.set("n", "qf", vim.lsp.buf.code_action, { desc = "C# LSP quick fix" }),
			})

			vim.diagnostic.config {
				virtual_text = {
					severity = { min = vim.diagnostic.severity.HINT },
				},
				signs = true,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
			}

			vim.api.nvim_create_autocmd('LspAttach', {
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					if not client then return end

					local supported_filetypes = { cs = true, lua = true }

					if client.supports_method('textDocument/formatting', 0) and
					    supported_filetypes[vim.bo.filetype]
					then
						vim.api.nvim_create_autocmd('BufWritePre', {
							buffer = args.buf,
							callback = function()
								vim.lsp.buf.format()
							end,
						})
					end
				end,
			})
		end
	}
}
