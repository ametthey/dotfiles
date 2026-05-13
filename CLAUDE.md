# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

## Overview

This is a personal **dotfiles repository** containing modular configurations for:
- **Neovim** (`nvim/`) — Lua-based IDE with lazy.nvim plugin manager
- **Starship** (`starship.toml`) — Terminal prompt, optimized for WSL + wezterm + solarized
- **htop** (`htop/`) — System monitor configuration
- **wezterm** (symlink) — Terminal emulator settings (Windows host)

The repository is version-controlled in git and actively maintained.

---

## Quick Reference

### Exploring Configurations

| Target | Entry Point |
|---|---|
| **Neovim** | `nvim/init.lua` → `nvim/lua/config/` and `nvim/lua/plugins/` |
| **Neovim detailed docs** | `nvim/CLAUDE.md` (comprehensive reference with all plugins, LSP, keymaps) |
| **Shell prompt** | `starship.toml` |
| **htop settings** | `htop/htoprc` |
| **Claude Code** | `.claude/` (settings, hooks, keybindings) |

### Common Tasks

#### Updating Neovim plugins
```bash
nvim +Lazy
# Or within Neovim:
# :Lazy sync    (install + update + clean)
# :Lazy clean   (remove untracked)
```
# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

---

## Overview

This is a personal **dotfiles repository** containing modular configurations for:
- **Neovim** (`nvim/`) — Lua-based IDE with lazy.nvim plugin manager
- **Starship** (`starship.toml`) — Terminal prompt, optimized for WSL + wezterm + solarized
- **htop** (`htop/`) — System monitor configuration
- **wezterm** (symlink) — Terminal emulator settings (Windows host)

The repository is version-controlled in git and actively maintained.

---

## Quick Reference

### Exploring Configurations

| Target | Entry Point |
|---|---|
| **Neovim** | `nvim/init.lua` → `nvim/lua/config/` and `nvim/lua/plugins/` |
| **Neovim detailed docs** | `nvim/CLAUDE.md` (comprehensive reference with all plugins, LSP, keymaps) |
| **Shell prompt** | `starship.toml` |
| **htop settings** | `htop/htoprc` |
| **Claude Code** | `.claude/` (settings, hooks, keybindings) |

### Common Tasks

#### Updating Neovim plugins
```bash
nvim +Lazy
# Or within Neovim:
# :Lazy sync    (install + update + clean)
# :Lazy clean   (remove untracked)
```

#### Testing config changes
```bash
# Reload current Neovim config file:
# :luafile % (mapped to <leader>s in normal mode)

# Reload all via shell:
nvim +qa  # Exit all instances, reload on next launch
```

#### Viewing git history
```bash
git log --oneline
git log -p [file]        # Show changes to specific file
git diff --cached        # Staged changes
```

---

## Repository Structure

```
.config/
├── nvim/                      # Neovim configuration (main)
│   ├── init.lua               # Entry point; loads config/ + plugins/
│   ├── lua/
│   │   ├── config/            # Core settings
│   │   │   ├── options.lua    # Neovim options (numbers, indentation, colors)
│   │   │   ├── keymaps.lua    # Global keybindings (leader = ",")
│   │   │   ├── autocmds.lua   # Auto-commands (trailing whitespace highlight, etc.)
│   │   │   └── lazy.lua       # lazy.nvim bootstrap
│   │   └── plugins/           # Plugin specs (lazy.nvim format)
│   │       ├── lsp.lua        # LSP: Mason, vtsls, vue_ls, lua_ls, tailwindcss, cssls
│   │       ├── cmp.lua        # Autocompletion: nvim-cmp, LuaSnip, friendly-snippets
│   │       ├── ui.lua         # UI: solarized, indentLine, nvim-web-devicons
│   │       ├── lualine.lua    # Statusline & tabline (replaces vim-airline)
│   │       ├── keyhelper.lua  # which-key.nvim (keymap helper)
│   │       ├── nav.lua        # Navigation: oil.nvim, fzf, fzf.vim
│   │       ├── editor.lua     # Text editing: vim-surround, tcomment, doorboy, taboo, multi-cursors
│   │       ├── tools.lua      # Utilities: toggleterm.nvim, marks.nvim
│   │       ├── treesitter.lua # TreeSitter highlighting & indentation
│   │       └── claude.lua     # Claude Code integration (claudecode.nvim)
│   ├── lazy-lock.json         # Pinned plugin versions (commit to git)
│   └── CLAUDE.md              # Detailed Neovim docs (comprehensive plugin reference)
│
├── starship.toml              # Prompt config (git status, directory, node version)
├── htop/                      # System monitor settings
│   └── htoprc                 # htop configuration
├── wezterm.lua (symlink)      # → /mnt/c/Users/amett/.wezterm.lua (Windows terminal config)
├── .claude/                   # Claude Code settings (NEW)
│   ├── settings.json          # Claude Code harness settings
│   ├── keybindings.json       # Custom keybindings (optional)
│   └── hooks/                 # Git hooks (optional)
├── .gitignore
├── CLAUDE.md                  # This file (dotfiles overview & Neovim quick reference)
└── .git/
```

