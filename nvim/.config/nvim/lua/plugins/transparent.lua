local theme = require("config.theme")

return {
  -- Top bar: clear the buffer-tab backgrounds
  {
    "xiyaowong/transparent.nvim",
    enabled = theme.transparent,
    lazy = false,
    config = function()
      require("transparent").setup({
        extra_groups = { "NormalFloat", "StatusLine", "TabLine", "TabLineFill" },
      })
      require("transparent").clear_prefix("BufferLine")
    end,
  },

  -- Bottom bar: make lualine's middle section see-through
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      if not theme.transparent then
        return
      end
      local lualine_theme = require("lualine.themes.auto")
      for _, mode in pairs(lualine_theme) do
        if type(mode) == "table" and mode.c then
          mode.c.bg = "NONE"
        end
      end
      opts.options = opts.options or {}
      opts.options.theme = lualine_theme
    end,
  },
}
