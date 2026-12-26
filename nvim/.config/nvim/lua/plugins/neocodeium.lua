return {
  "monkoose/neocodeium",
  event = "InsertEnter",
  cmd = "NeoCodeium",
  config = function()
    local neocodeium = require "neocodeium"
    local function blink_visible()
      local blink = package.loaded["blink.cmp"]
      return blink and blink.is_menu_visible()
    end

    -- NeoCodeium Configuration
    neocodeium.setup {
      -- If `false`, then would not start windsurf server (disabled state)
      -- You can manually enable it at runtime with `:NeoCodeium enable`
      enabled = true,
      -- Path to a custom windsurf server binary (you can download one from:
      -- https://github.com/Exafunction/codeium/releases)
      bin = nil,
      -- When set to `true`, autosuggestions are disabled.
      -- Use `require'neodecodeium'.cycle_or_complete()` to show suggestions manually
      manual = false,
      -- Information about the API server to use
      server = {
        -- API URL to use (for Enterprise mode)
        api_url = nil,
        -- Portal URL to use (for registering a user and downloading the binary)
        portal_url = nil,
      },
      -- Set to `false` to disable showing the number of suggestions label in the line number column
      show_label = true,
      -- Set to `true` to enable suggestions debounce
      debounce = true,
      -- Maximum number of lines parsed from loaded buffers (current buffer always fully parsed)
      -- Set to `0` to disable parsing non-current buffers (may lower suggestion quality)
      -- Set it to `-1` to parse all lines
      max_lines = 10000,
      -- Set to `true` to disable some non-important messages, like "NeoCodeium: server started..."
      silent = false,
      -- Set to `false` to enable suggestions in special buftypes, like `nofile` etc.
      disable_in_special_buftypes = true,
      -- Sets default log level. One of "trace", "debug", "info", "warn", "error"
      log_level = "warn",
      -- Set `enabled` to `true` to enable single line mode.
      -- In this mode, multi-line suggestions would collapse into a single line and only
      -- shows full lines when on the end of the suggested (accepted) line.
      -- So it is less distracting and works better with other completion plugins.
      single_line = {
        enabled = true,
        label = "...", -- Label indicating that there is multi-line suggestion.
      },
      -- Set to a function that returns `true` if a buffer should be enabled
      -- and `false` if the buffer should be disabled
      -- You can still enable disabled by this option buffer with `:NeoCodeium enable_buffer`
      filter = function(bufnr)
        local name = vim.fs.basename(vim.api.nvim_buf_get_name(bufnr)) or ""
        if name == ".env" or vim.startswith(name, ".env.") or vim.endswith(name, ".env") then
          return false
        end
        return not vim.b[bufnr].treesitter_large_file and not blink_visible()
      end,
      -- Set to `false` to disable suggestions in buffers with specific filetypes
      -- You can still enable disabled by this option buffer with `:NeoCodeium enable_buffer`
      filetypes = {
        help = false,
        gitcommit = true,
        gitrebase = false,
        ["."] = false,
      },
      -- List of directories and files to detect workspace root directory for Windsurf Chat
      root_dir = { ".bzr", ".git", ".hg", ".svn", "_FOSSIL_", "package.json" },
    }

    vim.api.nvim_create_autocmd("User", {
      pattern = { "BlinkCmpMenuOpen", "NeoCodeiumCompletionDisplayed" },
      callback = function()
        if blink_visible() then
          neocodeium.clear()
        end
      end,
    })

    vim.keymap.set("i", "<A-enter>", function()
      neocodeium.accept()
    end)
    vim.keymap.set("i", "<A-a>", function()
      neocodeium.accept_line()
    end)
    vim.keymap.set("i", "<A-w>", function()
      neocodeium.accept_word()
    end)
    vim.keymap.set("i", "<A-R>", function()
      neocodeium.cycle_or_complete()
    end)
    vim.keymap.set("i", "<A-r>", function()
      neocodeium.cycle_or_complete(-1)
    end)
    vim.keymap.set("i", "<A-c>", function()
      neocodeium.clear()
    end)
  end,
}
