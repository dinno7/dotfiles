return {
  "kevinhwang91/nvim-ufo",
  dependencies = {
    "kevinhwang91/promise-async",
  },
  opts = require "configs.ufo",
  event = { "BufReadPost", "BufNewFile" },
}
