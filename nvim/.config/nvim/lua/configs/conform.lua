local options = {
  formatters_by_ft = {
    -- Use the "_" filetype to run formatters on filetypes that don't have other formatters configured.
    ["_"] = { "trim_whitespace" },
    javascript = { "prettierd" },
    typescript = { "prettierd" },
    javascriptreact = { "prettierd" },
    typescriptreact = { "prettierd" },
    css = { "prettierd" },
    html = { "prettierd" },
    json = { "prettierd" },
    yaml = { "prettierd" },
    markdown = { "prettierd" },
    graphql = { "prettierd" },
    rust = { "rustfmt" },
    lua = { "stylua" },
    sh = { "shfmt" },
    zsh = { "shfmt" },
    sql = { "pg_format" },
    go = {
      "golangci-lint",
      "golines",
      "goimports",
      "gofumpt",
    },
    toml = {
      "taplo",
    },
    python = {
      -- To fix auto-fixable lint errors.
      "ruff_fix",
      -- Organize imports before the final formatting pass.
      "ruff_organize_imports",
      "ruff_format",
    },
  },
  formatters = {
    pg_format = {
      prepend_args = { "--function-case", "2" },
    },
    rustfmt = {
      options = { default_edition = "2024" },
    },
  },
  format_after_save = {
    -- lsp_format = "fallback",
    timeout_ms = 500,
  },
}

return options
