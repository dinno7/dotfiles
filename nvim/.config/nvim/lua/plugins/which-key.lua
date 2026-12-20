return {
  "folke/which-key.nvim",
  opts = {
    -- Automatic visual-mode triggers intercept motions before multicursor can replay them.
    triggers = {
      { "<auto>", mode = "nso" },
      { "<leader>", mode = "x" },
    },
  },
}
