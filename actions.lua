local wezterm = require("wezterm")
local act = wezterm.action

-- Tab bar configuration

local keys = {
	{ key = "d", mods = "CMD", action = wezterm.action.CloseCurrentPane({ confirm = false }) },
	{ key = "|", mods = "CMD", action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "_", mods = "CMD", action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "l", mods = "CMD", action = wezterm.action.SendString("clear\n") },
	{ key = "P", mods = "CMD", action = wezterm.action.ActivateCommandPalette},
	{ key = 'X', mods = 'CMD', action = wezterm.action.ActivateCopyMode },
	{ key = 'h', mods = 'ALT', action = act.ActivatePaneDirection('Left')  },
	{ key = 'j', mods = 'ALT', action = act.ActivatePaneDirection('Down')  },
	{ key = 'k', mods = 'ALT', action = act.ActivatePaneDirection('Up')    },
	{ key = 'l', mods = 'ALT', action = act.ActivatePaneDirection('Right') },
	-- Option+Arrows pass through to Neovim
	{ key = "UpArrow",    mods = "OPT", action = act.DisableDefaultAssignment },
	{ key = "DownArrow",  mods = "OPT", action = act.DisableDefaultAssignment },
	{ key = "LeftArrow",  mods = "OPT", action = act.DisableDefaultAssignment },
	{ key = "RightArrow", mods = "OPT", action = act.DisableDefaultAssignment },
	-- CMD+Shift+Arrows to resize WezTerm panes
	{ key = "UpArrow",    mods = "CMD|SHIFT", action = act.AdjustPaneSize { "Up", 5 } },
	{ key = "DownArrow",  mods = "CMD|SHIFT", action = act.AdjustPaneSize { "Down", 5 } },
	{ key = "LeftArrow",  mods = "CMD|SHIFT", action = act.AdjustPaneSize { "Left", 5 } },
	{ key = "RightArrow", mods = "CMD|SHIFT", action = act.AdjustPaneSize { "Right", 5 } },
    -- create new tab
    { key = 't', mods = 'CTRL|SHIFT', action = wezterm.action.SpawnTab('CurrentPaneDomain') },
      -- Close current tab

    { key = 'w', mods = 'CTRL|SHIFT', action = wezterm.action.CloseCurrentTab { confirm = true } },
    -- Navigate tabs
    { key = 'Tab', mods = 'CTRL', action = wezterm.action.ActivateTabRelative(1) },
    { key = 'Tab', mods = 'CTRL|SHIFT', action = wezterm.action.ActivateTabRelative(-1) },
    -- copy/paste
    { key = "c", mods = "CMD", action = act.CopyTo("Clipboard") },
    { key = "v", mods = "CMD", action = act.PasteFrom("Clipboard") },
}

return keys
