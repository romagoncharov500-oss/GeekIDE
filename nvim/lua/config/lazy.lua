-- Bootstrap lazy.nvim (автоматически скачается при первом запуске)
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    'git', 'clone', '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Загрузка плагинов из lua/plugins/*.lua
require('lazy').setup('plugins', {
  install = { colorscheme = { 'everforest' } },
  checker = { enabled = false }, -- не проверять обновления автоматически
})
