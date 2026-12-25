#!/bin/bash

if [[ "$EUID" -eq 0 ]]; then
    echo "+++ Don't run as root"
    exit 1
fi

GREEN='\e[32m'
RED='\e[31m'
RESET='\e[0m'

echo -e "${GREEN}+++ This script makes use of eatmydata, which makes APT's package unpacking quicker${RESET}"
echo -e "${GREEN}+++ in exchange of accepting the risk that the system can break if sudden power outages happen${RESET}"
echo -e "${GREEN}+++ or if the machine suddenly shuts down.${RESET}"
sleep 6
echo -e "${GREEN}+++ Unless you \"really\" need this, you don't have to run this script.${RESET}"
sleep 2
echo -e "${GREEN}+++ I personally made this for my own convenience.${RESET}"

sleep 2

# Packages list
systemApps=("xorg" "xinit" "tlp" "intel-microcode" "profile-sync-daemon" "libnotify-bin" "ffmpeg" "fonts-noto" "fonts-noto-cjk" "fonts-noto-extra" "udiskie" "systemd-zram-generator" "git" "curl" "wget" "network-manager" "lxpolkit" "htop" "gh" "xclip")
audio=("pipewire" "wireplumber" "pipewire-alsa" "pipewire-pulse" "pavucontrol" "pasystray")
backlight=("brightnessctl")
i3packages=("i3" "alacritty" "picom" "j4-dmenu-desktop" "thunar" "ffmpegthumbnailer")
userPrograms=("fastfetch" "vim" "vlc" "obs-studio" "screenkey" "flameshot" "lxappearance" "papirus-icon-theme" "network-manager-applet" "gpick" "feh" "xfce4-clipman-plugin" "tree")

read -rp "Do you wish to proceed? " reply

case "$reply" in
    [y]|"")
        echo -e "${GREEN}Starting the install...${RESET}"
        sudo apt install -y eatmydata
        sleep 2

        echo -e "${GREEN}Installing system apps...${RESET}"
        sleep 2
        sudo eatmydata apt install -y "${systemApps[@]}"
        echo -e "${GREEN}Done.${RESET}"

        sleep 2
        echo -e "${GREEN}Installing audio packages...${RESET}"
        sleep 2
        sudo eatmydata apt install -y "${audio[@]}"
        echo -e "${GREEN}Done.${RESET}"

        sleep 2
        echo -e "${GREEN}Installing backlight...${RESET}"
        sleep 2
        sudo eatmydata apt install -y "${backlight[@]}"
        echo -e "${GREEN}Done.${RESET}"

        sleep 2
        echo -e "${GREEN}Installing i3 packages...${RESET}"
        sleep 2
        sudo eatmydata apt install -y "${i3packages[@]}"
        echo -e "${GREEN}Done.${RESET}"

        sleep 2
        echo -e "${GREEN}Installing user programs...${RESET}"
        sleep 2
        sudo eatmydata apt install -y "${userPrograms[@]}"
        echo -e "${GREEN}Done.${RESET}"

        sleep 3
        echo -e "${GREEN}Installation complete. Don't forget to modify NetworkManager so it works after a reboot.${RESET}"

        ;;
    [n])
        echo "Aborting..."
        exit 1
        ;;
    *)
        echo "Type y, n, or Enter"
        ;;
esac



