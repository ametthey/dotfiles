-- Module de logging pour Neovim
local M = {}

local log_file = vim.fn.expand("~/.local/share/nvim/nvim_errors.log")

-- Fonction pour logger un message avec timestamp
function M.error(msg)
  local f = io.open(log_file, "a")
  if f then
    local timestamp = os.date("%Y-%m-%d %H:%M:%S")
    f:write(string.format("[%s] ERROR: %s\n", timestamp, msg))
    f:close()
  end
  vim.notify("❌ " .. msg, vim.log.levels.ERROR)
end

function M.warn(msg)
  local f = io.open(log_file, "a")
  if f then
    local timestamp = os.date("%Y-%m-%d %H:%M:%S")
    f:write(string.format("[%s] WARN: %s\n", timestamp, msg))
    f:close()
  end
  vim.notify("⚠️  " .. msg, vim.log.levels.WARN)
end

function M.info(msg)
  local f = io.open(log_file, "a")
  if f then
    local timestamp = os.date("%Y-%m-%d %H:%M:%S")
    f:write(string.format("[%s] INFO: %s\n", timestamp, msg))
    f:close()
  end
  vim.notify("ℹ️  " .. msg, vim.log.levels.INFO)
end

-- Afficher le chemin du fichier log
function M.show_log()
  vim.cmd("edit " .. log_file)
end

-- Vider le fichier log
function M.clear_log()
  local f = io.open(log_file, "w")
  if f then
    f:close()
    vim.notify("✓ Log vidé", vim.log.levels.INFO)
  end
end

return M
