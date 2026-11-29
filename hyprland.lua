-- AeroSlate: a machined specular rim and vibrant multi-pass frosted
-- glass behind every shell surface, bar, OSD, notification, and plugin popup.
local active_border_color = {
  colors = { "rgba(ffffffd8)", "rgba(ffffff2a)", "rgba(ffffff1c)", "rgba(ffffff80)" },
  angle = 135,
}
local inactive_border_color = "rgba(ffffff1e)"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    rounding = 16,
    rounding_power = 3,
    blur = {
      enabled = true,
      size = 10,
      passes = 3,
      new_optimizations = true,
      xray = false,
      -- Lift & saturate refracted desktop colors like smoked crystal glass.
      contrast = 1.08,
      brightness = 0.80,
      vibrancy = 0.58,
      vibrancy_darkness = 0.28,
      noise = 0.012,
      popups = true,
      popups_ignorealpha = 0.24,
      special = true,
    },
  },
})

-- Frost every shell layer-shell surface (bar, dock, popups, OSD, menu,
-- notifications, polkit, clipboard, emojis, workspace preview, face scan).
hl.layer_rule({
  match = { namespace = "^(omarchy-bar|omarchy-dock|omarchy-dock-apps|omarchy-menu|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-clipboard|omarchy-emojis|omarchy-image-selector|omarchy-keyboard-panel|omarchy-network-qr|workspace-preview|face-scan)$" },
  blur = true,
  -- Bar popups (notification centre, plugin cards) are xdg popups of the bar
  -- layer: without this they stay see-through but unfrosted.
  blur_popups = true,
  ignore_alpha = 0.24,
})
