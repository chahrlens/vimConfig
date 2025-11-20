return {
  "zbirenbaum/copilot.lua",
  event = "InsertEnter",
  config = function()
    require("copilot").setup({
      suggestion = {
        enabled = true,
        auto_trigger = true,
        keymap = {
          accept = "<C-l>", -- puedes cambiarlo si lo prefieres
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      panel = { enabled = true },
      filetypes = {
        markdown = true,
        help = true,
        -- puedes excluir lenguajes aquí si lo deseas:
        -- ["*"] = false,
      },
      server_opts_overrides = {
        settings = {
          advanced = {
            listCount = 10, -- Ajusta el número de sugerencias si es necesario
          },
        },
      },
    })
  end,
}
