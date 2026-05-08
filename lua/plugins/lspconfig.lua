return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			'neovim/nvim-lspconfig',
		},
		config = function()
			vim.opt.laststatus = 3

			-- Mason install path on ExternalSSD
			local mason_path = "/Volumes/ExternalSSD/nvim/mason"
			vim.env.MASON = mason_path
			
			-- Check if ExternalSSD is mounted
			local ssd_mounted = vim.fn.isdirectory(mason_path) == 1
			if not ssd_mounted then
				vim.notify(
					"Warning: ExternalSSD not mounted! Mason packages may not be available.",
					vim.log.levels.WARN
				)
			end
			
			require("mason").setup({
				install_root_dir = mason_path,
				registries = {
					"github:mason-org/mason-registry",
					"github:Crashdummyy/mason-registry",
				},
			})
			require("mason-lspconfig").setup()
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

			local capabilities = require("cmp_nvim_lsp").default_capabilities()


			-- Reduce text change debounce frequency (can be global).
			local lsp_flags = { debounce_text_changes = 200 }

			vim.lsp.config("roslyn", {
				cmd_env = {
					DOTNET_ROOT = "/Volumes/ExternalSSD/repo/work/dotnet-sdk-10.0.201-osx-arm64",
					DOTNET_MULTILEVEL_LOOKUP = "0",
					DOTNET_HOST_PATH = "/Volumes/ExternalSSD/repo/work/dotnet-sdk-10.0.201-osx-arm64/dotnet",
					PATH = "/Volumes/ExternalSSD/repo/work/dotnet-sdk-10.0.201-osx-arm64:" .. vim.env.PATH,
				},
				flags = lsp_flags,
				capabilities = capabilities,
				settings = {
					-- Tighten background analysis for performance (field names may vary by version).
					["csharp|background_analysis"] = {
						open_files_only = true, -- Only analyze open files
						analyze_generated_files = false -- Skip background analysis for generated files
					},

					-- Disable CodeLens (references/tests can be slow in large repos; re-enable if needed).
					["csharp|code_lens"] = {
						dotnet_enable_references_code_lens = false,
						dotnet_enable_tests_code_lens = false,
					},

					-- Completion performance: disable unimported types/extension methods first.
					["csharp|completion"] = {
						show_unimported_types    = false,
						show_extension_methods   = false,
						enable_regex_completions = false,
					},

					-- Disable inlay hints (enable selectively if needed).
					["csharp|inlay_hints"] = {
						csharp_enable_inlay_hints_for_implicit_object_creation = false,
						csharp_enable_inlay_hints_for_implicit_variable_types  = false,
						csharp_enable_inlay_hints_for_lambda_parameter_types   = false,
					},

					-- Reduce symbol search (do not search reference assemblies).
					["csharp|symbol_search"] = {
						search_in_reference_assemblies = false,
					},

					-- Keep .editorconfig support but disable LSP formatting (avoid editor-triggered format).
					["csharp|formatting"] = {
						enable_editorconfig_support = true,
						enable_lsp_formatting       = false,
					},
				},
			})

			vim.lsp.enable("roslyn")

			vim.api.nvim_create_autocmd("BufWritePre", {
				group = vim.api.nvim_create_augroup("LspAutoFormat", { clear = true }),
				callback = function()
					if vim.bo.filetype == "liquid" then
						return
					end
					vim.lsp.buf.format({
						async = false,
						timeout_ms = 3000,
					})
				end,
			})

			vim.keymap.set("n", "gd", vim.lsp.buf.definition, { noremap = true, silent = true })
			vim.keymap.set("n", "gD", vim.lsp.buf.definition, { noremap = true, silent = true })
			vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { noremap = true, silent = true })
			vim.keymap.set("n", "gr", vim.lsp.buf.references, { noremap = true, silent = true })
			vim.keymap.set("n", "K", vim.lsp.buf.hover, { noremap = true, silent = true })
			vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { noremap = true, silent = true })
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { noremap = true, silent = true })



			vim.diagnostic.config {
				virtual_text = {
					severity = { min = vim.diagnostic.severity.HINT },
				},
				signs = true,
				underline = true,
				update_in_insert = false,
				severity_sort = true,
			}
		end
	}
}
