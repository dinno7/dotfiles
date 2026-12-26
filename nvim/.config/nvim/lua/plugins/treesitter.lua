local parsers = {
  "go",
  "lua",
  "sql",
  "vim",
  "tsx",
  "css",
  "html",
  "rust",
  "bash",
  "zsh",
  "csv",
  "proto",
  "json",
  "toml",
  "yaml",
  "just",
  "tmux",
  "json5",
  "regex",
  "vimdoc",
  "markdown",
  "markdown_inline",
  "desktop",
  "devicetree",
  "gitcommit",
  "gitignore",
  "git_rebase",
  "git_config",
  "dockerfile",
  "typescript",
  "javascript",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  event = false,
  cmd = false,
  dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
  build = function()
    local treesitter = require "nvim-treesitter"
    assert(treesitter.install(parsers):wait(300000), "Tree-sitter parser installation failed")
    assert(treesitter.update():wait(300000), "Tree-sitter parser update failed")
  end,
  config = function()
    require "nvchad.configs.treesitter"
    require("nvim-treesitter").setup {}

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("DinnoTreesitter", { clear = true }),
      callback = function(event)
        local buf = event.buf
        if vim.bo[buf].buftype ~= "" then
          return
        end

        local lang = vim.treesitter.language.get_lang(event.match)
        local stat = vim.uv.fs_stat(vim.api.nvim_buf_get_name(buf))
        vim.b[buf].treesitter_large_file = event.match == "bigfile" or (stat and stat.size > 100 * 1024) or false

        if lang == "html" or vim.b[buf].treesitter_large_file then
          -- Built-in ftplugins can start highlighting later in the FileType event.
          vim.schedule(function()
            if vim.api.nvim_buf_is_loaded(buf) then
              vim.treesitter.stop(buf)
            end
          end)
          return
        end
        if not vim.treesitter.get_parser(buf, lang) then
          return
        end

        if not vim.b[buf].ts_highlight then
          vim.treesitter.start(buf, lang)
        end
        if lang == "markdown" then
          vim.bo[buf].syntax = "ON"
        end
        if vim.treesitter.query.get(lang, "indents") then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
