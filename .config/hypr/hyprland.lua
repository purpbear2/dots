-- PREPEND MODULE DIRECTORY TO LUA'S PACKAGE.PATH
local config_dir = os.getenv("HOME") .. "/.config/hypr/lua/"
package.path = config_dir .. "?.lua;" .. package.path

-- MY PROGRAMS
local menu = "fuzzel"
local terminal = "ghostty"

-- LAYOUT CONSTANTS
local inner_gap = 6
local outer_gap = 14
local side_gap = 968

-- LOAD MODULES
require("animations")
require("keybinds")({
  mainMod = mainMod,
  menu = menu,
  terminal = terminal,
})
require("rules")({
  outer_gap = outer_gap,
  side_gap = side_gap,
})

-- MONITORS
hl.monitor({
  output = "HDMI-A-1",
  mode = "3840x2160@60",
  position = "0x0",
  scale = "1",
})

-- AUTOSTART
hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP QT_WAYLAND_DISABLE_WINDOWDECORATION QT_STYLE_OVERRIDE XCURSOR_SIZE HYPRCURSOR_SIZE XCURSOR_THEME HYPRCURSOR_THEME")
  hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("mako")
  hl.exec_cmd("waybar")
end)

-- ENVIRONMENT VARIABLES
hl.env("QT_STYLE_OVERRIDE", "kvantum")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "XCursor-Pro-Dark-Hyprcursor")
hl.env("XCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "XCursor-Pro-Dark")

-- PERMISSIONS
hl.config({
  ecosystem = {
    enforce_permissions = true,
  },
})

hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/hyprlock", "screencopy", "allow")
hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "deny")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "deny")

-- GENERAL CONFIGURATION
hl.config({
  animations = {
    enabled = true,
  },
  cursor = {
    inactive_timeout = 3,
  },
  decoration = {
    active_opacity = 1.0,
    blur = {
      enabled = true,
      passes = 4,
      size = 5,
      vibrancy = 0.1696,
    },
    inactive_opacity = 1.0,
    rounding = 11,
    rounding_power = 2,
  },
  ecosystem = {
    enforce_permissions = true,
  },
  general = {
    allow_tearing = false,
    border_size = 2,
    col = {
      active_border = "rgba(bb9af7ee)",
      inactive_border = "rgba(00000000)",
    },
    gaps_in = inner_gap,
    gaps_out = outer_gap,
    layout = "master",
    resize_on_border = false,
  },
  input = {
    follow_mouse = 1,
    kb_layout = "us",
    kb_options = "caps:super",
    numlock_by_default = true,
    sensitivity = 0,
  },
  master = {
    mfact = 0.50,
    new_status = "master",
    orientation = "right",
  },
  misc = {
    force_default_wallpaper = -1,
  },
  render = {
    cm_auto_hdr = 0,
  },
  xwayland = {
    enabled = false,
  },
})
