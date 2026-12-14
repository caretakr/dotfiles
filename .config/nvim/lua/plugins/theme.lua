--
-- Theme config
--

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = function()
      local utils = require("core.utils")
      local C = require("catppuccin.palettes").get_palette()

      return {
        transparent_background = true,
        float = {
          transparent = true,
        },
        lsp_styles = {
          virtual_text = {
            errors = { "italic" },
            hints = { "italic" },
            warnings = { "italic" },
            information = { "italic" },
          },
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
          inlay_hints = {
            background = true,
          },
        },
        no_underline = true,
        integrations = {
          barbar = true,
          blink_cmp = true,
          gitsigns = true,
          grug_far = true,
          mini = {
            enabled = true,
          },
          lualine = {
            normal = {
              a = {
                bg = C.blue,
                fg = C.mantle,
                gui = "bold",
              },
              b = {
                bg = utils.blend(C.blue, C.base, 0.75),
                fg = C.text,
              },
              c = {
                fg = C.text,
              },
            },
            insert = {
              a = {
                bg = C.green,
                fg = C.base,
                gui = "bold",
              },
              b = {
                bg = utils.blend(C.green, C.base, 0.75),
                fg = C.green,
              },
            },
            terminal = {
              a = {
                bg = C.green,
                fg = C.base,
                gui = "bold",
              },
              b = {
                bg = utils.blend(C.green, C.base, 0.75),
                fg = C.green,
              },
            },
            command = {
              a = {
                bg = C.peach,
                fg = C.base,
                gui = "bold",
              },
              b = {
                bg = utils.blend(C.peach, C.base, 0.75),
                fg = C.peach,
              },
            },
            visual = {
              a = {
                bg = C.mauve,
                fg = C.base,
                gui = "bold",
              },
              b = {
                bg = utils.blend(C.mauve, C.base, 0.75),
                fg = C.mauve,
              },
            },
            replace = {
              a = {
                bg = C.red,
                fg = C.base,
                gui = "bold",
              },
              b = {
                bg = utils.blend(C.red, C.base, 0.75),
                fg = C.red,
              },
            },
            inactive = {
              a = {
                fg = C.subtext0,
                gui = "bold",
              },
              b = {
                fg = C.subtext0,
              },
              c = {
                fg = C.subtext0,
              },
            },
          },
          lsp_trouble = true,
          noice = true,
          snacks = {
            enabled = false,
          },
          treesitter_context = true,
          which_key = true,
        },
        custom_highlights = function(colors)
          return {
            BufferCurrent = { bg = "none", fg = colors.mauve },
            BufferInactive = { bg = "none", fg = colors.overlay0 },
            BufferScrollArrow = { bg = "none", fg = colors.overlay0 },
            BufferTabpageFill = { bg = "none" },
            BufferVisible = { bg = "none", fg = colors.overlay0 },
            DiagnosticVirtualTextError = {
              bg = utils.blend(colors.red, colors.base, 0.75),
              style = {},
            },
            DiagnosticVirtualTextHint = {
              bg = utils.blend(colors.blue, colors.base, 0.75),
              style = {},
            },
            DiagnosticVirtualTextInfo = {
              bg = utils.blend(colors.green, colors.base, 0.75),
              style = {},
            },
            DiagnosticVirtualTextWarn = {
              bg = utils.blend(colors.yellow, colors.base, 0.75),
              style = {},
            },
            Pmenu = { bg = "none" }, -- for completion transparency
            SnacksIndent = { fg = colors.surface0 },
            TreesitterContextSeparator = { fg = colors.surface0 },
          }
        end,
      }
    end,
    config = function(_, opts)
      require("catppuccin").setup(opts)

      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
