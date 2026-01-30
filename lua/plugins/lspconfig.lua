return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			'neovim/nvim-lspconfig',
		},
		config = function()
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


			-- 统一降低文本变更触发频率（可放在全局）
			local lsp_flags = { debounce_text_changes = 200 }

			vim.lsp.config("roslyn", {
				cmd = {
					"/Volumes/ExternalSSD/nvim/roslyn-x64/bin/roslyn",
				},
				flags = lsp_flags,
				capabilities = capabilities,
				settings = {
					-- 背景分析“收紧”——性能收益显著（字段命名依不同版本可能略有差异）
					["csharp|background_analysis"] = {
						open_files_only = true, -- 仅分析已打开文件
						analyze_generated_files = false -- 源生成文件先不做背景分析
					},

					-- 关闭 CodeLens（引用/测试等在大仓库会变慢；需要时再恢复）
					["csharp|code_lens"] = {
						dotnet_enable_references_code_lens = false,
						dotnet_enable_tests_code_lens = false,
					},

					-- 补全策略降负：先关闭“未导入类型/扩展方法”等
					["csharp|completion"] = {
						show_unimported_types    = false,
						show_extension_methods   = false,
						enable_regex_completions = false,
					},

					-- Inlay Hints 全面关闭（与你原配置相反；如需，可只开某两项）
					["csharp|inlay_hints"] = {
						csharp_enable_inlay_hints_for_implicit_object_creation = false,
						csharp_enable_inlay_hints_for_implicit_variable_types  = false,
						csharp_enable_inlay_hints_for_lambda_parameter_types   = false,
					},

					-- 符号搜索降负（不在引用程序集里找）
					["csharp|symbol_search"] = {
						search_in_reference_assemblies = false,
					},

					-- 保留 .editorconfig 支持但禁用 LSP 格式化（避免编辑时触发）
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
