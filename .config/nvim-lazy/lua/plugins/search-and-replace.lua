local function git_root()
  local root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]

  if vim.v.shell_error == 0 and root ~= nil and root ~= "" then
    return root
  end

  return vim.fn.getcwd()
end

local function open_spectre_at(path)
  require("spectre").open({
    cwd = path,
    is_close = true,
  })
end

return {
  {
    "nvim-pack/nvim-spectre",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {},
    init = function()
      vim.api.nvim_create_user_command("SpectreRepo", function()
        open_spectre_at(git_root())
      end, {})

      vim.api.nvim_create_user_command("SpectreCwd", function()
        open_spectre_at(vim.fn.getcwd())
      end, {})
    end,
    keys = {
      {
        "<leader>fr",
        function()
          open_spectre_at(git_root())
        end,
        desc = "Search and replace in repo",
      },
      {
        "<leader>fR",
        function()
          open_spectre_at(vim.fn.getcwd())
        end,
        desc = "Search and replace in cwd",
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
