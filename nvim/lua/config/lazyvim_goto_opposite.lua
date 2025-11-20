-- Alterna la ventana opuesta al buscar definiciones/referencias con LSP
local function goto_in_opposite_window(lsp_func)
  local wins = vim.api.nvim_list_wins()
  local curr_win = vim.api.nvim_get_current_win()

  if #wins == 2 then
    -- Si hay dos ventanas, busca la opuesta
    local target_win = (wins[1] == curr_win) and wins[2] or wins[1]
    vim.api.nvim_set_current_win(target_win)
    lsp_func()
    vim.api.nvim_set_current_win(curr_win) -- Opcional: regresa al buffer original
  else
    -- Si solo hay una ventana, usa la actual
    lsp_func()
  end
end

-- Mapea gd (Go to definition) y gr (Go to references) para usar la función
vim.keymap.set("n", "gd", function()
  goto_in_opposite_window(vim.lsp.buf.definition)
end, { desc = "Go to definition in opposite window" })

vim.keymap.set("n", "gr", function()
  goto_in_opposite_window(vim.lsp.buf.references)
end, { desc = "Go to references in opposite window" })
