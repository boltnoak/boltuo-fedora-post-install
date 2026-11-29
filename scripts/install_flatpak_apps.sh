#!/usr/bin/env bash
LABEL="Instalando Apps (Flatpak)"

echo -e "\n${LABEL} | Instalando...\n"
flatpak install -y flathub \
    org.kde.haruna \
    app.zen_browser.zen \
    com.obsproject.Studio \
    org.kde.kdenlive \
    org.audacityteam.Audacity \
    com.usebottles.bottles \
    org.blender.Blender \
    org.prismlauncher.PrismLauncher \
    app.fluxer.Fluxer \
    com.vscodium.codium \
    io.github.linx_systems.ClamUI