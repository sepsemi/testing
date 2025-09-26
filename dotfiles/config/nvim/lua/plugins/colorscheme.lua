
vim.api.nvim_create_autocmd("User", {
    pattern = "LazyDone",
    callback = function()
	vim.cmd('colorscheme gruvbox-material')
	vim.cmd("hi! Normal guibg=NONE ctermbg=NONE")
    	vim.cmd("hi! NonText guibg=NONE ctermbg=NONE")
    end,
})


return {
	'sainnhe/gruvbox-material',
}

