local opts = { noremap = true, silent = true }
local term_opts = { silent = true }

-- Shorten the api function name
local keymap = vim.api.nvim_set_keymap


keymap("n", "<C-J>", ":bnext<CR>", opts)
keymap("n", "<C-K>", ":bprev<CR>", opts)
keymap("n", "<C-B>", ":FzfLua buffers<CR>", opts)

keymap("n", "<C-L>", ":FzfLua blines<CR>", opts)
keymap("n", "<S-L>", ":FzfLua lines<CR>", opts)

-- Move block up and down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Enable simple command mode
keymap("n", ";", ":", term_opts)
