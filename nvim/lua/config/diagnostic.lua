function PrintDiagnostics(opts, bufnr, line_nr, client_id)
  bufnr = bufnr or 0
  line_nr = line_nr or (vim.api.nvim_win_get_cursor(0)[1] - 1)
  opts = opts or { lnum = line_nr }

  local line_diagnostics = vim.diagnostic.get(bufnr, opts)
  if vim.tbl_isempty(line_diagnostics) then return end

  local messages = {}
  for i, diagnostic in ipairs(line_diagnostics) do
    table.insert(messages, string.format("%d: %s", i, diagnostic.message or ""))
  end

  vim.api.nvim_echo({ { table.concat(messages, "\n"), "Normal" } }, false, {})
end
-- vim.cmd [[ autocmd! CursorHold * lua PrintDiagnostics() ]]
