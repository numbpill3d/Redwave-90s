# Redwave-90s: Installation & Development Guide

## Components

This theme consists of several independent components that must be installed separately.

### 1. Color Scheme
**Path:** `themes/Redwave-90s/colors/Redwave-90s.colors`
**Install:** Copy to `~/.local/share/color-schemes/`
```bash
cp themes/Redwave-90s/colors/Redwave-90s.colors ~/.local/share/color-schemes/
```
**Apply:** System Settings -> Appearance -> Colors -> Select "Redwave-90s"

### 2. Aurorae Window Decorations
**Path:** `themes/Redwave-90s/aurorae/Redwave-90s/`
**Install:** Copy the folder to `~/.local/share/aurorae/themes/`
```bash
cp -r themes/Redwave-90s/aurorae/Redwave-90s/ ~/.local/share/aurorae/themes/
```
**Apply:** System Settings -> Appearance -> Window Decorations -> Select "Redwave-90s"

### 3. Plasma Style (Desktop Widgets)
**Path:** `themes/Redwave-90s/plasma/`
**Install:** Copy the folder to `~/.local/share/plasma/desktoptheme/`
```bash
cp -r themes/Redwave-90s/plasma/ ~/.local/share/plasma/desktoptheme/Redwave-90s/
```
**Apply:** System Settings -> Appearance -> Plasma Style -> Select "Redwave-90s"

### 4. SDDM (Login Screen)
**Path:** `themes/Redwave-90s/sddm/`
**Install:** Requires root access. Copy to `/usr/share/sddm/themes/`
```bash
sudo cp -r themes/Redwave-90s/sddm/ /usr/share/sddm/themes/Redwave-90s/
```
**Apply:** System Settings -> Startup and Shutdown -> Login Screen (SDDM) -> Select "Redwave-90s"

## Next Steps
- Edit SVGs in `aurorae/Redwave-90s/` to refine window borders.
- Add more widgets to `plasma/` (requires creating SVGs for panel, launcher, etc.).
- Animate the scanline in `sddm/Main.qml`.
