local wezterm = require "wezterm"
local act = wezterm.action
local config = {}
local wsl_domains = wezterm.default_wsl_domains()

if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- ===== WSL CONFIGURATION =====
for _, dom in ipairs(wsl_domains) do
  if dom.name == "wsl:Ubuntu" then
    dom.default_prog = { "fish" }
  end
end
config.wsl_domains = wsl_domains
config.default_domain = "WSL:Ubuntu"
config.default_cwd = "/home"

-- ===== RENDERING & PERFORMANCE =====
config.front_end = "WebGpu"
config.webgpu_power_preference = "HighPerformance"
config.font = wezterm.font("InconsolataGo Nerd Font", { weight = "Regular", stretch = "Expanded", harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' } })
config.freetype_load_target = "HorizontalLcd"
config.font_size = 12
config.adjust_window_size_when_changing_font_size = true

-- ===== COLORS & VISUALS =====
config.color_scheme = "Solarized (dark) (terminal.sexy)"
config.window_background_opacity = 0.95
config.cursor_thickness = 1
config.cursor_blink_rate = 500
config.default_cursor_style = "SteadyBlock"
config.enable_scroll_bar = false
config.scrollback_lines = 3000
config.audible_bell = "Disabled"
config.copy_on_select = true

-- ===== WINDOW =====
config.initial_cols = 100
config.initial_rows = 50

-- ===== KEYBINDINGS =====
config.disable_default_key_bindings = true
local keys = {
  -- Copy/Paste
  { key = "V", mods = "CTRL|SHIFT", action = act.PasteFrom "Clipboard" },
  { key = "C", mods = "CTRL|SHIFT", action = act.CopyTo "Clipboard" },
  -- Tab management
  { key = "t", mods = "CTRL", action = act.SpawnCommandInNewTab { domain = "CurrentPaneDomain", cwd = "/home/amett" } },
  { key = "Tab", mods = "CTRL", action = act.ActivateTabRelative(1) },
  { key = "Tab", mods = "CTRL|SHIFT", action = act.ActivateTabRelative(-1) },
  { key = "w", mods = "CTRL", action = act.CloseCurrentTab { confirm = false } },
  { key = "r", mods = "CTRL|SHIFT", action = act.PromptInputLine {
    description = wezterm.format {
      { Attribute = { Intensity = "Bold" } },
      { Text = "Rename tab: " },
    },
    action = wezterm.action_callback(function(window, _, line)
      if line then
        window:active_tab():set_title(line)
      end
    end),
  }},
  -- Pane management
  { key = "s", mods = "CTRL", action = act.SplitPane { direction = "Right" } },
  { key = "w", mods = "ALT", action = act.CloseCurrentPane { confirm = false } },
  { key = "UpArrow", mods = "ALT", action = act.ActivatePaneDirection "Up" },
  { key = "DownArrow", mods = "ALT", action = act.ActivatePaneDirection "Down" },
  { key = "LeftArrow", mods = "ALT", action = act.ActivatePaneDirection "Left" },
  { key = "RightArrow", mods = "ALT", action = act.ActivatePaneDirection "Right" },
  -- Misc
  { key = "P", mods = "CTRL", action = act.ActivateCommandPalette },
}
config.keys = keys

-- ===== MOUSE BINDINGS =====
local mouse_bindings = {
  {
    event = { Down = { streak = 3, button = "Left" } },
    action = wezterm.action.SelectTextAtMouseCursor "SemanticZone",
    mods = "NONE",
  },
  {
    event = { Down = { streak = 1, button = "Right" } },
    mods = "NONE",
    action = wezterm.action_callback(function(window, pane)
      local has_selection = window:get_selection_text_for_pane(pane) ~= ""
      if has_selection then
        window:perform_action(act.CopyTo("ClipboardAndPrimarySelection"), pane)
        window:perform_action(act.ClearSelection, pane)
      else
        window:perform_action(act.PasteFrom "Clipboard", pane)
      end
    end),
  },
  {
    event = { Down = { streak = 1, button = "Left" } },
    mods = "CTRL",
    action = wezterm.action.OpenLinkAtMouseCursor,
  },
}
config.mouse_bindings = mouse_bindings

return config
