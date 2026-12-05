-- Active theme name, written by the `theme` shell command.
local ok, lines = pcall(vim.fn.readfile, vim.fn.expand("~/.config/dotfiles-theme"))
local name = (ok and lines[1] and vim.trim(lines[1])) or "glass-grass"
if name == "" then
  name = "glass-grass"
end

return {
  name = name,
  -- glass-grass lets kitty's blur show through; grass is solid grey
  transparent = name ~= "grass",
}
