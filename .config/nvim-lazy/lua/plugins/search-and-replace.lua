return {
  {
    "nvim-pack/nvim-spectre",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {},
    keys = {
      {
        "<leader>fr",
        function()
          require("spectre").toggle()
        end,
        desc = "Toggle search and replace",
      },
      {
        "<leader>fw",
        function()
          require("spectre").open_visual({ select_word = true })
        end,
        desc = "Search and replace word",
      },
      {
        "<leader>fw",
        function()
          require("spectre").open_visual()
        end,
        mode = "v",
        desc = "Search and replace selection",
      },
      {
        "<leader>fp",
        function()
          require("spectre").open_file_search({ select_word = true })
        end,
        desc = "Search and replace in file",
      },
    },
  },
}
