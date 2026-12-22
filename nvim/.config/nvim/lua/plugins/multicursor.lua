return {
  "jake-stewart/multicursor.nvim",
  -- NOTE: lazy-loaded on first `require("multicursor-nvim")` (see the keymaps in mappings.lua)
  branch = "1.0",
  config = function()
    local mc = require "multicursor-nvim"
    mc.setup()

    -- Mappings defined in a keymap layer only apply when there are
    -- multiple cursors. This lets you have overlapping mappings.
    mc.addKeymapLayer(function(layerSet)
      -- Use native text objects so multicursor can replay both keys.
      layerSet({ "x", "o" }, "i", "i")
      layerSet({ "x", "o" }, "a", "a")

      -- Select a different cursor as the main one.
      layerSet({ "n", "x" }, "<C-j>", mc.prevCursor)
      layerSet({ "n", "x" }, "<C-k>", mc.nextCursor)

      -- Delete the main cursor.
      layerSet({ "n", "x" }, "q", mc.deleteCursor)

      -- Enable and clear cursors using escape.
      layerSet("n", "<esc>", function()
        if not mc.cursorsEnabled() then
          mc.enableCursors()
        else
          mc.clearCursors()
        end
      end)
    end)

    -- Customize how cursors look.
    local hl = vim.api.nvim_set_hl
    hl(0, "MultiCursorCursor", { reverse = true })
    hl(0, "MultiCursorVisual", { link = "Visual" })
    hl(0, "MultiCursorSign", { link = "SignColumn" })
    hl(0, "MultiCursorMatchPreview", { link = "Search" })
    hl(0, "MultiCursorDisabledCursor", { reverse = true })
    hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
    hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
  end,
}
