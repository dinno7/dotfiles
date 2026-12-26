return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      ["<C-j>"] = { "select_next", "snippet_forward", "fallback" },
      ["<C-k>"] = { "select_prev", "snippet_backward", "fallback" },
      ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
    },
  },
}
