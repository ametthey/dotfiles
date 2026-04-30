-- Installation des serveurs
require('mason').setup()
require('mason-lspconfig').setup({
  ensure_installed = { 'lua_ls', 'vtsls', 'eslint' }, -- vos serveurs
})

-- Activation (remplace l'ancien .setup{} en boucle)
vim.lsp.enable({
  'lua_ls',
  'vtsls',
  'eslint',
})
