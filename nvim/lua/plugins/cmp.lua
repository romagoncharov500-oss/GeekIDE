-- Автодополнение кода
return {
  'hrsh7th/nvim-cmp',
  dependencies = {
    'hrsh7th/cmp-nvim-lsp',      -- источник: LSP
    'hrsh7th/cmp-buffer',        -- источник: буфер
    'hrsh7th/cmp-path',          -- источник: пути файлов
    'hrsh7th/cmp-cmdline',       -- источник: командная строка
    'L3MON4D3/LuaSnip',          -- сниппеты
    'saadparwaiz1/cmp_luasnip',  -- интеграция сниппетов с cmp
  },
  config = function()
    local cmp = require('cmp')
    local luasnip = require('luasnip')
    
    cmp.setup({
      -- Сниппеты
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      
      -- Маппинги
      mapping = cmp.mapping.preset.insert({
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),      -- прокрутить документацию вверх
        ['<C-f>'] = cmp.mapping.scroll_docs(4),       -- прокрутить документацию вниз
        ['<C-Space>'] = cmp.mapping.complete(),       -- вызвать автодополнение
        ['<C-e>'] = cmp.mapping.abort(),              -- отменить
        ['<CR>'] = cmp.mapping.confirm({ select = true }),  -- подтвердить выбор
        
        -- Навигация Tab/Shift-Tab
        ['<Tab>'] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { 'i', 's' }),
        
        ['<S-Tab>'] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { 'i', 's' }),
      }),
      
      -- Источники (в порядке приоритета)
      sources = cmp.config.sources({
        { name = 'nvim_lsp' },    -- LSP (самый важный)
        { name = 'luasnip' },     -- сниппеты
        { name = 'buffer' },      -- текст из буфера
        { name = 'path' },        -- пути файлов
      }),
    })
    
    -- Автодополнение в командной строке
    cmp.setup.cmdline(':', {
      mapping = cmp.mapping.preset.cmdline(),
      sources = cmp.config.sources({
        { name = 'path' },
        { name = 'cmdline' },
      }),
    })
  end,
}