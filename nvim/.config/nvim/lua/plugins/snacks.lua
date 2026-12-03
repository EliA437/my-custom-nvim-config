return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = { hidden = true, ignored = false },
          files = { hidden = true },
        },
      },
    },
    init = function()
      local function set_hl()
        vim.api.nvim_set_hl(0, "SnacksPickerPathHidden", { fg = "#b0b5ba" })
        vim.api.nvim_set_hl(0, "SnacksPickerPathIgnored", { fg = "#8a8f94" })
      end
      set_hl()
      vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl })
    end,
  },
}
