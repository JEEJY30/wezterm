-- Pull in the wezterm API
local wezterm = require("wezterm")

-- Build config object
local config = wezterm.config_builder()

config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 13.0

config.keys = require("actions")
config.disable_default_key_bindings = true
-- General Window Settings
config.initial_cols = 120
config.initial_rows = 28
config.font_size = 19
config.line_height = 1.2
config.use_fancy_tab_bar = true  -- Use simpler tab bar style
config.tab_bar_at_bottom = false  -- Keep tabs at top (or set true for bottom)
config.hide_tab_bar_if_only_one_tab = true

-- Optional additional colors
-- polished color config for wezterm.lua
config.colors = {
  -- base text + background (foreground slightly desaturated for less glare)
  foreground = "#c9d1d9",    -- readable, soft white (not harsh pure white)
  background = "#06070a",    -- near-black base (gives deep contrast)

  -- cursor: visible but soft (not blinding)
  cursor_bg     = "#ffd7ff", -- light pastel (stands out on dark bg)
  cursor_border = "#ffd7ff",
  cursor_fg     = "#06070a",

  -- selection: subtle tinted band that still reads text well
  selection_bg  = "#24314b", -- cool blue tint
  selection_fg  = "#e6eef8",

  -- scrollbar & pane split accents (small, modern touches)
  scrollbar_thumb = "#6f5bdc",
  split           = "#2f3b57",

  -- ANSI palette: dark-friendly, tuned for contrasts and CLI tools
  ansi = {
    "#0b0c10", -- 0 black
    "#ff6b6b", -- 1 red
    "#9ece6a", -- 2 green
    "#e0af68", -- 3 yellow
    "#7aa2f7", -- 4 blue
    "#bb9af7", -- 5 magenta
    "#7dcfff", -- 6 cyan
    "#a9b1d6", -- 7 light gray
  },

  -- brights: slightly brighter variants used for emphasis
  brights = {
    "#3b4252", -- 8 bright black / gray
    "#ff6b6b", -- 9 bright red
    "#c3e88d", -- 10 bright green
    "#ffd580", -- 11 bright yellow
    "#7aa2f7", -- 12 bright blue
    "#caa9ff", -- 13 bright magenta
    "#9ee6ff", -- 14 bright cyan
    "#e6eef8", -- 15 white
  },

  -- optional: tab bar styling (if you enable the tab bar later)
  tab_bar = {
    background = "#06070a",
    active_tab = {
      bg_color = "#24314b",
      fg_color = "#f0f6ff",
    },
    inactive_tab = {
      bg_color = "#06070a",
      fg_color = "#7aa2f7",
    },
    inactive_tab_hover = {
      bg_color = "#0f1724",
      fg_color = "#9ec0ff",
    },
    new_tab = {
      bg_color = "#06070a",
      fg_color = "#7aa2f7",
    },
  },
}

-- subtle vertical background gradient (optional, looks nice)
-- If you prefer absolutely flat background, comment out the block below.
config.window_background_opacity = 1
config.window_background_image = '/Users/giorgigorgodze/purple charectar.png'
config.window_background_image_hsb = {
  brightness = 0.13,  -- Very dark for readability
  hue = 1.15,
  saturation = 1.5,   -- Slightly desaturated
}

-- tiny polish for spacing
config.window_padding = {
  left = 8,
  right = 8,
  top = 6,
  bottom = 6,
}

-- Window Decorations (correct spelling!)
config.window_decorations = "RESIZE"
config.enable_tab_bar = true

-- Return the configuration
return config
