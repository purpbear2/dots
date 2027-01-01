-- KEYBINDS MODULE
-- Accepts opts table with mainMod, menu, and terminal
return function(opts)
  local mainMod = opts.mainMod
  local menu = opts.menu
  local terminal = opts.terminal

  -- HELPER FUNCTIONS
  -- Cycle workspaces 1–10; return to 1 when all are empty
  local function cycle_workspaces()
    local has_windows = false

    for i = 1, 10 do
      local workspace = hl.get_workspace(i)

      if workspace and workspace.windows > 0 then
        has_windows = true
        break
      end
    end

    if not has_windows then
      hl.dispatch(hl.dsp.focus({ workspace = 1 }))
    else
      hl.dispatch(hl.dsp.focus({ workspace = "e+1" }))
    end
  end

  -- Minimize/restore a single window
  local function toggle_minimize()
    local minimized = hl.get_workspace("special:minimized")
    local hidden = minimized and hl.get_windows({ workspace = minimized })[1]
  
    if hidden then
      local target = hl.get_active_workspace()
      if target then
        hl.dispatch(hl.dsp.window.move({ workspace = target, window = hidden }))
      end
      return
    end
  
    local window = hl.get_active_window()
    if window then
      hl.dispatch(hl.dsp.window.move({
        workspace = "special:minimized",
        window = window,
        follow = false,
      }))
    end
  end

  -- Switch focus between tiled and floating windows
  local function switch_focus_tiled_floating()
    local active = hl.get_active_window()
    if not active then
      return
    end

    local target
    for _, w in ipairs(hl.get_windows({
      workspace = active.workspace,
      floating = not active.floating,
    })) do
      if not w.hidden and (not target or w.focus_history_id < target.focus_history_id) then
        target = w
      end
    end

    if not target then
      return
    end

    hl.dispatch(hl.dsp.focus({ window = target }))
    if target.floating then
      hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
    end
  end

  -- BINDS
  local mainMod = "SUPER"

  -- Helper to handle standard bindings and optional flags
  local function bind_list(list)
    for _, b in ipairs(list) do
      local key, action, opts = b[1], b[2], b[3]
      local combo = mainMod .. "+" .. key
      if opts then
        hl.bind(combo, action, opts)
      else
        hl.bind(combo, action)
      end
    end
  end

  -- Helper to shorten shell commands
  local function cmd(command)
    return hl.dsp.exec_cmd(command)
  end

  -- Standard, layout, mouse, navigation, and media binds
  local binds = {
    -- Power/session
    { "SHIFT+e", cmd("$HOME/.local/bin/confirm-logout") },
    { "SHIFT+l", cmd("hyprlock") },
    { "SHIFT+p", cmd("$HOME/.local/bin/confirm-shutdown") },

    -- Appication launchers and window actions
    { "b", cmd(terminal .. " -e btop") },
    { "c", cmd("meld") },
    { "e", cmd("env LAUNCH_YAZI=1 " .. terminal .. " -e zsh -i") },
    { "f", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }) },
    { "g", cmd("gimp -s") },
    { "h", toggle_minimize },
    { "i", cmd(terminal .. " --class=org.example.cmus -e cmus") },
    { "l", cmd("$HOME/.local/bin/qwen-gui") },
    { "m", cmd(menu) },
    { "n", cmd(terminal .. " -e nvim $HOME/Documents/linuxnotes") },
    { "q", hl.dsp.window.close() },
    { "s", cmd(terminal .. " -e zsh -i -c s") },
    { "t", hl.dsp.window.float({ action = "toggle" }) },
    { "u", cmd("brave-origin") },
    { "v", cmd(terminal .. " -e nvim") },
    { "x", cmd([[zsh -c 'print -N $HOME/Pictures/202*/*.(jpg|jpeg|png)(N) | shuf -z | xargs -0 imv -f -t 3']]) },
    { "y", cmd("bubblejail run firefox") },
    { "backslash", cmd("galculator") },
    { "bracketleft", hl.dsp.window.move({ workspace = "special:magic" }) },
    { "bracketright", hl.dsp.workspace.toggle_special("magic") },
    { "return", cmd(terminal) },
    { "space", switch_focus_tiled_floating },
    { "tab", cycle_workspaces },

    -- Switch focus, swap, and resize master
    { "j", hl.dsp.layout("cycleprev") },
    { "SHIFT+j", hl.dsp.layout("swapwithmaster") },
    { "equal", hl.dsp.layout("mfact +0.05") },
    { "minus", hl.dsp.layout("mfact -0.05") },

    -- Resize/drag windows with mouse
    { "mouse:272", hl.dsp.window.drag(), { mouse = true } },
    { "mouse:273", hl.dsp.window.resize(), { mouse = true } },

    -- Workspace navigation
    { "down", hl.dsp.focus({ workspace = "e+1" }) },
    { "up", hl.dsp.focus({ workspace = "e-1" }) },

    -- Screenshots
    { "F1", cmd("$HOME/.local/bin/screenshot") },
    { "F2", cmd("$HOME/.local/bin/screenshot --region") },

    -- Media playback
    { "F7", cmd("playerctl previous"), { locked = true } },
    { "F8", cmd("playerctl play-pause"), { locked = true } },
    { "F9", cmd("playerctl next"), { locked = true } },

    -- Volume
    { "F10", cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true } },
    { "F11", cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 3%-"), { locked = true, repeating = true } },
    { "F12", cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 3%+"), { locked = true, repeating = true } },
  }

  bind_list(binds)

  -- Switch and move workspaces (1-10)
  for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. "+" .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. "+SHIFT+" .. key, hl.dsp.window.move({ workspace = i }))
  end
end
