return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    dependencies = { "echasnovski/mini.icons", "nvim-tree/nvim-web-devicons" },
    opts = {
      preset = "helix",
      delay = 200,
      notify = true,
      icons = {
        breadcrumb = "»",
        separator = "➜",
        group = "+",
        ellipsis = "…",
        mappings = true,
        rules = {},
      },
      plugins = {
        marks = true,
        registers = true,
        spelling = { enabled = true, suggestions = 20 },
        presets = {
          operators = true,
          motions = true,
          text_objects = true,
          windows = true,
          nav = true,
          z = true,
          g = true,
        },
      },
      win = {
        no_overlap = true,
        padding = { 1, 2 },
        title = true,
        title_pos = "center",
        border = "double",
      },
      layout = {
        width = { min = 20, max = 160 },
        spacing = 3,
      },
      sort = { "local", "order", "group", "alphanum", "mod" },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)

      -- Register icon sources (mini.icons first, then nvim-web-devicons)
      -- wk.register({
      --   icon = {
      --     providers = {
      --       "mini.icons",
      --       "nvim-web-devicons",
      --     },
      --   },
      -- })
    end,
    debug = true,
    keys = {
      {
        "<leader>?",
        function()
          local filename = vim.fn.expand("%:t")
          require("which-key").show({
            global = false,
            win = { title = filename }
          })
        end,
        desc = "Buffer Local Keymaps (which-key)",
      },
    },
  }
}
