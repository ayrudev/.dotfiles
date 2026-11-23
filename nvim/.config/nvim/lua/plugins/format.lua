require("conform").setup({
  formatters_by_ft = {
    c = { "clang-format" },
    cpp = { "clang-format" },
    java = { "google-java-format" },
    python = { "ruff_format" },
    qml = { "qmlformat" },
    lua = { "stylua" },
  },
  formatters = {
    qmlformat = {
      command = "/usr/lib/qt6/bin/qmlformat", -- not on PATH
      prepend_args = { "--indent-width", "2" },
    },
    stylua = { prepend_args = { "--indent-type", "Spaces", "--indent-width", "2" } },
  },
  format_on_save = {
    timeout_ms = 2000, -- google-java-format has to start Java first
    lsp_format = "fallback", -- use the language server if there is no formatter
  },
})
