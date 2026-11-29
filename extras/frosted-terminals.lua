-- Optional: frosted terminals.
--
-- Blurs the desktop behind terminal windows only, and leaves every other
-- window unblurred. Paste this at the end of ~/.config/hypr/hyprland.lua, then
-- give your terminal a see-through background, for example in
-- ~/.config/foot/foot.ini:
--
--   [colors-dark]
--   alpha=0.75
--
-- The terminal draws its own translucent background and opaque text.
o.window(".*", { no_blur = true })
o.window({ tag = "terminal" }, {
  opacity = "1.0 override 1.0 override 1.0 override",
})
o.window({ tag = "terminal", fullscreen = false }, { no_blur = false })
o.window({ tag = "terminal", fullscreen = true }, { force_rgbx = true })
