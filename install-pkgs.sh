echo 'Updating repositories...'
echo

sudo pacman -Syu

echo
echo 'Installing pkgs...'
echo

sudo pacman -S network-manager-applet sddm uwsm hyprland webkit2gtk-4.1 lazygit python-pymysql dotnet-runtime webkitgtk-6.0 qt6-webview xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-desktop-portal-wlr xdg-desktop-portal-kde hyprpaper swaync mpd pamixer quodlibet nvim fish fastfetch ncmpcpp wofi waybar kitty hyprshot resources nemo nemo-fileroller brightnessctl nwg-look code gedit imagemagick swaybg yazi loupe bluez bluez-utils bluez-deprecated-tools blueman polkit-gnome
sudo pacman -S xdg-desktop-portal-termfilechooser

git clone https://github.com/Lahanig/dartask
cd dartask
./build_pkg.sh

sudo systemctl enable bluetooth.service

sudo systemctl enable sddm
xdg-mime default nemo.desktop inode/directory application/x-gnome-saved-search # Set Nemo as default file browser
gsettings set org.cinnamon.desktop.default-applications.terminal exec kitty    # Change the default terminal emulator for Nemo

yay -S sqlit opentabletdriver protonplus

echo
echo 'Installing fonts'
echo

sudo pacman -S ttf-jetbrains-mono ttf-font-awesome ttf-indic-otf ttf-arphic-uming noto-fonts-emoji ttf-croscore ttf-dejavu ttf-droid gnu-free-fonts ttf-input-nerd noto-fonts ttf-jetbrains-mono ttf-roboto ttf-roboto-mono noto-fonts-cjk adobe-source-han-sans-jp-fonts adobe-source-han-serif-jp-fonts nerd-fonts

yay -S otf-openmoji ttf-symbola-free ttf-twemoji ttf-joypixels

echo
echo 'Installing theme'
echo

yay -S catppuccin-gtk-theme-mocha

./install-sddm-theme.sh

echo
echo 'Done! Pkgs are installed.'
echo
