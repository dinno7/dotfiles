return {
  "hrsh7th/nvim-cmp",
  opts = function()
    local conf = require "nvchad.configs.cmp"
    local cmp = require "cmp"

    -- cmp.event:on("menu_opened", function()
    --   require("neocodeium").clear()
    -- end)

    conf.completion = vim.tbl_deep_extend("force", conf.completion, {
      autocomplete = { cmp.TriggerEvent.TextChanged },
    })

    conf.mapping = vim.tbl_deep_extend("force", conf.mapping, {
      ["<C-j>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif require("luasnip").expand_or_jumpable() then
          require("luasnip").expand_or_jump()
        else
          fallback()
        end
      end, { "i", "s" }),
      ["<C-k>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        elseif require("luasnip").jumpable(-1) then
          require("luasnip").jump(-1)
        else
          fallback()
        end
      end, { "i", "s" }),

      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.confirm { behavior = cmp.ConfirmBehavior.Insert, select = true }
        elseif require("luasnip").expand_or_jumpable() then
          require("luasnip").expand_or_jump()
        else
          fallback()
        end
      end, { "i", "s" }),
    })
    return conf
  end,
}
