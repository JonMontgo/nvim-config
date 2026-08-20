return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    require("mason").setup()

    require("mason-lspconfig").setup({
      ensure_installed = {
        "pyright",
        "ruff",
        "lua_ls",
        "angularls",
        "denols",
        "gopls",
        "golangci_lint_ls",
        "tailwindcss",
        "emmet_ls",
        "cssls",
        "ts_ls",
        "eslint", -- It won't shutup... I don't know why
        "biome",
        "html",
        "jsonls",
        "terraformls",
        "clangd"
      },
    })

    require("mason-tool-installer").setup({
      ensure_installed = {
        "prettier",
        "stylua",    -- lua formatter
        "remark-language-server",
        "markdownlint",
        "golangci-lint",
        "clang-format",
      },
    })
  end,
}
