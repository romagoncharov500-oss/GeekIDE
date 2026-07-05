-- Файловое дерево (как Explorer в VSCode)
return {
  'nvim-neo-tree/neo-tree.nvim',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons',
    'MunifTanjim/nui.nvim',
  },
  config = function()
    -- Отключить netrw (стандартный file explorer Vim)
    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1
    
    require('neo-tree').setup({
      -- Закрыть при выборе файла
      close_if_last_window = true,
      
      -- Popup при открытии
      popup_border_style = 'rounded',
      
      -- Сортировка (папки первыми)
      sort_by = 'name',
      
      -- Окно
      window = {
        position = 'left',
        width = 30,
      },
      
      -- Фильтры
      filesystem = {
        filtered_items = {
          visible = false,
          hide_dotfiles = true,
          hide_gitignored = true,
        },
        follow_current_file = {
          enabled = true,
        },
      },
    })
    
    -- Хоткей для открытия/закрытия
    vim.keymap.set('n', '<C-n>', '<cmd>Neotree toggle<CR>', { noremap = true, silent = true })
  end,
}