---

## Key Patterns

### Neovim Plugin Organization

Plugins are organized by function, not size. Each file in `nvim/lua/plugins/` returns a lazy.nvim spec table:

```lua
return {
  {
    "author/plugin-name",
    dependencies = { "other/plugin" },
    config = function()
      require("plugin").setup({ ... })
    end,
  },
  -- ...
}
```

**Adding a plugin**: Create or edit a file in `nvim/lua/plugins/`, add a spec, then `:Lazy sync`.

### Configuration Load Order

1. `init.lua`: Set `vim.g.mapleader = ","` **before everything**
2. `lua/config/options.lua`: Neovim options (tabs, colors, UI)
3. `lua/config/keymaps.lua`: Global keybindings
4. `lua/config/autocmds.lua`: Auto-commands
5. `lua/config/lazy.lua`: Bootstrap lazy.nvim and load all plugins from `lua/plugins/`

### Conventions

| Convention | Details |
|---|---|
| **Indentation** | 2 spaces (no tabs) |
| **Encoding** | UTF-8 |
| **Whitespace** | Stripped on save (better-whitespace plugin) |
| **Clipboard** | System clipboard enabled (`unnamedplus`) |
| **Colorscheme** | solarized dark |
| **Terminal** | WSL 2 + wezterm + Starship |

---

## LSP & Completion

### Installed Language Servers (via Mason)

| Server | Supported Languages |
|---|---|
| `vtsls` | TypeScript, JavaScript, React, Vue (via `@vue/typescript-plugin`) |
| `vue_ls` | Vue 3 |
| `lua_ls` | Lua (including this config) |
| `tailwindcss` | CSS, HTML, Vue, JSX, JavaScript, TypeScript |
| `cssls` | CSS, SCSS, Less |

**Setup**: Mason installs servers, mason-lspconfig ensures they're installed, nvim-lspconfig configures them.

**Activation**: `vim.lsp.enable({ "vue_ls", "vtsls", "lua_ls", "tailwindcss", "cssls" })`

**Special**: vtsls is configured with `@vue/typescript-plugin` from the Vue language server package in Mason for proper TypeScript support in `.vue` files.

### Completion

- **Engine**: nvim-cmp
- **Snippets**: LuaSnip + friendly-snippets (VSCode format)
- **Sources** (by priority): LSP → Snippets → Buffer → Path

---

## Starship Prompt

The prompt is configured for:
- **WSL 2** environment (supports `wslpath` for Windows path integration)
- **Git integration** with detailed status (modified, staged, ahead/behind, conflicted)
- **Directory truncation** to 3 segments + repo root
- **Solarized dark** colors with emoji icons
- **Node.js version** detection (displays version if `package.json` or `.nvmrc` exists)

**Format**: `[user][@host] [directory] [git-branch] [git-status] [node-version] → [prompt-char]`

---

## Claude Code Integration

### Neovim Plugin

- **Plugin**: `claudecode.nvim` provides tight integration with Claude Code
- **Keymaps**: All under `<leader>a` prefix
  - `<leader>ac`: Toggle Claude Code window
  - `<leader>af`: Focus Claude window
  - `<leader>ar`: Resume Claude session
  - `<leader>aC`: Continue Claude session
  - `<leader>as`: Send selection or file to Claude
  - `<leader>aa` / `<leader>ad`: Accept/deny diffs
- See `nvim/lua/plugins/claude.lua` for complete keymap list

### Configuration (`.claude/settings.local.json`)

```json
{
  "permissions": {
    "allow": ["Bash(git *)", "Read", "Edit"]
  },
  "model": "haiku",
  "effortLevel": "low",
  "outputStyle": "Proactive"
}
```

- **Model**: Haiku 4.5 (fast, efficient for this config)
- **Effort Level**: Low (minimal interruptions for routine tasks)
- **Output Style**: Proactive (execute immediately, minimize confirmation prompts)
- **Permissions**: Git operations, file reading/editing allowed by default

