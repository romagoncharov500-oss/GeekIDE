-- Тема Everforest Dark Medium
return {
  'neanias/everforest',
  lazy = false,       -- загружать сразу (тема нужна первым)
  priority = 1000,    -- высший приоритет
  config = function()
    vim.g.everforest_background = 'medium'  -- soft | medium | hard
    vim.g.everforest_better_performance = 1
    vim.cmd.colorscheme('everforest')
  end,
}
