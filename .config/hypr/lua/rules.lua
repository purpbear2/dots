-- RULES MODULE
-- LAYER RULES
return function(opts)
  local outer_gap = opts.outer_gap
  local side_gap = opts.side_gap

-- Launcher
hl.layer_rule({
  match = { namespace = "^launcher$" },
  dim_around = true,
})

-- Notifications
hl.layer_rule({
  match = { namespace = "^notifications$" },
  blur = true,
  ignore_alpha = 0.0,
})

-- Waybar
hl.layer_rule({
  match = { namespace = "^waybar$" },
  blur = true,
  ignore_alpha = 0.0,
})

-- WINDOW RULES
-- Cmus
hl.window_rule({
  match = { class = "^org.example.cmus$" },
  float = true,
  move = "1520 550",
  opacity = "0.93",
  size = "800 400",
  workspace = "8",
})

-- Dialog windows
local function dialog_rule(match)
  hl.window_rule({
    match = match,
    float = true,
    center = true,
    size = "1080 720",
  })
end

-- XDG desktop portal dialogs
dialog_rule({
  class = [[^xdg-desktop-portal(-.*)?$]],
})

-- Firefox, GIMP, and GIMP format-plugin file dialogs
dialog_rule({
  class = [[^(firefox(-esr|-nightly)?|gimp.*|file-(jpeg|png|svg|webp|tiff|pdf))$]],
  title = [[(?i)^(export image.*|load svg.*|open (file|image).*|save.*|file upload.*)$]],
})

-- Galculator
hl.window_rule({
  match = { class = "^galculator$" },
  float = true,
  move = "1550 555",
  size = "740 340",
})

-- Ghostty
hl.window_rule({
  match = { class = "^com.mitchellh.ghostty$" },
  opacity = "0.93",
})

-- MPV
hl.window_rule({
  match = { class = "^mpv$" },
  center = true,
  float = true,
  size = "2160 1440",
})

-- Pavucontrol
hl.window_rule({
  match = { class = "^org.pulseaudio.pavucontrol$" },
  center = true,
  float = true,
  size = "720 480",
})

-- Picture-in-Picture
local pip_w, pip_h = 810, 540
hl.window_rule({
  match = { title = "^Picture-in-Picture$" },
  float = true,
  move = string.format(
    "(monitor_w-%d) (monitor_h-%d)",
    pip_w + outer_gap,
    pip_h + outer_gap
  ),
  pin = true,
  size = pip_w .. " " .. pip_h,
})

-- Special workspaces
hl.window_rule({
  match = { workspace = "special:magic" },
  opaque = true,
})

-- WORKSPACE RULES
-- Single windows on workspaces 1-5 and special workspaces are ~50% width and centered
hl.workspace_rule({
  workspace = "r[1-5] w[t1]",
  gaps_out = {
    left = side_gap,
    right = side_gap,
    top = outer_gap,
    bottom = outer_gap,
  },
})

hl.workspace_rule({
  workspace = "s[1] w[t1]",
  gaps_out = {
    left = side_gap,
    right = side_gap,
    top = outer_gap,
    bottom = outer_gap,
  },
})
end