---

## Recent Updates

- **Statusline**: Replaced `vim-airline` with `lualine.nvim` (more modern, actively maintained)
- **Keymap Help**: Added `which-key.nvim` (`<leader>?` shows buffer-local keymaps)
- **Claude Integration**: Added `claudecode.nvim` for Claude Code workflow
- **Marks Plugin**: Added `marks.nvim` for enhanced mark management
- **LSP**: Updated to use Neovim 0.11+ native `vim.lsp.enable()` API

---

## Notes for Future Work

- The Neovim CLAUDE.md (`nvim/CLAUDE.md`) is **comprehensive and detailed** — consult it for plugin-specific questions, keymaps, and LSP configuration
- `lazy-lock.json` pins plugin versions and **must be committed** to reproduce the environment exactly
- `htop/` and `wezterm.lua` are secondary configs; focus on `nvim/` for most editing tasks
- `.claude/` directory contains Claude Code harness settings and can include hooks for automation
- WSL-specific keymaps exist for Windows integration (e.g., `W` in oil.nvim opens explorer.exe)
- All keymaps are documented in `nvim/CLAUDE.md` — use `<leader>?` (which-key) to explore interactively

#### Testing config changes
```bash
# Reload current Neovim config file:
# :luafile % (mapped to <leader>s in normal mode)

# Reload all via shell:
nvim +qa  # Exit all instances, reload on next launch
```

#### Viewing git history
```bash
git log --oneline
git log -p [file]        # Show changes to specific file
git diff --cached        # Staged changes
```

---

## Repository Structure

```
.config/
├── nvim/                      # Neovim configuration (main)
│   ├── init.lua               # Entry point; loads config/ + plugins/
│   ├── lua/
│   │   ├── config/            # Core settings
│   │   │   ├── options.lua    # Neovim options (numbers, indentation, colors)
│   │   │   ├── keymaps.lua    # Global keybindings (leader = ",")
│   │   │   ├── autocmds.lua   # Auto-commands (trailing whitespace highlight, etc.)
│   │   │   └── lazy.lua       # lazy.nvim bootstrap
│   │   └── plugins/           # Plugin specs (lazy.nvim format)
│   │       ├── lsp.lua        # LSP: Mason, vtsls, vue_ls, lua_ls, tailwindcss, cssls
│   │       ├── cmp.lua        # Autocompletion: nvim-cmp, LuaSnip, friendly-snippets
│   │       ├── ui.lua         # UI: solarized, indentLine, nvim-web-devicons
│   │       ├── lualine.lua    # Statusline & tabline (replaces vim-airline)
│   │       ├── keyhelper.lua  # which-key.nvim (keymap helper)
│   │       ├── nav.lua        # Navigation: oil.nvim, fzf, fzf.vim
│   │       ├── editor.lua     # Text editing: vim-surround, tcomment, doorboy, taboo, multi-cursors
│   │       ├── tools.lua      # Utilities: toggleterm.nvim, marks.nvim
│   │       ├── treesitter.lua # TreeSitter highlighting & indentation
│   │       └── claude.lua     # Claude Code integration (claudecode.nvim)
│   ├── lazy-lock.json         # Pinned plugin versions (commit to git)
│   └── CLAUDE.md              # Detailed Neovim docs (comprehensive plugin reference)
│
├── starship.toml              # Prompt config (git status, directory, node version)
├── htop/                      # System monitor settings
│   └── htoprc                 # htop configuration
├── wezterm.lua (symlink)      # → /mnt/c/Users/amett/.wezterm.lua (Windows terminal config)
├── .claude/                   # Claude Code settings (NEW)
│   ├── settings.json          # Claude Code harness settings
│   ├── keybindings.json       # Custom keybindings (optional)
│   └── hooks/                 # Git hooks (optional)
├── .gitignore
├── CLAUDE.md                  # This file (dotfiles overview & Neovim quick reference)
└── .git/
```

---

## Key Patterns

### Neovim Plugin Organization

Plugins are organized by function, not size. Each file in `nvim/lua/plugins/` returns a lazy.nvim spec table:

```lua
return {
  {
    "author/plugin-name",
    dependencies = { "other/plugin" },
    config = function()
      require("plugin").setup({ ... })
    end,
  },
  -- ...
}
```

**Adding a plugin**: Create or edit a file in `nvim/lua/plugins/`, add a spec, then `:Lazy sync`.

### Configuration Load Order

