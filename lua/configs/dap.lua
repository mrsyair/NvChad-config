local dap = require "dap"

dap.adapters.python = {
  type = "executable",
  command = "python",
  args = { "-m", "debugpy.adapter" },
}

dap.configurations.python = {
  {
    type = "python",
    request = "launch",
    name = "launch file",
    program = "${file}",
    pythonPaht = function()
      return "python"
    end,
  },
}
