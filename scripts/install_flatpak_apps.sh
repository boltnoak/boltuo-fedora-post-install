#!/usr/bin/env bash

LABEL="Instalando Apps (Flatpak)"

echo -e "\n${LABEL} | Instalando...\n"
flatpak install -y flathub \
    org.kde.haruna \
    org.prismlauncher.PrismLauncher \
    com.vscodium.codium \
    io.github.linx_systems.ClamUI