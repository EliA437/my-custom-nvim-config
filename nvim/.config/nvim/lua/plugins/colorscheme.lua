local theme = require("config.theme")

return {
  {
    "gmr458/vscode_modern_theme.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("vscode_modern").setup({
        cursorline = true,
        transparent_background = false, -- set true if you want kitty's blur to show through
        nvim_tree_darker = theme.transparent,
        -- grass: one plain VS Code Dark Modern grey everywhere
        custom_dark_background = not theme.transparent and "#1f1f1f" or nil,
        custom_statusline_dark_background = not theme.transparent and "#1f1f1f" or nil,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "vscode_modern" },
  },
}
