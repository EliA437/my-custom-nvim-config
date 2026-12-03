-- Start screen: the ASCII field animation plays as real pixels (kitty graphics protocol)
-- underneath the transparent LazyVim dashboard, filling the whole window. It stops and is
-- removed as soon as you leave the dashboard.
-- Frames: ~/.config/nvim/dashboard-art/frames/*.png (30 fps, 1080x1060).

local ENABLED = false -- set to true to bring the animated background back

local DIR = vim.fn.stdpath("config") .. "/dashboard-art/frames"
local IMG_W, IMG_H = 1080, 1060
local FPS = 30
local ID, PID = 4242, 1

-- Optional personal banner: put ASCII art in ~/.config/nvim/dashboard-header.txt (untracked,
-- see .gitignore). If the file is missing, LazyVim's default header is used.
local header
do
  local f = io.open(vim.fn.stdpath("config") .. "/dashboard-header.txt")
  if f then
    header = f:read("*a")
    f:close()
  end
end

local frames, timer, idx, geo = {}, nil, 1, nil

local function send(seq)
  if vim.env.TMUX then
    seq = "\27Ptmux;" .. (seq:gsub("\27", "\27\27")) .. "\27\\"
  end
  if vim.api.nvim_ui_send then
    vim.api.nvim_ui_send(seq)
  else
    io.stdout:write(seq)
  end
end

-- where the window sits on the real screen, its size in pixels, and which part of the frame to show
local function measure()
  local top, left, cw, ch = 0, 0, 8, 16
  if vim.env.TMUX then
    local out = vim.fn.system({ "tmux", "display", "-p", "-t", vim.env.TMUX_PANE or "",
      "#{pane_top} #{pane_left} #{client_cell_width} #{client_cell_height}" })
    local t = vim.split(vim.trim(out), " ")
    top, left = tonumber(t[1]) or 0, tonumber(t[2]) or 0
    cw, ch = tonumber(t[3]) or cw, tonumber(t[4]) or ch
  else
    local ok, s = pcall(function() return Snacks.image.terminal.size() end)
    if ok and s and s.cell_width then cw, ch = s.cell_width, s.cell_height end
  end
  local cols, rows = vim.o.columns, vim.o.lines
  -- cover: crop the frame to the window's shape instead of stretching it
  local aspect = (cols * cw) / (rows * ch)
  local x, y, w, h = 0, 0, IMG_W, IMG_H
  if aspect > IMG_W / IMG_H then
    h = math.floor(IMG_W / aspect)
    y = math.floor((IMG_H - h) / 2)
  else
    w = math.floor(IMG_H * aspect)
    x = math.floor((IMG_W - w) / 2)
  end
  geo = { top = top, left = left, cols = cols, rows = rows, x = x, y = y, w = w, h = h }
end

local function draw()
  local g, path = geo, frames[idx]
  idx = idx % #frames + 1
  send(("\0277\27[%d;%dH\27_Ga=T,f=100,t=f,i=%d,p=%d,q=2,C=1,z=-1,c=%d,r=%d,x=%d,y=%d,w=%d,h=%d;%s\27\\\0278"):format(
    g.top + 1, g.left + 1, ID, PID, g.cols, g.rows, g.x, g.y, g.w, g.h, vim.base64.encode(path)))
end

local function stop()
  if timer then
    timer:stop()
    timer:close()
    timer = nil
    send(("\27_Ga=d,d=I,i=%d,q=2\27\\"):format(ID))
  end
end

local function start(buf)
  if not ENABLED or timer or not (vim.env.KITTY_WINDOW_ID or vim.env.TERM == "xterm-kitty" or vim.env.TMUX) then
    return
  end
  frames = vim.fn.glob(DIR .. "/*.png", false, true)
  if #frames == 0 then return end
  if vim.env.TMUX then
    -- let kitty's image commands through tmux, for this pane only
    vim.fn.system({ "tmux", "set", "-p", "-t", vim.env.TMUX_PANE or "", "allow-passthrough", "all" })
  end
  measure()
  timer = vim.uv.new_timer()
  timer:start(0, math.floor(1000 / FPS), vim.schedule_wrap(function()
    if timer then draw() end
  end))
  vim.api.nvim_create_autocmd({ "BufWipeout", "BufHidden", "BufLeave" }, { buffer = buf, once = true, callback = stop })
  vim.api.nvim_create_autocmd("VimLeavePre", { once = true, callback = stop })
  vim.api.nvim_create_autocmd("VimResized", {
    callback = function()
      if not timer then return true end
      measure()
    end,
  })
end

return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = { header = header },
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      },
    },
  },
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "SnacksDashboardOpened",
      callback = function()
        vim.schedule(function()
          for _, b in ipairs(vim.api.nvim_list_bufs()) do
            if vim.bo[b].filetype == "snacks_dashboard" then
              -- the art only shows through where the dashboard has no background colour
              vim.api.nvim_set_hl(0, "SnacksDashboardNormal", { bg = "NONE" })
              return start(b)
            end
          end
        end)
      end,
    })
  end,
}
