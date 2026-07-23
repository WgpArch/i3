# i3-wm Dotfiles

<div align="center">

**A highly customized i3 window manager configuration with polybar and Rofi**

<img src="https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white" alt="Arch Linux">
<img src="https://img.shields.io/badge/X11-FF6600?style=for-the-badge&logo=xorg&logoColor=white" alt="X11">
<img src="https://img.shields.io/badge/i3_WM-52C0FF?style=for-the-badge&logo=i3&logoColor=white" alt="i3 WM">

</div>

---

##  Features

- **Custom Polybar:** System monitoring, weather, and 11 workspaces.
- **Cyberpunk Rofi Theme:** Custom `Indego.rasi` theme for the app launcher.
- **Scrot Integration:** Easy screenshot bindings with a 3-second delay.
- **Modular Config:** Cleanly separated i3 and polybar configurations.

## 🚀 Quick Start

```bash
# Clone the repository
git clone https://github.com/wgparch/i3.git
cd i3

# Copy configuration files
cp -r configs/i3/* ~/.config/i3/
cp -r configs/polybar/* ~/.config/polybar/

# Restart i3
# Press Mod+Shift+R or log out and back in
