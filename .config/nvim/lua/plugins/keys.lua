--
-- Keys config
--

return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = function()
      local extras = require("which-key.extras")

      return {
        icons = {
          separator = "",
        },
        preset = "modern",
        spec = {
          {
            mode = {
              "n",
              "x",
            },
            {
              "<leader><tab>",
              group = "tabs",
            },
            {
              "<leader>c",
              group = "code",
            },
            {
              "<leader>d",
              group = "debug",
            },
            {
              "<leader>dp",
              group = "profiler",
            },
            {
              "<leader>f",
              group = "file/find",
            },
            {
              "<leader>g",
              group = "git",
            },
            {
              "<leader>gh",
              group = "hunks",
            },
            {
              "<leader>q",
              group = "quit/session",
            },
            {
              "<leader>s",
              group = "search",
            },
            {
              "<leader>sn",
              group = "noice",
            },
            {
              "<leader>u",
              group = "ui",
            },
            {
              "<leader>x",
              group = "diagnostics/quickfix",
            },
            {
              "[",
              group = "prev",
            },
            {
              "]",
              group = "next",
            },
            {
              "g",
              group = "goto",
            },
            {
              "gs",
              group = "surround",
            },
            -- {
            --   "z",
            --   group = "fold",
            -- },
            {
              "<leader>b",
              group = "buffer",
              expand = function()
                return extras.expand.buf()
              end,
            },
            {
              "<leader>w",
              group = "windows",
              proxy = "<c-w>",
              expand = function()
                return extras.expand.win()
              end,
            },
            {
              "gx",
              desc = "Open with system app",
            },
          },
        },
        win = {
          width = 0.8,
          row = -4,
        },
      }
    end,
    keys = function()
      local which_key = require("which-key")

      return {
        {
          "<leader>?",
          function()
            which_key.show({
              global = false,
            })
          end,
          desc = "Local keymaps",
        },
        {
          "<c-w><space>",
          function()
            which_key.show({
              keys = "<c-w>",
              loop = true,
            })
          end,
          desc = "Window Hydra Mode (which-key)",
        },
      }
    end,
  },
}
