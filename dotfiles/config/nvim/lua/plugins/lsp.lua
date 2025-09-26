-- Enable format on save
vim.api.nvim_create_autocmd("BufWritePre", { callback = function() vim.lsp.buf.format() end })

return {
	'neovim/nvim-lspconfig',
	dependencies = { 'saghen/blink.cmp' },

	-- example using `opts` for defining servers
	opts = {
		servers = {
			pylsp = {
				settings = {
					pylsp = {
						plugins = {
							pycodestyle = {
								ignore = { 'W391' },
								maxLineLength = 100
							}
						}
					}
				}

			},
			lua_ls = {},
			yamlls = {}
		}
	},

	config = function(_, opts)
		local lspconfig = require('lspconfig')
		for server, config in pairs(opts.servers) do
			-- passing config.capabilities to blink.cmp merges with the capabilities in your
			-- `opts[server].capabilities, if you've defined it
			config.capabilities = require('blink.cmp').get_lsp_capabilities(config.capabilities)
			config.capabilities.documentFormattingProvider = true
			lspconfig[server].setup(config)
		end
	end
}
