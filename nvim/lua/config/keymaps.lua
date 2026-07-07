-- Горячие клавиши (с учетом ZMK: Ctrl под средним пальцем)
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Leader клавиша (Space — большой палец, эргономично)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Быстрое сохранение
map('n', '<leader>w', '<cmd>w<CR>', opts)

-- Быстрый выход
map('n', '<leader>q', '<cmd>q<CR>', opts)

-- Очистка подсветки поиска
map('n', '<Esc>', '<cmd>noh<CR>', opts)

-- Навигация между окнами (Ctrl+hjkl)
map('n', '<C-h>', '<C-w>h', opts)
map('n', '<C-j>', '<C-w>j', opts)
map('n', '<C-k>', '<C-w>k', opts)
map('n', '<C-l>', '<C-w>l', opts)

-- Resize окон (Shift + hjkl)
map('n', '<S-h>', '<cmd>vertical resize -2<CR>', opts)
map('n', '<S-l>', '<cmd>vertical resize +2<CR>', opts)
map('n', '<S-j>', '<cmd>resize +2<CR>', opts)
map('n', '<S-k>', '<cmd>resize -2<CR>', opts)

-- Перемещение строк в visual mode
map('v', 'J', ":m '>+1<CR>gv=gv", opts)
map('v', 'K', ":m '<-2<CR>gv=gv", opts)

-- Буферы (предыдущий/следующий)
map('n', '<S-Tab>', '<cmd>bprev<CR>', opts)
map('n', '<Tab>', '<cmd>bnext<CR>', opts)

-- Runners (ленивая загрузка)
map("n", "<leader>rr", function()
    require("config.runner_ui").select_runner()
end, { desc = "Run: Select runner" })

map("n", "<leader>rl", function()
    require("config.runner_ui").rerun_last()
end, { desc = "Run: Last runner" })

-- Build system
map("n", "<leader>rb", function() 
    require("config.build").build() 
end, { desc = "Build: Run build config" })
