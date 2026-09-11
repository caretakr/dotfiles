--
-- Format config
--

return {
  {
    "stevearc/conform.nvim",
    lazy = true,
    cmd = "ConformInfo",
    keys = function()
      local conform = require("conform")

      return {
        {
          "<leader>cF",
          function()
            conform.format({
              formatters = {
                "injected",
              },
              timeout_ms = 5000,
            })
          end,
          mode = { "n", "x" },
          desc = "Format injected languages",
        },
      }
    end,
    opts = function()
      local snacks = require("snacks")

      vim.g.format_on_save = true

      snacks.toggle
        .new({
          id = "format_on_save",
          name = "Format on Save",
          get = function()
            return vim.g.format_on_save
          end,
          set = function(_)
            vim.g.format_on_save = not vim.g.format_on_save
          end,
        })
        :map("<leader>cf")

      return {
        default_format_opts = {
          timeout_ms = 5000,
          lsp_format = "fallback", -- not recommended to change
        },
        formatters_by_ft = {
          ansible = {
            lsp_format = "never",
          },
          c = {
            "clang-format",
          },
          cpp = {
            "clang-format",
          },
          css = {
            "prettierd",
          },
          dockerfile = {
            lsp_format = "never",
          },
          go = {
            "goimports",
            "gofumpt",
          },
          graphql = {
            "prettierd",
          },
          handlebars = {
            "prettierd",
          },
          html = {
            "prettierd",
          },
          htmlangular = {
            "prettierd",
          },
          javascript = {
            "prettierd",
          },
          javascriptreact = {
            "prettierd",
          },
          json = {
            "prettierd",
          },
          jsonc = {
            "prettierd",
          },
          lua = {
            "stylua",
          },
          markdown = {
            "prettierd",
          },
          python = {
            "ruff_fix",
            "ruff_format",
            "ruff_organize_imports",
          },
          rust = {
            "rustfmt",
          },
          scss = {
            "prettierd",
          },
          sh = {
            lsp_format = "never",
          },
          terraform = {
            "terraform_fmt",
          },
          ["terraform-vars"] = {
            "terraform_fmt",
          },
          tf = {
            "terraform_fmt",
          },
          typescript = {
            "prettierd",
          },
          typescriptreact = {
            "prettierd",
          },
          vue = {
            "prettierd",
          },
          yaml = {
            "prettierd",
          },
        },
        format_on_save = function()
          if vim.g.format_on_save then
            return {
              timeout_ms = 5000,
            }
          else
            return
          end
        end,
        formatters = {
          injected = {
            options = {
              ignore_errors = true,
            },
          },
        },
      }
    end,
  },
}
