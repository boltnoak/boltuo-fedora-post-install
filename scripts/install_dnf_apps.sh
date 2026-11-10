#!/usr/bin/env bash

LABEL="Instalando Apps (DNF)"
FEDORA_VER=$(rpm -E %fedora)

echo -e "\n${LABEL} | Habilitando RPM Fusion\n"
sudo dnf install -y \
    https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-${FEDORA_VER}.noarch.rpm \
    https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-${FEDORA_VER}.noarch.rpm

echo -e "\n${LABEL} | Instalando...\n"
sudo dnf check-update
sudo dnf install -y \
    flatpak \
    util-linux-user \
    fish \
    filelight \
    pip \
    pipx \
    koko \
    steam \
    blender \
    fastfetch \

sudo dnf group install -y multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin