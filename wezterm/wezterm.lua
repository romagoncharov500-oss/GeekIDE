local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Цветовая схема Everforest (ручное определение)
config.colors = {
  foreground = '#D3C6AA',
  background = '#2D353B',
  cursor_fg = '#2D353B',
  cursor_bg = '#D3C6AA',
  cursor_border = '#D3C6AA',
  selection_fg = '#2D353B',
  selection_bg = '#A7C080',
  ansi = {
    '#475258', '#E67E80', '#A7C080', '#DBBC7F',
    '#7FBBB3', '#D699B6', '#83C092', '#D3C6AA',
  },
  brights = {
    '#5C6A72', '#F85552', '#8da101', '#DFA000',
    '#3a94c5', '#DF69BA', '#3aa5a9', '#DFD9BF',
  },
}

config.font = wezterm.font('JetBrains Mono', {weight='Medium'})
config.font_size = 14.0
config.window_background_opacity = 0.95
config.macos_window_background_blur = 10
config.enable_tab_bar = false
config.window_decorations = 'RESIZE'
config.initial_cols = 120
config.initial_rows = 28

-- Навигация Ctrl+hjkl (без LEADER)
config.keys = {
  -- ===== FULLSCREEN (Cmd+Enter) =====
  {
    key = '\r',  -- Enter (в WezTerm Enter = \r)
    mods = 'ALT',  -- Cmd на macOS
    action = wezterm.action.ToggleFullScreen,
  },

  { key = 'h', mods = 'CTRL', action = wezterm.action.ActivatePaneDirection('Left') },
  { key = 'l', mods = 'CTRL', action = wezterm.action.ActivatePaneDirection('Right') },
  { key = 'j', mods = 'CTRL', action = wezterm.action.ActivatePaneDirection('Down') },
  { key = 'k', mods = 'CTRL', action = wezterm.action.ActivatePaneDirection('Up') },
}

return config

