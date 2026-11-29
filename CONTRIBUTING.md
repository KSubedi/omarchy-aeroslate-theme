# Contributing

Thanks for helping. This is a small theme, so the process is light.

## Reporting a problem

Open an issue with:

- your Omarchy version (`omarchy version`) and Hyprland version (`hyprctl version`)
- how you installed the theme (`install.sh` or `omarchy theme install`)
- a screenshot, with anything personal cropped out
- which surface is wrong (bar, menu, notifications, a specific app)

A panel that is see-through but not blurred almost always means `hyprland.lua`
was not installed. See "Why not `omarchy theme install`?" in the README.

## Sending a change

1. Fork the repo and make a branch.
2. Try your change on a real desktop: run `./install.sh`, then check the bar,
   the menu, a notification, the lock screen and a terminal. Check it over a
   bright background and a dark one, since glass that reads well on one can
   wash out on the other.
3. Keep text readable. Body text on its panel should stay at a contrast of 7:1
   or better over each bundled background.
4. Open a pull request that says what changed and why, with a before and after
   screenshot for anything visual.

A few rules for what goes in:

- `colors.toml` must keep every key Omarchy expects. Copy the key list from a
  stock theme in `/usr/share/omarchy/themes/` if unsure.
- Do not add generated app configs (terminal, btop, Neovim and so on). Omarchy
  builds those from `colors.toml`.
- New backgrounds need a source and a licence that allows redistribution. Say
  both in the pull request. At least 3840×2160, named `N-name.jpg`.
- `extras/bar-sheen/bar-aeroslate.py` must stay idempotent and must do
  nothing when `Bar.qml` does not match. If Omarchy changes the bar, update the
  anchors and test apply, apply again, and `--revert` on a copy of the file.
- No personal paths, hostnames or usernames in scripts or screenshots.

## Licence

By contributing you agree that your work is released under the MIT licence in
[LICENSE](LICENSE).
