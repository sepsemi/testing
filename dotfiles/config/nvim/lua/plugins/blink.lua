return {
  'saghen/blink.cmp',
  dependencies = 'rafamadriz/friendly-snippets',

  version = '*',
  opts = {
    keymap = { 
	preset = 'default',
	  ['<Up>'] = { 'select_prev', 'fallback' },
  	  ['<Down>'] = { 'select_next', 'fallback' },
	  ['<Tab>'] = { 'select_and_accept', 'fallback'},
	},

    appearance = {
      use_nvim_cmp_as_default = true,
      nerd_font_variant = 'mono'
    },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer'},
	}
  },
  signature = { enabled = true},
  opts_extend = { "sources.default" }
}
