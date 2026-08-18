#!/usr/bin/env bash

echo -e "\n== Atualizando sistema ==\n"
sudo dnf update -y

echo -e "\n== Habilitando RPM Fusion ==\n"
sudo dnf install -y \
  https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
  sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc &&
  echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\nautorefresh=1\ntype=rpm-md\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | sudo tee /etc/yum.repos.d/vscode.repo > /dev/null

sudo rpm --import https://gitlab.com
sudo sh -c 'echo -e "[vscodium]\nname=vscodium\nbaseurl=https://vscodium.com\nenabled=1\ngpgcheck=1\nrepo_gpgcheck=1\ngpgkey=https://gitlab.com" > /etc/yum.repos.d/vscodium.repo'

echo -e "\n== Instalando apps via DNF ==\n"
sudo dnf check-update
sudo dnf install -y \
  steam \
  codium \
  obs-studio \
  ffmpegthumbnailer \
  flameshot \
  pip \
  fastfetch \
  util-linux-user \
  nano \
  fish

sudo dnf update @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin

echo -e "\n== Instalando Brave Browser ==\n"
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager addrepo --from-repofile=https://brave-browser-rpm-release.s3.brave.com/brave-browser.repo
sudo rpm --import https://brave-browser-rpm-release.s3.brave.com/brave-core.asc
sudo dnf install -y brave-browser

echo -e "\n== Instalando Flatpak e Flathub ==\n"
sudo dnf install -y flatpak
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak remote-modify --prio=1 flathub
flatpak remote-modify --prio=2 fedora

echo -e "\n== Instalando apps via Flatpak ==\n"
flatpak install -y flathub \
  org.prismlauncher.PrismLauncher \
  com.github.tchx84.Flatseal \
  it.mijorus.gearlever \
  page.codeberg.impromptux.ytdl-gui \
  io.github.linx_systems.ClamUI

echo -e "\n== Removendo 'bloat' ==\n"
sudo dnf remove -y kpat \
  kmahjongg \
  kmines \
  ksudoku \
  kbounce \
  @libreoffice \
  kmail \
  spectacle \
  dragon \
  akregator \
  qrca \
  kaddressbook \
  korganizer \
  kontact \
  kamoso \
  musescore \
  kmouth \
  kcharselect \
  dosbox-staging \
  okular \
  kolourpaint \
  kfind \
  kleopatra \
  yad \
  kdebugsettings

echo -e "\n== Importando configurações ==\n"
sudo dnf install -y pipx
pipx install konsave
konsave -i configs/kde-and-app-configs.knsv
konsave -a kde-and-app-configs

echo -e "\n== Setup de automount ==\n"
sudo mkdir -p /mnt/jogos_ssd
sudo mkdir -p /mnt/media
sudo mkdir -p /mnt/disco1tb
sudo mkdir -p /mnt/windows
sudo mkdir -p /mnt/fortnite

DISCO1TB="a6b57cfe-afcd-4a74-8821-91534cf4df85"
MEDIA="1C703E15703DF5DC"
JOGOS_SSD="900bbc89-7329-43b8-9739-eb387f885eed"
WINDOWS="E8C63248C6321772"
FORTNITE="472C08101724FA5F"

echo "UUID=$DISCO1TB /mnt/disco1tb btrfs defaults,nofail,x-systemd.device-timeout=5 0 0" | sudo tee -a /etc/fstab
echo "UUID=$MEDIA /mnt/media ntfs-3g defaults,nofail,x-systemd.device-timeout=5 0 0" | sudo tee -a /etc/fstab
echo "UUID=$JOGOS_SSD /mnt/jogos_ssd btrfs defaults,nofail,x-systemd.device-timeout=5 0 0" | sudo tee -a /etc/fstab
echo "UUID=$WINDOWS /mnt/windows ntfs-3g defaults,nofail,x-systemd.device-timeout=5 0 0" | sudo tee -a /etc/fstab
echo "UUID=$FORTNITE /mnt/fortnite ntfs-3g defaults,nofail,x-systemd.device-timeout=5 0 0" | sudo tee -a /etc/fstab

echo -e "\n== Criando links ==\n"
ln -s /mnt/media/Downloads $HOME
ln -s /mnt/media/Documentos $HOME
ln -s /mnt/media/Imagens $HOME
ln -s /mnt/media/Vídeos $HOME
ln -s /mnt/media/Músicas $HOME
ln -s /mnt/media/Screenshots $HOME/Imagens
ln -s /mnt/media/Projetos $HOME
ln -s $HOME/.config $HOME/Configs
printf "AppImages\ndata\nsessions\n" > $HOME/.hidden

echo -e "\n== Definindo fish como shell padrão ==\n" 
chsh -s /bin/fish
fish -c "set -U fish_greeting"

echo -e "\nSetup concluído!"
