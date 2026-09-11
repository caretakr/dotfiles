--
-- Interface config
--

return {
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    keys = function()
      local noice = require("noice")
      local lsp = require("noice.lsp")

      return {
        {
          "<S-Enter>",
          function()
            noice.redirect(vim.fn.getcmdline())
          end,
          mode = "c",
          desc = "Redirect cmdline",
        },
        {
          "<leader>snl",
          function()
            noice.cmd("last")
          end,
          desc = "Last message",
        },
        {
          "<leader>snh",
          function()
            noice.cmd("history")
          end,
          desc = "All history",
        },
        {
          "<leader>sna",
          function()
            noice.cmd("all")
          end,
          desc = "All messages",
        },
        {
          "<leader>snd",
          function()
            noice.cmd("dismiss")
          end,
          desc = "Dismiss all",
        },
        {
          "<c-f>",
          function()
            if not lsp.scroll(4) then
              return "<c-f>"
            end
          end,
          silent = true,
          expr = true,
          desc = "Scroll forward",
          mode = { "i", "n", "s" },
        },
        {
          "<c-b>",
          function()
            if not lsp.scroll(-4) then
              return "<c-b>"
            end
          end,
          silent = true,
          expr = true,
          desc = "Scroll backward",
          mode = { "i", "n", "s" },
        },
      }
    end,
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
        progress = {
          enabled = false,
        },
      },
      views = {
        cmdline_popup = {
          position = {
            row = "50%",
          },
        },
        mini = {
          position = {
            row = -2,
            col = "100%",
          },
        },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
      },
    },
  },
  {
    "MunifTanjim/nui.nvim",
    lazy = true,
  },
}
