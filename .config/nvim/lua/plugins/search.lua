--
-- Search config
--

return {
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = function()
      local flash = require("flash")

      return {
        {
          "s",
          mode = { "n", "x", "o" },
          function()
            flash.jump()
          end,
          desc = "Flash",
        },
        {
          "S",
          mode = { "n", "o", "x" },
          function()
            flash.treesitter()
          end,
          desc = "Flash Treesitter",
        },
        {
          "r",
          mode = "o",
          function()
            flash.remote()
          end,
          desc = "Remote Flash",
        },
        {
          "R",
          mode = { "o", "x" },
          function()
            flash.treesitter_search()
          end,
          desc = "Treesitter Search",
        },
        {
          "<c-s>",
          mode = { "c" },
          function()
            flash.toggle()
          end,
          desc = "Toggle Flash Search",
        },
        -- Simulate nvim-treesitter incremental selection
        {
          "<c-space>",
          mode = { "n", "o", "x" },
          function()
            flash.treesitter({
              actions = {
                ["<c-space>"] = "next",
                ["<BS>"] = "prev",
              },
            })
          end,
          desc = "Treesitter Incremental Selection",
        },
      }
    end,
  },
  {
    "MagicDuck/grug-far.nvim",
    cmd = {
      "GrugFar",
      "GrugFarWithin",
    },
    keys = function()
      local grug_far = require("grug-far")

      return {
        {
          "<leader>sr",
          function()
            local ext = vim.bo.buftype == "" and vim.fn.expand("%:e")

            grug_far.open({
              transient = true,
              prefills = {
                filesFilter = ext and ext ~= "" and "*." .. ext or nil,
              },
            })
          end,
          desc = "Search and replace",
          mode = {
            "n",
            "x",
          },
        },
      }
    end,
    opts = {
      headerMaxWidth = 80,
    },
  },
}
