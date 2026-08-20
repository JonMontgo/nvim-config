return {
  'stevearc/conform.nvim',
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      markdown = {"markdownlint"},
      c = { "clang-format" },
      cpp = { "clang-format" },
    }
  }
}
