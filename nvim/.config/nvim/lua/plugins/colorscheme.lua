return {
  {
    "gmr458/vscode_modern_theme.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("vscode_modern").setup({
        cursorline = true,
        transparent_background = false, -- set true if you want kitty's blur to show through
        nvim_tree_darker = true,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "vscode_modern" },
  },
}
