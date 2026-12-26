local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.default_prog = { '/usr/bin/bash' }
config.initial_cols = 120
config.initial_rows = 30
config.font = wezterm.font('Hgnf')
config.font_size = 14.0
config.window_background_opacity = 0.70

-- tab bar
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true
config.tab_max_width = 100

config.custom_block_glyphs = false

-- keybindings
config.keys = {
    {
        key = '-',
        mods = 'CTRL',
        action = wezterm.action.DisableDefaultAssignment,
    },
    {
        key = '=',
        mods = 'CTRL',
        action = wezterm.action.DisableDefaultAssignment,
    },
    {
        key = '+',
        mods = 'CTRL',
        action = wezterm.action.DisableDefaultAssignment,
    },
    {
        key = '0',
        mods = 'CTRL',
        action = wezterm.action.DisableDefaultAssignment,
    },
}

return config
