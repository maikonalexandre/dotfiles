#!/bin/bash
set -e  # Para parar se algum comando falhar

# qt5-graphicaleffects qt5-base qt5-declarative qt5-quickcontrols qt5-base qt5-declarative qt5-quickcontrols2

echo "Instalando pacotes necessesários"

sudo pacman -S --needed --noconfirm git curl fish starship zoxide bat fzf neovim kitty ghostty brightnessctl go blueman libnotify swaync power-profiles-daemon pavucontrol wlogout

# sudo systemctl enable --now power-profiles-daemon

echo "Instalando zed"
curl -f https://zed.dev/install.sh | sh

echo "Instalando Yay"
sudo pacman -S --needed --noconfirm git base-devel && git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si

echo "Instalando Brave"
yay -Sy brave-bin

echo "Definindo fish como terminal padrão"
chsh -s /usr/bin/fish
