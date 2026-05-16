-- LSP Configuration (Language Server Protocol) — Neovim API: vim.lsp
-- Équivalent Vim 8+: coc.nvim, vim-lsp
-- Docs Vim: :help lsp (Vim 9.0+), :help language-server-protocol
-- Docs Neovim: :help lsp, :help lsp-configuration
-- Cette config utilise les APIs natives de Neovim (vim.lsp.enable, vim.lsp.config)
return {
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim" },
    config = function()
      -- Mason: gestionnaire de Language Servers
      -- Équivalent Vim: vim-lsp (installe manuellement les serveurs)
      -- Docs: :help mason, mason lspconfig assure que les serveurs sont installés
      require("mason-lspconfig").setup({
        ensure_installed = { "vue_ls", "vtsls", "lua_ls", "tailwindcss", "cssls" },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = { "mason-org/mason-lspconfig.nvim" },
    config = function()
      -- nvim-lspconfig: configurations natives Neovim pour les Language Servers
      -- Équivalent Vim: coc.nvim ou vim-lsp + configurations manuelles
      -- Docs Neovim: :help lsp-configuration, vim.lsp.config, vim.lsp.enable
      -- La fonction vim.lsp.config() configure les serveurs individuels
      -- La fonction vim.lsp.enable() active les serveurs configurés
      local mason_path = vim.fn.expand("$MASON")

      -- vtsls: TypeScript/JavaScript LSP avec support Vue via @vue/typescript-plugin
      -- Utilise le plugin TypeScript de Vue pour meilleure intégration .vue
      vim.lsp.config('vtsls', {
        filetypes = { 'typescript', 'javascript', 'typescriptreact', 'javascriptreact', 'vue' },
        settings = {
          vtsls = {
            tsserver = {
              globalPlugins = {
                {
                  name = "@vue/typescript-plugin",
                  location = mason_path .. "/packages/vue-language-server/node_modules/@vue/language-server",
                  languages = { "vue" },
                  configNamespace = "typescript",
                  enableForWorkspaceTypeScriptVersions = true,
                },
              },
            },
          },
        },
      })

      -- vue_ls: LSP pour Vue 3 (structure, templates, style)
      -- Souvent utilisé en tandem avec vtsls pour une couverture complète
      vim.lsp.config('vue_ls', {
        filetypes = { 'vue' },
        root_markers = { 'package.json', '.git' },
      })

      -- lua_ls: LSP pour Lua (cette config utilise lazydev.nvim pour l'autocomplétion Neovim API)
      -- Diagnostic global "vim" supprimé car utilisé partout en Lua Neovim
      -- Docs: :help luadev.nvim, vim.lsp.config
      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" }
            }
          }
        }
      })

      -- Activation des serveurs configurés
      -- Équivalent Vim: :LspStatus (vim-lsp)
      -- Docs: :help vim.lsp.enable
      vim.lsp.enable({ "vue_ls", "vtsls", "lua_ls", "tailwindcss", "cssls" })
    end,
  },
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      -- lazydev.nvim: fourni l'autocomplétion LSP pour les APIs Neovim lors de l'édition Lua
      -- Charge les stubs Neovim pour nvim-lspconfig → lua_ls
      -- Docs: :help lazydev.nvim, vim.lsp, vim.api.*
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    }
  },
}
