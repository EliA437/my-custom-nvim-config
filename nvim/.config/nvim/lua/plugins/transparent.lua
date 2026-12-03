return {
  -- Top bar: clear the buffer-tab backgrounds
  {
    "xiyaowong/transparent.nvim",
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
      local theme = require("lualine.themes.auto")
      for _, mode in pairs(theme) do
        if type(mode) == "table" and mode.c then
          mode.c.bg = "NONE"
        end
      end
      opts.options = opts.options or {}
      opts.options.theme = theme
    end,
  },
}