1. `init.lua`: Set `vim.g.mapleader = ","` **before everything**
2. `lua/config/options.lua`: Neovim options (tabs, colors, UI)
3. `lua/config/keymaps.lua`: Global keybindings
4. `lua/config/autocmds.lua`: Auto-commands
5. `lua/config/lazy.lua`: Bootstrap lazy.nvim and load all plugins from `lua/plugins/`

### Conventions

| Convention | Details |
|---|---|
| **Indentation** | 2 spaces (no tabs) |
| **Encoding** | UTF-8 |
| **Whitespace** | Stripped on save (better-whitespace plugin) |
| **Clipboard** | System clipboard enabled (`unnamedplus`) |
| **Colorscheme** | solarized dark |
| **Terminal** | WSL 2 + wezterm + Starship |

---

## LSP & Completion

### Installed Language Servers (via Mason)

| Server | Supported Languages |
|---|---|
| `vtsls` | TypeScript, JavaScript, React, Vue (via `@vue/typescript-plugin`) |
| `vue_ls` | Vue 3 |
| `lua_ls` | Lua (including this config) |
| `tailwindcss` | CSS, HTML, Vue, JSX, JavaScript, TypeScript |
| `cssls` | CSS, SCSS, Less |

**Setup**: Mason installs servers, mason-lspconfig ensures they're installed, nvim-lspconfig configures them.

**Activation**: `vim.lsp.enable({ "vue_ls", "vtsls", "lua_ls", "tailwindcss", "cssls" })`

**Special**: vtsls is configured with `@vue/typescript-plugin` from the Vue language server package in Mason for proper TypeScript support in `.vue` files.

### Completion

- **Engine**: nvim-cmp
- **Snippets**: LuaSnip + friendly-snippets (VSCode format)
- **Sources** (by priority): LSP → Snippets → Buffer → Path

---

## Starship Prompt

The prompt is configured for:
- **WSL 2** environment (supports `wslpath` for Windows path integration)
- **Git integration** with detailed status (modified, staged, ahead/behind, conflicted)
- **Directory truncation** to 3 segments + repo root
- **Solarized dark** colors with emoji icons
- **Node.js version** detection (displays version if `package.json` or `.nvmrc` exists)

**Format**: `[user][@host] [directory] [git-branch] [git-status] [node-version] → [prompt-char]`

---

## Claude Code Integration

### Neovim Plugin

- **Plugin**: `claudecode.nvim` provides tight integration with Claude Code
- **Keymaps**: All under `<leader>a` prefix
  - `<leader>ac`: Toggle Claude Code window
  - `<leader>af`: Focus Claude window
  - `<leader>ar`: Resume Claude session
  - `<leader>aC`: Continue Claude session
  - `<leader>as`: Send selection or file to Claude
  - `<leader>aa` / `<leader>ad`: Accept/deny diffs
- See `nvim/lua/plugins/claude.lua` for complete keymap list

### Configuration (`.claude/settings.local.json`)

```json
{
  "permissions": {
    "allow": ["Bash(git *)", "Read", "Edit"]
  },
  "model": "haiku",
  "effortLevel": "low",
  "outputStyle": "Proactive"
}
```

- **Model**: Haiku 4.5 (fast, efficient for this config)
- **Effort Level**: Low (minimal interruptions for routine tasks)
- **Output Style**: Proactive (execute immediately, minimize confirmation prompts)
- **Permissions**: Git operations, file reading/editing allowed by default

---

## Recent Updates

- **Statusline**: Replaced `vim-airline` with `lualine.nvim` (more modern, actively maintained)
- **Keymap Help**: Added `which-key.nvim` (`<leader>?` shows buffer-local keymaps)
- **Claude Integration**: Added `claudecode.nvim` for Claude Code workflow
- **Marks Plugin**: Added `marks.nvim` for enhanced mark management
- **LSP**: Updated to use Neovim 0.11+ native `vim.lsp.enable()` API

---

## Notes for Future Work

- The Neovim CLAUDE.md (`nvim/CLAUDE.md`) is **comprehensive and detailed** — consult it for plugin-specific questions, keymaps, and LSP configuration
- `lazy-lock.json` pins plugin versions and **must be committed** to reproduce the environment exactly
- `htop/` and `wezterm.lua` are secondary configs; focus on `nvim/` for most editing tasks
- `.claude/` directory contains Claude Code harness settings and can include hooks for automation
- WSL-specific keymaps exist for Windows integration (e.g., `W` in oil.nvim opens explorer.exe)
- All keymaps are documented in `nvim/CLAUDE.md` — use `<leader>?` (which-key) to explore interactively
