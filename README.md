# Niri Dotfiles

Personal configuration files for the Niri window compositor

## Rice

![rice](./rice.png)

## Components

- **niri/** - Niri window manager configuration
- **waybar/** - Status bar configuration
- **foot/** - Terminal emulator configuration
- **fuzzel/** - Application launcher configuration
- **fastfetch/** - System information tool configuration

## Installation

Run the installer script:

```bash
./installer.sh
```

Manual installation:

```bash
mkdir -p ~/.config/niri
cp niri/config.kdl ~/.config/niri/config.kdl
cp niri/space.png ~/.config/niri/space.png

mkdir -p ~/.config/waybar
cp waybar/config ~/.config/waybar/config
cp waybar/style.css ~/.config/waybar/style.css

mkdir -p ~/.config/foot
cp foot/foot.ini ~/.config/foot/foot.ini

mkdir -p ~/.config/fuzzel
cp fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini

mkdir -p ~/.config/fastfetch
cp fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
```

## Hotkeys

| Binding | Action |
|---------|--------|
| `Mod+RETURN` / `Mod+T` | Open terminal |
| `Mod+D` | Open application launcher |
| `Mod+O` | Toggle overview |
| `Mod+Q` | Close window |
| `Mod+H/J/K/L` | Window navigation |
| `Mod+Ctrl+H/J/K/L` | Move window |
| `Mod+[1-9]` | Switch workspace |
| `Mod+F` | Maximize column |
| `Mod+Shift+F` | Fullscreen |
| `Print` | Screenshot |
| `Mod+Shift+E` | Exit Niri |

Additional media and brightness/volume controls via F-keys.

Requires: niri, waybar, foot, fuzzel, brightnessctl, playerctl, swaylock
