-- Базовые опции редактора
local opt = vim.opt

-- Формат файлов
opt.fileformats = "unix,dos"

-- Номера строк
opt.number = true              -- показывать номер текущей строки
opt.relativenumber = true      -- относительные номера (удобно для прыжков)

-- Отступы
opt.tabstop = 4                -- размер таба = 4 пробела
opt.shiftwidth = 4             -- отступ при >> или autoindent = 4
opt.expandtab = true           -- использовать пробелы вместо табов
opt.smartindent = true         -- умный автоотступ

-- Поиск
opt.ignorecase = true          -- игнорировать регистр
opt.smartcase = true           -- учитывать регистр, если есть заглавные
opt.hlsearch = true            -- подсвечивать результаты поиска

-- Визуал
opt.termguicolors = true       -- true color поддержка
opt.signcolumn = 'yes'         -- всегда показывать колонку для diagnostics
opt.cursorline = true          -- подсвечивать текущую строку
opt.scrolloff = 8              -- минимум 8 строк до края экрана

-- Производительность
opt.updatetime = 250           -- быстрее обновлять (для diagnostics)
opt.timeoutlen = 300           -- таймаут для which-key
opt.undofile = true            -- сохранять undo историю между сессиями

-- Буфер обмена (системный)
opt.clipboard = 'unnamedplus'

-- Сплиты
opt.splitright = true          -- вертикальный сплит справа
opt.splitbelow = true          -- горизонтальный сплит снизу
