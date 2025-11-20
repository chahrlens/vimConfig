return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",
    "nvim-neotest/nvim-nio",
    "theHamsta/nvim-dap-virtual-text",
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup()
    require("nvim-dap-virtual-text").setup({})

    -- DAP Adapter para Flutter (usando FVM)
    dap.adapters.flutter = {
      type = "executable",
      command = vim.fn.getcwd() .. "/.fvm/flutter/bin/flutter",
      args = { "debug_adapter" },
      options = { detached = false },
    }

    -- Configuraciones para Flutter (Web, Windows, Linux, Android/iOS)
    dap.configurations.dart = {
      {
        type = "flutter",
        request = "launch",
        name = "Flutter (Android/iOS)",
        program = "${workspaceFolder}/lib/main.dart",
        cwd = "${workspaceFolder}",
        -- toolArgs vacío para que el usuario elija el dispositivo
      },
      {
        type = "flutter",
        request = "launch",
        name = "Flutter Web (Chrome)",
        program = "${workspaceFolder}/lib/main.dart",
        cwd = "${workspaceFolder}",
        toolArgs = { "-d", "chrome" },
      },
      {
        type = "flutter",
        request = "launch",
        name = "Flutter (Windows)",
        program = "${workspaceFolder}/lib/main.dart",
        cwd = "${workspaceFolder}",
        toolArgs = { "-d", "windows" },
      },
      {
        type = "flutter",
        request = "launch",
        name = "Flutter (Linux)",
        program = "${workspaceFolder}/lib/main.dart",
        cwd = "${workspaceFolder}",
        toolArgs = { "-d", "linux" },
      },
    }

    -- Abrir/cerrar DAP UI automáticamente
    dap.listeners.before.attach.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.launch.dapui_config = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated.dapui_config = function()
      dapui.close()
    end
    dap.listeners.before.event_exited.dapui_config = function()
      dapui.close()
    end

    -- Atajos de teclado útiles
    vim.keymap.set("n", "<Leader>dt", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
    vim.keymap.set("n", "<Leader>dc", dap.continue, { desc = "Continuar/Start debugging" })
    vim.keymap.set("n", "<Leader>dr", dap.repl.open, { desc = "Abrir REPL" })
    vim.keymap.set("n", "<Leader>dl", dap.run_last, { desc = "Run last debug" })
    vim.keymap.set("n", "<Leader>dq", function()
      dap.terminate()
      dapui.close()
    end, { desc = "Detener depuración" })
  end,
}
