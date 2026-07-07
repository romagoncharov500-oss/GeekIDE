return {
    'nvim-telescope/telescope.nvim',
    dependencies = {
        'nvim-lua/plenary.nvim',
        {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make', -- компилирует fzf для быстрого поиска
        },
        'nvim-telescope/telescope-dap.nvim', -- Отдельная зависимость для DAP
    },
    config = function()
        local telescope = require('telescope')
        local actions = require('telescope.actions')

        telescope.setup({
            defaults = {
                -- Маппинги
                mappings = {
                    i = {
                        ['<C-j>'] = actions.move_selection_next,
                        ['<C-k>'] = actions.move_selection_previous,
                        ['<C-q>'] = actions.send_selected_to_qflist,
                        ['<Esc>'] = actions.close,
                    },
                },
                -- Внешний вид
                layout_strategy = 'horizontal',
                layout_config = {
                    horizontal = { prompt_position = 'top', preview_width = 0.55 },
                },
                sorting_strategy = 'ascending',
            },
        })
        
        -- Загрузить расширения
        telescope.load_extension('fzf')
        telescope.load_extension('dap') -- Загружаем расширение DAP
        
        -- Глобальные хоткеи
        local map = vim.keymap.set
        local opts = { noremap = true, silent = true }
        
        map('n', '<leader>ff', '<cmd>Telescope find_files<CR>', opts)  -- поиск файлов
        map('n', '<leader>fg', '<cmd>Telescope live_grep<CR>', opts)   -- поиск текста
        map('n', '<leader>fb', '<cmd>Telescope buffers<CR>', opts)     -- список буферов
        map('n', '<leader>fh', '<cmd>Telescope help_tags<CR>', opts)   -- справка
        map('n', '<leader>fr', '<cmd>Telescope oldfiles<CR>', opts)    -- недавние файлы
    end,
}
