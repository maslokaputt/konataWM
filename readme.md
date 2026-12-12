# KonataWM

Minimalist, low-RAM Wayland desktop rice built around **mangoWM** and **Noctalia Shell**, inspired by Konata Izumi (*Lucky Star*),

> **Note:** Tested exclusively on **CachyOS**. It should work on standard Arch Linux or other Arch-based distributions, though CachyOS is recommended for the smoothest out-of-the-box experience.

---

## Screenshots

| Desktop & Wayland Rice | Launcher & Noctalia Shell |
| :---: | :---: |
| ![Desktop](assets/desktop.png) | ![Launcher](assets/launcher.png) |

---

## Stack & Included Configs

* **Window Manager:** `mangoWM`
* **Shell / Bar / Launcher:** `Noctalia Shell`
* **Terminal:** `Kitty`
* **Editor:** `Zed`
* **Shell & Prompt:** `Fish` + `Starship`
* **File Manager:** `Dolphin`
* **Screenshots:** `Flameshot`
* **Font:** `JetBrains Mono Nerd Font`
* **Dotfiles Manager:** `GNU Stow`

---

## Installation

1. **Clone the repository into your home directory:**
   ```bash
   git clone [https://github.com/maslokaputt/konataWM.git](https://github.com/maslokaputt/konataWM.git) ~/.konataWM
   cd ~/.konataWM
   
2. **Run the installer script:**
   ```bash
   chmod +x install.sh
   ./install.sh
  (*The script installs required packages via `pacman`/`yay`, automatically backs up any conflicting config files to `~/.konataWM_backup_*`, *and symlinks everything into `~/.config/` using GNU Stow).*

3. **Install required Noctalia Shell plugins:**
  Open Noctalia settings (`Super + Z`) and install these two plugins from the plugin manager so all keybinds work properly:
  - `kenn/keybind-cheatsheet` (toggled with `Super + F1`)
  - `ezequiel/mango_layouts` (toggled with `Super + Alt + N`)
  - 
4. **Set wallpaper & color scheme:**
  Get the wallpaper from `~/.konataWM/assets/` and set the Noctalia wallpaper scheme to **M3 Fruit Salad** in Noctalia settings (`Super + Z`).
## Manual Stow (if you already have the packages installed)
  ```bash
  cd ~/.konataWM
  stow mango kitty zed fish starship
  ```
* **Liner:** Launched via Shelly AppImage manager — check out [Liner on GitHub](https://github.com/tryliner/desktop).
## Keybindings
| Apps & System | Action | Windows & Workspaces | Action |
| :--- | :--- | :--- | :--- |
| `Super + Return` | Terminal (`Kitty`) | `Super + Q` | Close window |
| `Super + Space` | Launcher (`Noctalia`) | `Super + F` / `D` | Fullscreen / Floating |
| `Super + E` | Files (`Dolphin`) | `Super + N` | Dwindle layout |
| `Super + T` | Editor (`Zed`) | `Alt + Tab` | Overview |
| `Super + W` | Browser (`Zen`) | `Super + Arrows` | Focus window |
| `Super + G` | `Liner` (`Shelly`) | `Super + Shift + Arrows` | Swap window |
| `Print` | Screenshot (`Flameshot`) | `Super + 1..9` | Switch workspace |
| `Super + F1` | Keybind cheatsheet | `Super + Shift + 1..9` | Move to workspace |
| `Super + Alt + N` | Mango layouts panel | `Super + X` / `Z` | Control center / Settings |
| `Super + P` | Emoji picker | `Super + L` / `Alt + C` | Lock / Session menu |
| `Super + Shift + R` | Reload mangoWM | `Super + Escape` | Quit mangoWM |\

## License
Feel free to use, modify, and adapt these dotfiles for your own setup.
