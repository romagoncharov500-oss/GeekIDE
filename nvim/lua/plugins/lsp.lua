-- LSP серверы через Mason (автоматическая установка)
return {
  -- Mason: менеджер LSP серверов, линтеров, форматтеров
  {
    'williamboman/mason.nvim',
    config = function()
      require('mason').setup({
        ui = {
          border = 'rounded',
          icons = {
            package_installed = '✓',
            package_pending = '➜',
            package_uninstalled = '✗',
          },
        },
      })
    end,
  },

  -- Интеграция Mason с lspconfig
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = {
      'williamboman/mason.nvim',
      'neovim/nvim-lspconfig',
    },
    config = function()
      require('mason-lspconfig').setup({
        -- Автоматически устанавливать эти LSP серверы
        ensure_installed = {
          'basedpyright',  -- Python (лучше чем pyright)
          'clangd',        -- C++
        },
        -- Автоматически настраивать LSP при установке
        automatic_installation = true,
      })
    end,
  },

  -- Настройка LSP серверов
  {
    'neovim/nvim-lspconfig',
    config = function()
      local lspconfig = require('lspconfig')
      
      -- Общие настройки при подключении LSP
      local on_attach = function(client, bufnr)
        local opts = { noremap = true, silent = true, buffer = bufnr }
        
        -- Навигация
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)        -- перейти к определению
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)       -- перейти к декларации
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)    -- перейти к реализации
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)        -- найти все использования
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)              -- показать документацию
        
        -- Действия
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)     -- code actions
        vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)          -- переименовать символ
        vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format({ async = true }) end, opts)  -- форматирование
        
        -- Диагностика
        vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)      -- предыдущая ошибка
        vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)      -- следующая ошибка
        vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, opts)  -- показать ошибку в popup
      end
      
      -- Настройки для всех LSP серверов
      local capabilities = require('cmp_nvim_lsp').default_capabilities()
      
      -- Python (basedpyright)
      lspconfig.basedpyright.setup({
        on_attach = on_attach,
        capabilities = capabilities,
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = 'basic',
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
            },
          },
        },
      })
      
      -- C++ (clangd)
      lspconfig.clangd.setup({
        on_attach = on_attach,
        capabilities = capabilities,
        cmd = { 'clangd', '--background-index', '--clang-tidy' },
      })
    end,
  },
}