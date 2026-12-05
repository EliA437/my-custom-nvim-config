-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local pad_buf, pad_win

local function bottom_pad()
  if pad_win and vim.api.nvim_win_is_valid(pad_win) then
    vim.api.nvim_win_close(pad_win, true)
  end
  if not (pad_buf and vim.api.nvim_buf_is_valid(pad_buf)) then
    pad_buf = vim.api.nvim_create_buf(false, true)
  end
  pad_win = vim.api.nvim_open_win(pad_buf, false, {
    relative = "editor",
    row = vim.o.lines - vim.o.cmdheight - 2, -- row just above the status bar
    col = 0,
    width = vim.o.columns,
    height = 1,
    focusable = false,
    style = "minimal",
    zindex = 1,
    noautocmd = true,
  })
  vim.wo[pad_win].winhighlight = "Normal:Normal"
end

vim.api.nvim_create_autocmd({ "VimEnter", "VimResized" }, { callback = bottom_pad })

-- Reload files changed outside Neovim (e.g. by Claude Code)
vim.o.autoread = true

local timer = vim.uv.new_timer()
timer:start(1000, 1000, vim.schedule_wrap(function()
  -- skip while typing a : command
  if vim.fn.mode() ~= "c" then
    vim.cmd("silent! checktime")
  end
end))

vim.api.nvim_create_autocmd("FileChangedShellPost", {
  callback = function()
    vim.notify("File reloaded from disk", vim.log.levels.INFO)
  end,
})
