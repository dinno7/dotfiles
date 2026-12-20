-- NvChad installs buffer-local mappings in LspAttach; use the global Lspsaga mappings instead.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("DinnoLspMappings", { clear = true }),
  callback = function(event)
    for _, key in ipairs { "<leader>ra", "gd", "gD" } do
      pcall(vim.keymap.del, "n", key, { buffer = event.buf })
    end
  end,
})

-- INFO: Server options
local tsserverOptions = require "configs.lspservers.tsserver"
local goplsOptions = require "configs.lspservers.gopls"
local cspellOptions = require "configs.lspservers.cspell"
-- local rustAnalyzerOptions = require "configs.lspservers.rustanalyzer"
local basedpyrightOptions = require "configs.lspservers.basedpyright"

local x = vim.diagnostic.severity
vim.diagnostic.config {
  virtual_text = {
    prefix = "",
    severity = { min = x.WARN },
  },
  signs = { text = { [x.ERROR] = "󰅙", [x.WARN] = "", [x.INFO] = "󰋼", [x.HINT] = "󰌵" } },
  underline = true,
  float = { border = "single" },
}

-- INFO: LSP servers
local servers = {
  ts_ls = tsserverOptions,
  gopls = goplsOptions,
  cspell_lsp = cspellOptions,
  -- rust_analyzer = rustAnalyzerOptions, --> It will configur with `rustaceanvim`
  html = {},
  cssls = {},
  jsonls = {},
  bashls = {},
  dockerls = {},
  buf_ls = {
    -- Command and arguments to start the server.
    cmd = { "buf", "lsp", "serve" },
    -- Filetypes to automatically attach to.
    filetypes = { "proto", "buf-config" },
    -- Set the workspace for the LSP to the directory of the first matching file.
    root_markers = { "buf.yaml", ".git" },
  },
  emmet_ls = {
    filetypes = { "html", "typescriptreact", "javascriptreact", "css", "vue", "sass", "scss", "less", "svelte" },
  },
  yamlls = {
    filetypes = {
      "yaml",
      "yml",
    },
  },
  eslint = {},
  vue_ls = {}, --> vue-lsp
  -- vuels = {}, --> vetur
  biome = {},
  just = {}, -- Just lsp(justfile)
  taplo = {}, -- Toml files
  tailwindcss = {},
  basedpyright = basedpyrightOptions,
  docker_compose_language_service = {
    filetypes = { "yml.compose", "yml.docker-compose", "yaml.compose", "yaml.docker-compose" },
  },
}

-- require("lspconfig").postgres_lsp.setup {
--   cmd = { "postgres-language-server", "lsp-proxy" },
-- }
-- INFO: Initiate all defined servers
for name, opts in pairs(servers) do
  vim.lsp.config(name, opts)
  vim.lsp.enable(name)
end
