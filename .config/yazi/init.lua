-- Set yatline tokyo night theme
local tokyo_night_theme = require("yatline-tokyo-night"):setup("night") -- or moon/storm/day

require("yatline"):setup({
  theme = tokyo_night_theme,
})

-- Set linemode to size and modified date
function Linemode:size_and_mtime()
  local time = math.floor(self._file.cha.mtime or 0)
  if time == 0 then
    time = ""
  elseif os.date("%Y", time) == os.date("%Y") then
    time = os.date("%b %d %H:%M", time)
  else
    time = os.date("%b %d  %Y", time)
  end

  local size = self._file:size()
  return string.format("%s %s", size and ya.readable_size(size) or "-", time)
end
