-- Autocomplétion (nvim-cmp) — Neovim API: vim.lsp.completion, vim.opt.completefunc
-- Moteur de complétion moderne remplaçant vim-autocomplpopup (acp)
-- Docs Vim: :help complete-functions, :help ins-completion
-- Docs Neovim: :help lsp-completion
return {
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    build = "make install_jsregexp",
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "saadparwaiz1/cmp_luasnip",
      "L3MON4D3/LuaSnip",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      -- Couleurs personnalisées pour chaque source
      vim.api.nvim_set_hl(0, "CmpItemMenuLSP", { fg = "#f7768e", bg = "NONE" })
      vim.api.nvim_set_hl(0, "CmpItemMenuSnippet", { fg = "#9ece6a", bg = "NONE" })
      vim.api.nvim_set_hl(0, "CmpItemMenuBuffer", { fg = "#bb9af7", bg = "NONE" })
      vim.api.nvim_set_hl(0, "CmpItemMenuLazydev", { fg = "#7dcfff", bg = "NONE" })
      vim.api.nvim_set_hl(0, "CmpItemMenuPath", { fg = "#e0af68", bg = "NONE" })

      -- Configuration nvim-cmp
      -- snippet.expand: intègre LuaSnip pour l'expansion des snippets LSP
      -- Vim equivalent: vim-snipmate ou vim-snips
      -- Neovim: :help cmp.config.sources
      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-h>"]   = cmp.mapping.complete(),
          ["<CR>"]      = cmp.mapping.confirm({ select = true }),
          ["<C-e>"]     = cmp.mapping.abort(),
          ["<C-n>"]     = cmp.mapping.select_next_item(),
          ["<C-p>"]     = cmp.mapping.select_prev_item(),
          ["<Tab>"]     = cmp.mapping(function(fallback)
            if luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        formatting = {
          format = function(entry, vim_item)
            local source_names = {
              nvim_lsp = "[LSP]",
              luasnip = "[Snippet]",
              buffer = "[Buffer]",
              lazydev = "[Lazydev]",
              path = "[Path]",
            }
            vim_item.menu = source_names[entry.source.name]

            local highlight_map = {
              nvim_lsp = "CmpItemMenuLSP",
              luasnip = "CmpItemMenuSnippet",
              buffer = "CmpItemMenuBuffer",
              lazydev = "CmpItemMenuLazydev",
              path = "CmpItemMenuPath",
            }
            vim_item.menu_hl_group = highlight_map[entry.source.name]
            return vim_item
          end,
        },
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "lazydev" },
          { name = "path" },
        }),
      })
    end,
  },
}
