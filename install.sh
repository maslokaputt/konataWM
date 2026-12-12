#!/usr/bin/env bash
set -e

# Catppuccin Mocha palette (ANSI)
MAUVE='\033[38;2;203;166;247m'
BLUE='\033[38;2;137;180;250m'
GREEN='\033[38;2;166;227;161m'
YELLOW='\033[38;2;249;226;175m'
RED='\033[38;2;243;139;168m'
NC='\033[0m'

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Official repository packages (pacman)
PACKAGES=(
  stow
  git
  zed
  kitty
  dolphin
  flameshot
  wireplumber
  fish
  starship
  ttf-jetbrains-mono-nerd
)

# AUR packages (yay)
AUR_PACKAGES=(
  mangowm-git
  noctalia-shell
  shelly
)

echo -e "${MAUVE}==> Installing official packages via pacman...${NC}"
sudo pacman -S --needed --noconfirm "${PACKAGES[@]}"

if command -v yay &>/dev/null; then
  echo -e "${BLUE}==> Installing AUR packages via yay...${NC}"
  yay -S --needed --noconfirm "${AUR_PACKAGES[@]}"
else
  echo -e "${YELLOW}==> yay not found. Please install AUR packages manually: ${AUR_PACKAGES[*]}${NC}"
fi

echo -e "${MAUVE}==> Scanning for stow packages in ${DOTFILES_DIR}...${NC}"
cd "$DOTFILES_DIR"

STOW_FOLDERS=()
for dir in */; do
  folder="${dir%/}"
  [[ "$folder" == .* ]] && continue
  STOW_FOLDERS+=("$folder")
done

if [ ${#STOW_FOLDERS[@]} -eq 0 ]; then
  echo -e "${RED}==> No stow packages found in ${DOTFILES_DIR}.${NC}"
  exit 1
fi

# Back up any existing non-symlink configs before stowing to avoid conflicts
BACKUP_DIR="$HOME/.konataWM_backup_$(date +%Y%m%d_%H%M%S)"
for folder in "${STOW_FOLDERS[@]}"; do
  while IFS= read -r -d '' target; do
    rel_path="${target#"$folder/"}"
    dest="$HOME/$rel_path"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
      mkdir -p "$BACKUP_DIR/$(dirname "$rel_path")"
      mv "$dest" "$BACKUP_DIR/$rel_path"
      echo -e "${YELLOW}==> Backed up existing config: ~/$rel_path -> $BACKUP_DIR/$rel_path${NC}"
    fi
  done < <(find "$folder" -mindepth 1 -maxdepth 3 \( -type f -o -type d \) -print0)
done

echo -e "${MAUVE}==> Linking configs with GNU Stow: ${STOW_FOLDERS[*]}${NC}"
stow -v "${STOW_FOLDERS[@]}"

echo -e "${GREEN}==> Done! KonataWM setup is ready.${NC}"
