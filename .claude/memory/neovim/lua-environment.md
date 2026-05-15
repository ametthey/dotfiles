---
name: lua-environment
description: Lua development environment for Neovim config, patterns, and tooling
metadata:
  type: reference
---

# Lua Environment for Neovim

## 📦 Lua Basics (for Neovim)

### Variables & Tables

```lua
-- Variables
local var = "value"
local num = 42
local bool = true
local nil_val = nil

-- Tables (arrays + dicts)
local array = { 1, 2, 3 }
local dict = { name = "John", age = 30 }
local mixed = { "a", b = 2, { nested = true } }

-- Access
array[1]           -- 1
dict.name          -- "John"
dict["name"]       -- "John"
table.insert(array, 4)
table.remove(array)
```

### Functions

```lua
local function add(a, b)
  return a + b
end

-- Anonymous / lambda
local double = function(x) return x * 2 end
local square = function(x) return x ^ 2 end

-- Table methods
local obj = {}
function obj:method()
  return self.value
end
obj:method()  -- dot syntax calls with self

-- Variadic
function concat(...) 
  return table.concat({ ... }, ", ")
end
```

### Strings & Formatting

```lua
-- String operations
local str = "hello"
str:upper()           -- "HELLO"
str:lower()           -- "hello"
string.len(str)       -- 5
string.sub(str, 1, 2) -- "he"

-- Formatting
string.format("%.2f", 3.14159)  -- "3.14"
string.format("%s %d", "age", 42)  -- "age 42"

-- String interpolation (Lua 5.3+)
local name = "John"
local age = 30
-- No native interpolation; use format or concatenation
print("Name: " .. name .. ", Age: " .. age)
```

## 🔌 Neovim API Patterns

### vim.g, vim.o, vim.bo, vim.wo

```lua
-- Global variables (vim.g)
vim.g.mapleader = ","

-- Options (vim.o = both global + local)
vim.o.number = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true

-- Buffer-local (vim.bo)
vim.bo.filetype = "lua"
vim.bo.textwidth = 80

-- Window-local (vim.wo)
vim.wo.wrap = false
vim.wo.cursorline = true
```

### Keymaps

```lua
-- Basic keymap
vim.keymap.set("n", "<leader>f", ":Telescope find_files<CR>", { noremap = true })

-- With options
vim.keymap.set("n", "<leader>w", function()
  vim.cmd("write")
end, { 
  noremap = true, 
  silent = true,
  desc = "Save file" 
})

-- Insert mode
vim.keymap.set("i", "<C-h>", "<BS>", { noremap = true })

-- Visual mode
vim.keymap.set("v", "<leader>d", ":delete<CR>", { silent = true })

-- Delete keymap
vim.keymap.del("n", "<leader>old")
```

### Autocmds

```lua
-- Autocmd group
local group = vim.api.nvim_create_augroup("MyGroup", { clear = true })

-- Simple autocmd
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "lua",
  callback = function()
    vim.bo.textwidth = 120
  end
})

-- With command
vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  pattern = "*",
  command = "%s/\\s\\+$//e"  -- Strip trailing whitespace
})
```

### require() & modules

```lua
-- Load module (searches lua/config/, lua/plugins/, etc.)
local config = require("config.options")

-- Safe require with error handling
local ok, result = pcall(require, "some.module")
if not ok then
  vim.notify("Error loading module: " .. result, vim.log.levels.ERROR)
else
  result.setup()
end

-- Reload (for development)
package.loaded["module.name"] = nil
require("module.name")  -- Reloads
```

## ⚙️ lazy.nvim Plugin Spec

```lua
return {
  {
    "author/plugin-name",
    version = "*",  -- Use latest release
    
    -- Dependencies (load first)
    dependencies = { "other/plugin" },
    
    -- When to load
    event = "VeryLazy",  -- Lazy load
    -- event = { "BufReadPre", "BufNewFile" },
    -- cmd = "PluginCommand",
    -- ft = "filetype",
    
    -- Setup
    config = function(plugin, opts)
      require("plugin").setup(opts)
    end,
    
    -- Merge with default opts
    opts = {
      option1 = true,
      option2 = "value"
    }
  }
}
```

## 🎯 Common Patterns

### Conditional Setup by Language

```lua
local function setup_lsp_for_ft(ft, servers)
  vim.api.nvim_create_autocmd("FileType", {
    pattern = ft,
    callback = function()
      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end
    end
  })
end

setup_lsp_for_ft("lua", { "lua_ls" })
setup_lsp_for_ft("typescript", { "vtsls" })
```

### Safe Table Access

```lua
-- Without error if missing
local function get_nested(tbl, keys)
  local result = tbl
  for _, key in ipairs(keys) do
    result = result[key]
    if result == nil then return nil end
  end
  return result
end

-- Usage
local val = get_nested(config, { "lsp", "servers", "lua_ls" })
```

### Merging Tables

```lua
local function merge_tables(base, override)
  local result = vim.tbl_extend("force", base, override)
  return result
end

local defaults = { a = 1, b = 2 }
local custom = { b = 3, c = 4 }
local merged = merge_tables(defaults, custom)
-- { a = 1, b = 3, c = 4 }
```

## 🛠️ Development Tools

### Reload config

```bash
# Reload Neovim config
:luafile %  # Reload current file
:source %   # Source .vim file

# Or from shell
nvim +qa    # Quit all, relaunch
```

### Debugging

```lua
-- Print (visible in :messages)
print("Debug: " .. vim.inspect(var))

-- Log to file
vim.fn.writefile({ "Debug output" }, "/tmp/nvim-debug.log", "a")

-- Inspect tables
print(vim.inspect({ key = "value", nested = { a = 1 } }))
```

### Testing

```lua
-- Simple assertion
local function assert_equal(a, b, msg)
  if a ~= b then
    error(msg or string.format("%s ~= %s", a, b))
  end
end
```

## 📚 Neovim LSP API

```lua
-- List active servers
vim.lsp.get_active_clients()

-- Enable servers (Neovim 0.11+)
vim.lsp.enable({ "lua_ls", "vtsls" })

-- Disable server
vim.lsp.disable("server_name")

-- Check if LSP started
if vim.lsp.buf_is_attached(0, "lua_ls") then
  -- LSP active
end
```
