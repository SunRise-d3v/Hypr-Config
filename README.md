# Hyprland Dotfiles

My Wayland desktop environment configuration: Hyprland (Lua-based configuration), Waybar, Kitty, Fuzzel, a lock screen, and automatic wallpaper and cursor switching based on the time of day.

## What's Included

| Component | Files | Description |
|---|---|---|
| Hyprland | `hyprland.lua` | Compositor: `scrolling` layout, 5 workspaces, blur and transparency, keybindings |
| Waybar | `config.jsonc`, `style.css`, `colors.css` | Top panel with color-coded category modules |
| Kitty | `kitty.conf`, `current-theme.conf` | Terminal with the 1984 Dark theme, transparency, and a background image |
| Fuzzel | `fuzzel.ini` | Application launcher (`SUPER + Space`) |
| Hypridle | `hypridle.conf` | Locks the screen after 30 minutes and turns off the display after 33 minutes |
| Hyprlock | `hyprlock.conf` | Lock screen with an animated GIF background, time, date, and password field |
| Hyprsunset | `hyprsunset.conf` | Night mode: 6000K during the day, 4500K starting at 21:00 |
| Scripts | `wallpapper.sh`, `workspace5.sh`, `cycle-ws.sh` | Wallpaper and cursor switching, application autostart, and workspace cycling |

## Features

- **Monitor:** `HDMI-A-1`, 1920x1080 @ 100 Hz, VRR enabled.
- **Appearance:** Borderless windows, 2 px gaps, 10 px rounding, window opacity of 0.85 / 0.66, blur enabled.
- **Keyboard layout:** `us,ru`, switched with `Alt + Shift`.
- **Workspaces:** Workspaces 1–5 displayed in Waybar. Workspace 5 uses the `dwindle` layout. Neovim, a terminal, and Firefox are launched automatically on startup.
- **Day/Night cycle:** From 07:00 to 21:00, daytime wallpapers and the `Bibata-Modern-Ice` cursor are used. During the rest of the day, nighttime wallpapers and the `Bibata-Modern-Classic` cursor are applied.
- **Waybar color scheme** (`colors.css`): Warm dark palette with `#16161D` background and `#DCD7BA` text. Accent colors: blue for workspaces, gold for the clock, turquoise for audio, purple for keyboard layout, and green for system resources.
- **Waybar layout:** Workspaces and window title on the left, clock in the center, and privacy indicators, keyboard layout, audio, CPU, RAM, and disk usage on the right.

## Keybindings

`SUPER` = main modifier key.

| Keys | Action |
|---|---|
| `SUPER + Return` | Open terminal (Kitty) |
| `SUPER + Space` | Open application launcher (Fuzzel) |
| `SUPER + E` / `F` / `T` / `O` | Dolphin / Firefox / Telegram / OBS |
| `SUPER + V` | Open Neovim in the terminal |
| `SUPER + F1` | Open `hyprland.lua` in Nano |
| `SUPER + Q` | Close active window |
| `SUPER + M` | Exit the session |
| `SUPER + Shift + F` | Toggle fullscreen |
| `SUPER + Arrow Keys` | Move focus between windows |
| `SUPER + J` / `P` | Adjust column width / promote window (scrolling layout) |
| `SUPER + Tab` / `Shift + Tab` | Cycle through workspaces 1–5 |
| `SUPER + 1-0` | Switch to a workspace |
| `SUPER + Shift + 1-0` | Move the active window to a workspace |
| `SUPER + S` / `Shift + S` | Show the `magic` special workspace / move a window to it |
| `SUPER + Left Click` / `Right Click` | Move / resize windows |
| Media keys | Control media playback via `playerctl` |

## Dependencies

- `hyprland`, `waybar`, `kitty`, `fuzzel`, `hypridle`, `hyprlock`, `hyprsunset`, `awww`
- `playerctl`, `wireplumber` (`wpctl`), `pavucontrol`
- `dolphin`, `firefox`, `telegram`, `obs`, `neovim`
- Fonts and themes: JetBrains Mono Nerd Font, Papirus, Bibata Cursor
- Optional: `hyprshutdown` (for proper session shutdown)

## Installation

The paths below follow the standard directory structure. Adjust them if necessary. All scripts and configuration files referenced by `hyprland.lua` should be placed in `~/.config/hypr`.

```bash
cp hyprland.lua hypridle.conf hyprlock.conf hyprsunset.conf ~/.config/hypr/
cp wallpapper.sh workspace5.sh cycle-ws.sh ~/.config/hypr/
chmod +x ~/.config/hypr/*.sh

mkdir -p ~/.config/waybar ~/.config/kitty ~/.config/fuzzel
cp config.jsonc style.css colors.css ~/.config/waybar/
cp kitty.conf current-theme.conf ~/.config/kitty/
cp fuzzel.ini ~/.config/fuzzel/
```

The wallpaper and terminal background files must be placed in `~/mysys/`:

- `totoro-day.gif`
- `totoro-night.gif`
- `lock-screen.gif`
