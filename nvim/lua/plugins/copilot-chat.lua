return {
  "CopilotC-Nvim/CopilotChat.nvim",
  branch = "canary",
  dependencies = {
    { "zbirenbaum/copilot.lua" }, -- asegúrate de tener copilot funcionando
    { "nvim-lua/plenary.nvim" },
  },
  opts = {
    debug = false,
    show_folds = false,
    token = vim.fn.system("gh auth token"):gsub("%s+", ""),
    auto_follow_cursor = true,
    window = {
      layout = "float",
      relative = "editor",
      width = 0.6,
      height = 0.6,
      border = "rounded",
    },
  },
  keys = {
    {
      "<leader>Gc",
      function()
        require("CopilotChat").toggle()
      end,
      desc = "Toggle Copilot Chat",
    },
    {
      "<leader>Ge",
      function()
        require("CopilotChat").explain()
      end,
      mode = { "n", "v" },
      desc = "Copilot Explain",
    },
    {
      "<leader>Gf",
      function()
        require("CopilotChat").fix()
      end,
      mode = { "n", "v" },
      desc = "Copilot Fix",
    },
    {
      "<leader>Gr",
      function()
        require("CopilotChat").review()
      end,
      mode = { "n", "v" },
      desc = "Copilot Review",
    },
  },
}
