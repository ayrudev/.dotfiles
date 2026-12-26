-- everything that isn't here has a default, see /usr/share/swayimg/example.lua

local modes = { swayimg.viewer, swayimg.gallery }

swayimg.decoration = false -- no title bar
swayimg.imagelist.adjacent = true -- the rest of the folder too, not only the picture I opened

swayimg.text.visible = false -- t shows it
swayimg.text.font = "Fira Code"
swayimg.text.size = 13
swayimg.text.timeout = 0 -- stays until t again

-- Colors, made by matugen. It sends USR1 for a new wallpaper, so open windows change too.
local function load_colors()
  local ok, colors = pcall(dofile, os.getenv("HOME") .. "/.config/swayimg/colors.lua")
  if not ok then
    return -- no wallpaper picked yet
  end

  swayimg.text.color = colors.text
  swayimg.text.shadow = 0x00000000
  swayimg.text.background = colors.background

  swayimg.viewer.set_window_background(colors.background)
  swayimg.viewer.set_image_chessboard(10, colors.background, colors.surface) -- behind transparent ones
  swayimg.viewer.mark_color = colors.accent

  swayimg.gallery.window_color = colors.background
  swayimg.gallery.unselected_color = colors.surface
  swayimg.gallery.selected_color = colors.surface
  swayimg.gallery.border_color = colors.accent
end

load_colors()

for _, mode in ipairs(modes) do
  mode.on_signal("USR1", load_colors)
  mode.on_key("q", function()
    swayimg.exit()
  end)
end

-- the arrows move the picture by default
swayimg.viewer.on_key("Left", function()
  swayimg.viewer.open("prev")
end)
swayimg.viewer.on_key("Right", function()
  swayimg.viewer.open("next")
end)

swayimg.gallery.thumb_size = 360
swayimg.gallery.padding_size = 16
swayimg.gallery.border_size = 2
swayimg.gallery.selected_scale = 1.05
