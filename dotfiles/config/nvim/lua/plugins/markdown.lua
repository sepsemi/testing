return {
    'MeanderingProgrammer/markdown.nvim',
	dependencies = { 'vimwiki/vimwiki' },
    main = "render-markdown",
    opts = {
		enabled = true,
		file_types = { 'markdown', 'vimwiki' },
	},
    name = 'render-markdown', -- Only needed if you have another plugin named markdown.nvim
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
	init = function() 
		vim.treesitter.language.register('markdown', 'vimwiki')
	end
}
