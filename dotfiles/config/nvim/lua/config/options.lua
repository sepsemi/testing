local tab_size = 4

local options = {
	nu = true,
	number = true,

	-- Disable indenting madness
	tabstop	= tab_size,
	softtabstop = tab_size,
	shiftwidth = tab_size,
	expandtab = false,
	smartindent = true,

	-- Disable wrapping
	wrap = false,

	-- Disable obnoxious swap
	swapfile = false,
	backup = false,

	-- Disable search hilighting
	hlsearch = false,
	incsearch = true,
	
	-- Enable True terminal colors
	termguicolors = true,

	-- Quality of life
	updatetime = 5,
	colorcolumn = "80",
}

for key, value in pairs(options) do
	vim.opt[key] = value
end

