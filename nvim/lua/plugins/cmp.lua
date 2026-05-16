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

      -- SOURCES CMP — Ordre de priorité: LSP > Snippets > Buffer > Lazydev > Path
      -- Affichage: [SOURCE] label (couleur spécifique pour chaque source)
      -- Couleurs personnalisées pour chaque source
      -- LSP — Suggestions du Language Server (TypeScript, Vue, Lua, etc.)
      vim.api.nvim_set_hl(0, "CmpItemMenuLSP", { fg = "#f7768e", bg = "NONE" })
      -- Snippet — Expansions de code (friendly-snippets format VSCode)
      vim.api.nvim_set_hl(0, "CmpItemMenuSnippet", { fg = "#9ece6a", bg = "NONE" })
      -- Buffer — Mots du buffer courant
      vim.api.nvim_set_hl(0, "CmpItemMenuBuffer", { fg = "#bb9af7", bg = "NONE" })
      -- Lazydev — Autocomplétion APIs Neovim (vim.lsp, vim.api, etc.)
      vim.api.nvim_set_hl(0, "CmpItemMenuLazydev", { fg = "#7dcfff", bg = "NONE" })
      -- Path — Chemins de fichiers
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
          -- KEYMAPS NVIM-CMP — Activation: mode insertion ou snippets
          -- Ces keymaps ne fonctionnent que quand le menu cmp est ouvert
          -- (sauf <Tab> qui fonctionne aussi pour les snippets)

          -- <C-h> — Déclencher la complétion manuellement
          -- Utilité: Ouvrir le menu cmp si autocomplétion inactive
          -- Contexte: Mode insertion
          ["<C-h>"]   = cmp.mapping.complete(),

          -- <CR> (Return/Enter) — Confirmer et insérer la sélection
          -- Utilité: Valider le choix et insérer dans le buffer
          -- Comportement: select = true → auto-sélectionne le premier item
          -- Contexte: Menu cmp ouvert
          ["<CR>"]      = cmp.mapping.confirm({ select = true }),

          -- <C-e> — Annuler/Fermer le menu cmp
          -- Utilité: Abandonner la complétion sans insérer
          -- Contexte: Menu cmp ouvert, retour au texte inchangé
          ["<C-e>"]     = cmp.mapping.abort(),

          -- <C-n> — Sélectionner l'élément SUIVANT
          -- Utilité: Navigator vers le bas dans la liste de complétion
          -- Contexte: Menu cmp ouvert
          ["<C-n>"]     = cmp.mapping.select_next_item(),

          -- <C-p> — Sélectionner l'élément PRÉCÉDENT
          -- Utilité: Naviguer vers le haut dans la liste de complétion
          -- Contexte: Menu cmp ouvert
          ["<C-p>"]     = cmp.mapping.select_prev_item(),

          -- <Tab> — Logique intelligente (snippet ou indentation)
          -- Utilité 1: Si snippet est expandable → étendre/sauter
          -- Utilité 2: Si pas de snippet → fallback (Tab normal)
          -- Contexte: Mode insertion (i) ou snippet (s)
          -- Comportement: luasnip.expand_or_jump() détecte:
          --   - Début de snippet → étendre
          --   - Placeholder actif → sauter au suivant
          --   - Fin de snippet → retour Tab normal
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
