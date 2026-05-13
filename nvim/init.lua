-- Le mapleader doit être défini avant de charger les plugins
local vim = vim ---@type vim
vim.g.mapleader = ","

require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
require("config.which_key_config")
