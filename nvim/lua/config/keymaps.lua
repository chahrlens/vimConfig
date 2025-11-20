-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, { desc = "LSP: Renonbrar simbolo" })

vim.keymap.set("n", "<F5>", require("dap").continue)
vim.keymap.set("n", "<F10>", require("dap").step_over)
vim.keymap.set("n", "<F11>", require("dap").step_into)
vim.keymap.set("n", "<F12>", require("dap").step_out)
vim.keymap.set("n", "<leader>b", require("dap").toggle_breakpoint)
vim.keymap.set("n", "<leader>dr", require("dap").repl.open)
vim.keymap.set("n", "<leader>W", ":noautocmd w<CR>", { desc = "Guardar sin autocmd" })

local dap = require("dap")

function DapPickConfig()
  local configs = dap.configurations[vim.bo.filetype]
  if not configs then
    print("No DAP configurations for filetype: " .. vim.bo.filetype)
    return
  end
  vim.ui.select(configs, {
    prompt = "Selecciona una configuración de debug:",
    format_item = function(item)
      return item.name
    end,
  }, function(choice)
    if choice then
      dap.run(choice)
    end
  end)
end

vim.keymap.set("n", "<leader>dc", DapPickConfig, { desc = "Seleccionar configuración DAP" })
