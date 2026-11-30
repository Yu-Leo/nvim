local options = {
  format_on_save = function()
    if vim.g.disable_autoformat then
      return
    end

    return {}
  end,
  formatters_by_ft = {
    lua = { "stylua", lsp_format = "fallback" },
    -- go = { "goimports", "golines", "gofumpt", lsp_format = "never" },
    go = { "goimports", "gofmt", lsp_format = "never" },
    json = { "jq" },
    yaml = { "prettier" },
    php = { lsp_format = "prefer" },
    toml = { "taplo" },
  },
  default_format_opts = {
    lsp_format = "prefer", -- format using only lsp by default
  },
}

return options
