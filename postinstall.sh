#!/bin/bash

set -e # exit on error

# TODO: 
# - [ ] README
# - [x] fix/redo waybar
# - [x] hyprlock
# - [x] hypridle
# - [x] wlogout
# - [?] plymouth
# - [x] switch hyprland over to lua

# - [ ] Replace rofi with quickshell
# - [ ] Replace wlogout with quickshell
# - [ ] Replace hypridle with quickshell
# - [ ] Set default apps (using xdg-mime)

BOLD_PURPLE="\e[1;35m"
RESET="\e[0m"

source packages/pacman.conf
source packages/aur.conf

mkdir --parents ~/Downloads
mkdir --parents ~/Documents
mkdir --parents ~/Pictures/screenshots
mkdir --parents ~/Pictures/wallpapers
mkdir --parents ~/Videos

rsync -a $(pwd)/wallpapers/ ~/Pictures/wallpapers/

if ! command -v yay >/dev/null 2>&1; then
    sudo pacman -S --needed --noconfirm git base-devel
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    echo -e "${BOLD_PURPLE}yay not found in system, installing now...${RESET}"
    cd /tmp/yay
    makepkg -si --noconfirm
    cd -
    rm -rf /tmp/yay
fi

echo -e "${BOLD_PURPLE}Updating system...${RESET}"
sudo pacman -Syu --noconfirm

echo -e "${BOLD_PURPLE}Installing pacman packages...${RESET}"
sudo pacman -S --needed --noconfirm "${PACMAN_PKGS[@]}"

[ ! -e ~/.go ] && mv ~/go ~/.go
go env -w GOPATH="$HOME/.go"

echo -e "${BOLD_PURPLE}Installing aur packages...${RESET}"
yay -S --needed --noconfirm "${AUR_PKGS[@]}"

if ! which "$SHELL" | grep -q "zsh"; then
    echo -e "${BOLD_PURPLE}Changing default shell to zsh. You may need to restart for changes to take effect...${RESET}"
    chsh -s $(which zsh)
fi

create_symlink() {
    local src="$1"
    local dest="$2"

    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        rm -rf "${dest}.bak"
	mv "$dest" "${dest}.bak"
    elif [ -L "$dest" ]; then
	rm -f "$dest"
    fi

    mkdir -p "$(dirname "$dest")"
    ln -sfn "$src" "$dest"
}

echo -e "${BOLD_PURPLE}Setting dotfile symlinks...${RESET}"
DOTFILE_CONFIGS_DIR="$(pwd)/configs"

create_symlink "${DOTFILE_CONFIGS_DIR}/.zshrc" "$HOME/.zshrc"
create_symlink "${DOTFILE_CONFIGS_DIR}/starship.toml" "$HOME/.config/starship.toml"
create_symlink "${DOTFILE_CONFIGS_DIR}/bat" "$HOME/.config/bat"
create_symlink "${DOTFILE_CONFIGS_DIR}/fastfetch" "$HOME/.config/fastfetch"
create_symlink "${DOTFILE_CONFIGS_DIR}/hypr" "$HOME/.config/hypr"
create_symlink "${DOTFILE_CONFIGS_DIR}/rofi" "$HOME/.config/rofi"
create_symlink "${DOTFILE_CONFIGS_DIR}/swaync" "$HOME/.config/swaync"
create_symlink "${DOTFILE_CONFIGS_DIR}/waybar" "$HOME/.config/waybar"
create_symlink "${DOTFILE_CONFIGS_DIR}/waybar-weather" "$HOME/.config/waybar-weather"
create_symlink "${DOTFILE_CONFIGS_DIR}/wezterm" "$HOME/.config/wezterm"
create_symlink "${DOTFILE_CONFIGS_DIR}/wlogout" "$HOME/.config/wlogout"
create_symlink "${DOTFILE_CONFIGS_DIR}/yazi" "$HOME/.config/yazi"
create_symlink "${DOTFILE_CONFIGS_DIR}/nvim" "$HOME/.config/nvim"
create_symlink "${DOTFILE_CONFIGS_DIR}/quickshell" "$HOME/.config/quickshell"
create_symlink "${DOTFILE_CONFIGS_DIR}/VSCodium/User/settings.json" "$HOME/.config/VSCodium/User/settings.json"
create_symlink "${DOTFILE_CONFIGS_DIR}/VSCodium/User/keybindings.json" "$HOME/.config/VSCodium/User/keybindings.json"

if grep -q "^#\s*Color" /etc/pacman.conf; then
    sudo sed -i "s/^#\s*Color/Color/" /etc/pacman.conf
    echo -e "${BOLD_PURPLE}Adding colours to pacman/yay...${RESET}"
fi

sudo cp -r "${DOTFILE_CONFIGS_DIR}/sddm/minecraft" "/usr/share/sddm/themes"

if ! grep -q "Current=minecraft" /etc/sddm.conf 2>/dev/null; then
    echo -e "${BOLD_PURPLE}Changing sddm theme... (avatar can be changed by using the provided script)${RESET}"
    sudo tee /etc/sddm.conf > /dev/null << 'EOF'
[General]
InputMethod=qtvirtualkeyboard
GreeterEnvironment=QML2_IMPORT_PATH=/usr/share/sddm/themes/minecraft/components/,QT_IM_MODULE=qtvirtualkeyboard

[Theme]
Current=minecraft
CursorSize=32
EOF
fi

# plymouth a little scary to script as part of the install because it directly affects the boot of the system so ill probs leave this out
# source for theme (using arch-mac-style): 
# https://store.kde.org/p/2106821

# if grep -q "^HOOKS=" "/etc/mkinitcpio.conf"; then
#     if ! grep -q "plymouth" "/etc/mkinitcpio.conf"; then
#         sed -i 's/\(HOOKS=.*udev\)/\1 plymouth/' "/etc/mkinitcpio.conf"
#         echo -e "${BOLD_PURPLE}Successfully added plymouth to boot${RESET}"
#     fi
# fi

if ! sudo ufw status | grep -q "Status: active"; then
    sudo systemctl enable --now ufw
    sudo ufw default deny incoming
    sudo ufw default allow outgoing
    sudo ufw allow 22/tcp
    sudo ufw enable
fi

echo -e "${BOLD_PURPLE}Post-install script finished successfully! A full system restart is recommended.${RESET}"
