return {
  {
    "nvim-flutter/flutter-tools.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim", -- опционально: красивые меню выбора устройств
    },
    config = function()
      require("flutter-tools").setup({
        flutter_path = vim.fn.expand("~/flutter/bin/flutter"),
        widget_guides = {
          enabled = true, -- вертикальные линии вложенности виджетов
        },
        closing_tags = {
          highlight = "Comment",
          prefix = "// ",
          enabled = true, -- подсказки вида `// Scaffold`, `// Center` в конце скобок
        },
        lsp = {
          color = {
            enabled = true, -- подсветка цветов (Colors.red, Color(0xFF...))
          },
          settings = {
            showTodos = true,
            completeFunctionCalls = true,
            enableSnippets = true,
          },
        },
      })
    end,
  },
}
