--
-- Lines config
--

return {
  {
    "romgrk/barbar.nvim",
    event = "VeryLazy",
    dependencies = {
      "echasnovski/mini.icons",
    },
    keys = {
      { "<leader>bp", "<Cmd>BufferPin<CR>", desc = "Toggle Pin" },
      { "<leader>bP", "<Cmd>BufferCloseAllButCurrentOrPinned<CR>", desc = "Delete Non-Pinned Buffers" },
      { "<leader>br", "<Cmd>BufferCloseBuffersRight<CR>", desc = "Delete Buffers to the Right" },
      { "<leader>bl", "<Cmd>BufferCloseBuffersLeft<CR>", desc = "Delete Buffers to the Left" },
      { "<S-h>", "<cmd>BufferPrevious<cr>", desc = "Prev Buffer" },
      { "<S-l>", "<cmd>BufferNext<cr>", desc = "Next Buffer" },
      { "[b", "<cmd>BufferPrevious<cr>", desc = "Prev Buffer" },
      { "]b", "<cmd>BufferNext<cr>", desc = "Next Buffer" },
      { "[B", "<cmd>BufferMovePrevious<cr>", desc = "Move buffer prev" },
      { "]B", "<cmd>BufferMoveNext<cr>", desc = "Move buffer next" },
    },
    opts = {
      maximum_padding = 0,
      minimum_padding = 2,
      icons = {
        separator = { left = "", right = "" },
        separator_at_end = false,
        inactive = {
          separator = {
            left = "", -- Disable separators for good
          },
        },
      },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function()
      local icons = require("core.icons")
      local utils = require("core.utils")

      local lualine_require = require("lualine_require")

      -- PERF: Disable lualine custom require
      lualine_require.require = require

      -- vim.o.laststatus = vim.g.lualine_laststatus

      return {
        options = {
          component_separators = {
            left = "",
            right = "",
          },
          -- globalstatus = vim.o.laststatus == 3,
          globalstatus = true,
          disabled_filetypes = {
            statusline = {
              "snacks_dashboard",
            },
          },
          theme = function()
            local C = require("catppuccin.palettes").get_palette()

            return {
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
            }
          end,
        },
        sections = {
          lualine_b = {
            "branch",
            "diff",
          },
          lualine_c = {
            {
              "windows",
              cond = function()
                local bufname = vim.api.nvim_buf_get_name(0)
                local filetype = vim.bo.filetype

                local filetypes = {
                  "NvimTree",
                  "Avante",
                  "AvanteOutline",
                  "AvantePreview",
                }

                return not vim.tbl_contains(filetypes, filetype) and bufname ~= ""
              end,
              disabled_buftypes = {
                "quickfix",
                "prompt",
                "nofile",
              },
              show_filename_only = false,
            },
            "searchcount",
            "selectioncount",
            "command",
          },
          lualine_x = {
            {
              "diagnostics",
              symbols = {
                error = icons.diagnostics.Error,
                warn = icons.diagnostics.Warn,
                info = icons.diagnostics.Info,
                hint = icons.diagnostics.Hint,
              },
            },
          },
        },
        inactive_sections = {
          lualine_c = {},
          lualine_x = {},
        },
        extensions = {
          "fzf",
          "lazy",
          "trouble",
        },
      }
    end,
    init = function()
      vim.g.lualine_laststatus = vim.o.laststatus

      if vim.fn.argc(-1) > 0 then
        vim.o.statusline = " " -- set an empty statusline till lualine loads
      else
        vim.o.laststatus = 0 -- hide the statusline on the starter page
      end
    end,
  },
}
