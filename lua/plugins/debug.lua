return {
	{
		'mfussenegger/nvim-dap',
		dependencies = {
			'rcarriga/nvim-dap-ui',
			'nvim-neotest/nvim-nio',
		},
		config = function()
			local dap = require('dap')
			local dapui = require('dapui')

			require('dapui').setup()

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end

			vim.keymap.set('n', '<space>b', dap.toggle_breakpoint)
			vim.keymap.set('n', '<F5>', dap.continue)
			vim.keymap.set('n', '<F10>', dap.step_over)
			vim.keymap.set('n', '<F11>', dap.step_into)
			vim.keymap.set('n', '<space>?', function()
				dapui.eval(nil, { enter = true })
			end)

			dap.adapters.coreclr = {
				type = 'executable',
				command = vim.fn.stdpath('data') .. '/mason/packages/netcoredbg/netcoredbg/netcoredbg',
				args = { '--interpreter=vscode' }
			}
			dap.configurations.cs = {
				{
					type = "coreclr",
					name = "Launch Picasso Gateway Api",
					request = "launch",
					program =
					"D:/repos/picasso/Service.Gateway/Api/bin/Debug/net9.0/Picasso.Agent.Api.dll",
					cwd = "D:/repos/picasso/Service.Gateway/Api/",
					env = {
						["ASPNETCORE_ENVIRONMENT"] = "Development",
						["ASPNETCORE_HTTPS_PORT"] = "7350",
						["ASPNETCORE_URLS"] = "https://localhost:7350;http://localhost:8081",
						["ConnectionStrings__BlobConnection"] =
						"DefaultEndpointsProtocol=http;AccountName=devstoreaccount1;AccountKey=Eby8vdM02xNOcqFlqUwJPLlmEtlCDXJ1OUzFT50uSRZ6IFsuFq2UVErCz4I6tq/K1SZFPTOtr/KBHBeksoGMGw==;BlobEndpoint=http://127.0.0.1:55093/devstoreaccount1;",
						["ConnectionStrings__PicassoEventHubs"] =
						"Endpoint=sb://localhost:55088;SharedAccessKeyName=RootManageSharedAccessKey;SharedAccessKey=SAS_KEY_VALUE;UseDevelopmentEmulator=true",
						["ConnectionStrings__QueueConnection"] =
						"DefaultEndpointsProtocol=http;AccountName=devstoreaccount1;AccountKey=Eby8vdM02xNOcqFlqUwJPLlmEtlCDXJ1OUzFT50uSRZ6IFsuFq2UVErCz4I6tq/K1SZFPTOtr/KBHBeksoGMGw==;QueueEndpoint=http://127.0.0.1:55095/devstoreaccount1;",
						["ConnectionStrings__RedisGlobal"] =
						"localhost:55090,password=h5aryErjex3rHHnMac54QB",
						["ConnectionStrings__RedisRegional"] =
						"localhost:55090,password=h5aryErjex3rHHnMac54QB",
						["ConnectionStrings__TableConnection"] =
						"DefaultEndpointsProtocol=http;AccountName=devstoreaccount1;AccountKey=Eby8vdM02xNOcqFlqUwJPLlmEtlCDXJ1OUzFT50uSRZ6IFsuFq2UVErCz4I6tq/K1SZFPTOtr/KBHBeksoGMGw==;TableEndpoint=http://127.0.0.1:55091/devstoreaccount1;",
						["DOTNET_LAUNCH_PROFILE"] = "https",
						["DOTNET_SYSTEM_CONSOLE_ALLOW_ANSI_COLOR_REDIRECTION"] = "true",
						["LOGGING__CONSOLE__FORMATTERNAME"] = "simple",
						["OTEL_BLRP_SCHEDULE_DELAY"] = "1000",
						["OTEL_BSP_SCHEDULE_DELAY"] = "1000",
						["OTEL_DOTNET_EXPERIMENTAL_ASPNETCORE_DISABLE_URL_QUERY_REDACTION"] =
						"true",
						["OTEL_DOTNET_EXPERIMENTAL_HTTPCLIENT_DISABLE_URL_QUERY_REDACTION"] =
						"true",
						["OTEL_DOTNET_EXPERIMENTAL_OTLP_EMIT_EVENT_LOG_ATTRIBUTES"] = "true",
						["OTEL_DOTNET_EXPERIMENTAL_OTLP_EMIT_EXCEPTION_LOG_ATTRIBUTES"] = "true",
						["OTEL_DOTNET_EXPERIMENTAL_OTLP_RETRY"] = "in_memory",
						["OTEL_EXPORTER_OTLP_ENDPOINT"] = "https://localhost:21179",
						["OTEL_EXPORTER_OTLP_PROTOCOL"] = "grpc",
						["OTEL_METRICS_EXEMPLAR_FILTER"] = "trace_based",
						["OTEL_METRIC_EXPORT_INTERVAL"] = "1000",
						["OTEL_RESOURCE_ATTRIBUTES"] = "service.instance.id=srmuezgu",
						["OTEL_SERVICE_NAME"] = "gateway",
						["OTEL_TRACES_SAMPLER"] = "always_on",
						["services__activation__http__0"] = "http://localhost:8094",
						["services__activation__https__0"] = "https://localhost:7364",
						["services__agent__http__0"] = "http://localhost:8091",
						["services__agent__https__0"] = "https://localhost:7361",
						["services__async-workers__http__0"] = "http://localhost:8095",
						["services__async-workers__https__0"] = "https://localhost:7365",
						["services__attachments__http__0"] = "http://localhost:8086",
						["services__attachments__https__0"] = "https://localhost:7355",
						["services__bridge__http__0"] = "http://localhost:8084",
						["services__bridge__https__0"] = "https://localhost:7353",
						["services__computer-use__http__0"] = "http://localhost:8089",
						["services__computer-use__https__0"] = "https://localhost:7358",
						["services__discovery__http__0"] = "http://localhost:8083",
						["services__discovery__https__0"] = "https://localhost:7352",
						["services__gaming__http__0"] = "http://localhost:8093",
						["services__gaming__https__0"] = "https://localhost:7363",
						["services__local-inference__http__0"] = "http://localhost:8082",
						["services__local-inference__https__0"] = "https://localhost:7351",
						["services__m365__http__0"] = "http://localhost:8090",
						["services__m365__https__0"] = "https://localhost:7360",
						["services__memory__http__0"] = "http://localhost:8092",
						["services__memory__https__0"] = "https://localhost:7362",
						["services__notifications__http__0"] = "http://localhost:8085",
						["services__notifications__https__0"] = "https://localhost:7354",
						["services__podcasts__http__0"] = "http://localhost:8088",
						["services__podcasts__https__0"] = "https://localhost:7357",
						["services__research__http__0"] = "http://localhost:8087",
						["services__research__https__0"] = "https://localhost:7356",
					}
				},
				{
					type = "coreclr",
					name = "Launch Picasso Agent Api",
					request = "launch",
					program =
					"D:/repos/picasso/Service.Agent/Api/bin/Debug/net9.0/Picasso.Agent.Api.dll",
					cwd = "D:/repos/picasso/Service.Agent/Api/",
					env = {
						["ASPNETCORE_ENVIRONMENT"] = "Development",
						["ASPNETCORE_HTTPS_PORT"] = "7361",
						["ASPNETCORE_URLS"] = "https://localhost:55155;http://localhost:55156",
						["ConnectionStrings__BlobConnection"] =
						"DefaultEndpointsProtocol=http;AccountName=devstoreaccount1;AccountKey=Eby8vdM02xNOcqFlqUwJPLlmEtlCDXJ1OUzFT50uSRZ6IFsuFq2UVErCz4I6tq/K1SZFPTOtr/KBHBeksoGMGw==;BlobEndpoint=http://127.0.0.1:55093/devstoreaccount1;",
						["ConnectionStrings__PicassoEventHubs"] =
						"Endpoint=sb://localhost:55088;SharedAccessKeyName=RootManageSharedAccessKey;SharedAccessKey=SAS_KEY_VALUE;UseDevelopmentEmulator=true",
						["ConnectionStrings__QueueConnection"] =
						"DefaultEndpointsProtocol=http;AccountName=devstoreaccount1;AccountKey=Eby8vdM02xNOcqFlqUwJPLlmEtlCDXJ1OUzFT50uSRZ6IFsuFq2UVErCz4I6tq/K1SZFPTOtr/KBHBeksoGMGw==;QueueEndpoint=http://127.0.0.1:55095/devstoreaccount1;",
						["ConnectionStrings__RedisGlobal"] =
						"localhost:55090,password=h5aryErjex3rHHnMac54QB",
						["ConnectionStrings__RedisRegional"] =
						"localhost:55090,password=h5aryErjex3rHHnMac54QB",
						["ConnectionStrings__TableConnection"] =
						"DefaultEndpointsProtocol=http;AccountName=devstoreaccount1;AccountKey=Eby8vdM02xNOcqFlqUwJPLlmEtlCDXJ1OUzFT50uSRZ6IFsuFq2UVErCz4I6tq/K1SZFPTOtr/KBHBeksoGMGw==;TableEndpoint=http://127.0.0.1:55091/devstoreaccount1;",
						["DOTNET_LAUNCH_PROFILE"] = "https",
						["DOTNET_SYSTEM_CONSOLE_ALLOW_ANSI_COLOR_REDIRECTION"] = "true",
						["LOGGING__CONSOLE__FORMATTERNAME"] = "simple",
						["OTEL_BLRP_SCHEDULE_DELAY"] = "1000",
						["OTEL_BSP_SCHEDULE_DELAY"] = "1000",
						["OTEL_DOTNET_EXPERIMENTAL_ASPNETCORE_DISABLE_URL_QUERY_REDACTION"] =
						"true",
						["OTEL_DOTNET_EXPERIMENTAL_HTTPCLIENT_DISABLE_URL_QUERY_REDACTION"] =
						"true",
						["OTEL_DOTNET_EXPERIMENTAL_OTLP_EMIT_EVENT_LOG_ATTRIBUTES"] = "true",
						["OTEL_DOTNET_EXPERIMENTAL_OTLP_EMIT_EXCEPTION_LOG_ATTRIBUTES"] = "true",
						["OTEL_DOTNET_EXPERIMENTAL_OTLP_RETRY"] = "in_memory",
						["OTEL_EXPORTER_OTLP_ENDPOINT"] = "https://localhost:21179",
						["OTEL_EXPORTER_OTLP_PROTOCOL"] = "grpc",
						["OTEL_METRICS_EXEMPLAR_FILTER"] = "trace_based",
						["OTEL_METRIC_EXPORT_INTERVAL"] = "1000",
						["OTEL_RESOURCE_ATTRIBUTES"] = "service.instance.id=ncmndxzx",
						["OTEL_SERVICE_NAME"] = "agent",
						["OTEL_TRACES_SAMPLER"] = "always_on",
						["services__activation__http__0"] = "http://localhost:8094",
						["services__activation__https__0"] = "https://localhost:7364",
						["services__attachments__http__0"] = "http://localhost:8086",
						["services__attachments__https__0"] = "https://localhost:7355",
						["services__discovery__http__0"] = "http://localhost:8083",
						["services__discovery__https__0"] = "https://localhost:7352",
						["services__local-inference__http__0"] = "http://localhost:8082",
						["services__local-inference__https__0"] = "https://localhost:7351",
						["services__podcasts__http__0"] = "http://localhost:8088",
						["services__podcasts__https__0"] = "https://localhost:7357",
						["services__research__http__0"] = "http://localhost:8087",
						["services__research__https__0"] = "https://localhost:7356",
					},
				},
			}
		end
	}
}
