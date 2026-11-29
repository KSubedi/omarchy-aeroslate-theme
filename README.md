# AeroSlate for Omarchy

A dark [Omarchy](https://omarchy.org) theme that turns the bar, menus, popups,
notifications and lock screen into frosted glass: translucent slate panels,
heavy multi-pass blur with lifted colour, a thin specular rim on every surface,
and softly squared corners.

![AeroSlate with terminals over the Horizon background](screenshots/windows-horizon.png)

## What you get

- **A neutral slate palette** with vivid system-style accents (blue `#0a84ff`,
  red `#ff453a`, green `#30d158` and friends). Every app Omarchy themes picks
  it up: terminals, Neovim, btop, the shell, and the rest.
- **Glass shell surfaces.** The bar, launcher, menu, notifications, popups,
  tooltips, polkit dialog and lock screen are 44–56% opaque, and Hyprland
  frosts whatever is behind them.
- **A specular rim** in place of a coloured border: a white gradient that is
  bright at the top-left and bottom-right and nearly invisible in between.
- **Rounded corners** (16 px, superellipse) on every window.
- **Four backgrounds** picked to show the glass off.

| | |
|---|---|
| ![Cosmic](screenshots/windows-cosmic.png) | ![Glass lenses](screenshots/windows-glass-lenses.png) |

### Omarchy menu (Super + Space)

![The Omarchy menu as a glass panel](screenshots/menu.png)

### On-screen display

![Brightness OSD over terminals](screenshots/osd.png)

### Desktop and backgrounds

![Empty desktop with the glassy bar](screenshots/desktop.jpg)

![The four backgrounds](screenshots/backgrounds.jpg)

## Requirements

Omarchy 4 with the Quickshell-based shell and the Lua Hyprland config. Made and
tested on Omarchy 4.6.0rc1 with Hyprland 0.57.

## Install

```bash
git clone https://github.com/KSubedi/omarchy-aeroslate-theme.git
cd omarchy-aeroslate-theme
./install.sh
```

`install.sh` copies the theme into `~/.config/omarchy/themes/aeroslate`,
sets the bar background to glassy, and applies the theme. It needs no root.
Omarchy names themes after their folder, so it appears as "Aeroslate" in the
theme picker.

### Why not `omarchy theme install`?

It works, but you only get the colours:

```bash
omarchy theme install https://github.com/KSubedi/omarchy-aeroslate-theme.git
```

For safety, Omarchy leaves out the `hyprland.lua` of any theme it clones from a
repo, because that file is code that runs at login. In this theme that file
holds the blur settings, the layer rule that frosts the shell surfaces, and the
rounded corners. Without it the panels are see-through but not frosted, which
is hard to read. `install.sh` copies the files in as your own theme instead, so
the Lua is kept. It is about 55 lines; read [`hyprland.lua`](hyprland.lua) first.

## Optional extras

### Bar sheen

Adds a soft top-to-bottom sheen and a bright hairline along the inner edge of
the glassy bar. Omarchy's bar has no theme setting for this, so it is a small
patch to the installed `Bar.qml`, with a pacman hook that puts it back after
each Omarchy update. It needs root because the file lives in `/usr/share`.

```bash
sudo extras/bar-sheen/install.sh
omarchy restart shell
```

If an Omarchy update changes the bar so the patch no longer fits, it does
nothing and leaves the bar as shipped. To remove it:

```bash
sudo extras/bar-sheen/uninstall.sh
omarchy restart shell
```

### Frosted terminals

The screenshots show terminals with a see-through, blurred background. That is
a terminal setting plus a few window rules, not part of the theme itself. See
[`extras/frosted-terminals.lua`](extras/frosted-terminals.lua) for the rules
and the matching terminal setting.

## About the screenshots

They are real captures of the theme on a 2880×1800 laptop panel at 2× scale,
with Omarchy's stock border width and gaps, stock bar widgets, and both extras
above switched on. The menu and OSD shots come from my own desktop, where those two
plugins carry extra glass styling (a sheen and a blurred backdrop) that is not
part of this theme yet, so the stock ones will look a little plainer.

## Make it yours

| File | What it controls |
|---|---|
| `colors.toml` | The palette every app's colours are generated from |
| `hyprland.lua` | Blur strength and vibrancy, corner rounding, border gradient, which shell surfaces are frosted |
| `shell.bar.toml` | Bar tint, opacity and size |
| `shell.launcher.toml`, `shell.menu.toml` | Launcher and menu panels |
| `shell.notifications.toml`, `shell.popups.toml`, `shell.tooltip.toml` | Notifications, bar popups, tooltips |
| `shell.lock.toml`, `shell.polkit.toml` | Lock screen and authentication dialog |
| `backgrounds/` | Wallpapers, in the order Omarchy cycles them |

The glass is mostly two numbers: `background-alpha` in the `shell.*.toml` files
(lower is clearer) and `blur.brightness` in `hyprland.lua` (lower is smokier).
Keep `ignore_alpha` in `hyprland.lua` below the lowest `background-alpha`, or
that surface loses its blur.

After editing, run `omarchy theme set "AeroSlate"` to apply the changes.

## Uninstall

Switch to another theme, then:

```bash
rm -rf ~/.config/omarchy/themes/aeroslate
```

## Backgrounds

The images in `backgrounds/` came from around the web and are not my
work. They are not covered by the MIT licence and remain the property of their
creators. If one is yours and you would like credit or removal, please
[open an issue](https://github.com/KSubedi/omarchy-aeroslate-theme/issues).

## Contributing

Fixes and improvements are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

[MIT](LICENSE) for the theme files and scripts. This is an independent project
and is not affiliated with Omarchy or Basecamp.
