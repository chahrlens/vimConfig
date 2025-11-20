return {
  "nvimtools/none-ls.nvim",
  event = "LazyFile",
  dependencies = { "mason.nvim" },
  init = function()
    LazyVim.on_very_lazy(function()
      LazyVim.format.register({
        name = "none-ls.nvim",
        priority = 200,
        primary = true,
        format = function(buf)
          local filetype = vim.bo[buf].filetype
          if
            filetype == "javascript"
            or filetype == "typescript"
            or filetype == "javascriptreact"
            or filetype == "typescriptreact"
          then
            return LazyVim.lsp.format({
              bufnr = buf,
              filter = function(client)
                return client.name == "null-ls"
              end,
            })
          end
          return nil -- Deja que los formateadores predeterminados manejen otros tipos de archivo
        end,
        sources = function(buf)
          local filetype = vim.bo[buf].filetype
          if
            filetype == "javascript"
            or filetype == "typescript"
            or filetype == "javascriptreact"
            or filetype == "typescriptreact"
          then
            local ret = require("null-ls.sources").get_available(filetype, "NULL_LS_FORMATTING") or {}
            return vim.tbl_map(function(source)
              return source.name
            end, ret)
          end
          return {}
        end,
      })
    end)
  end,
  opts = function(_, opts)
    local nls = require("null-ls")
    opts.root_dir = opts.root_dir
      or require("null-ls.utils").root_pattern(".null-ls-root", ".neoconf.json", "Makefile", ".git")
    opts.sources = vim.list_extend(opts.sources or {}, {
      nls.builtins.formatting.prettier, -- Formateador para JavaScript
    })
  end,
}
