-- ~/.config/nvim/init.lua (точка входа)

-- Базовые опции (отступы, номера строк и т.д.)
require('config.options')

-- Горячие клавиши
require('config.keymaps')

-- Bootstrap и подключение lazy.nvim
require('config.lazy')
