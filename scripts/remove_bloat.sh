#!/usr/bin/env bash
LABEL="Removendo apps desnecessários..."

echo -e "\n${LABEL}\n"
sudo dnf remove -y kpat \
    kmahjongg \
    kmines \
    ksudoku \
    kbounce \
    @libreoffice \
    kmail \
    dragon \
    haruna \
    akregator \
    qrca \
    kaddressbook \
    korganizer \
    kontact \
    gwenview \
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
    kdebugsettings \
    skanpage \
    gnome-abrt \
    kde-connect \
    kjournald \
    im-chooser \
    neochat \
    krfb \
    krdc \
    firefox \
    mediawriter \
    'libreoffice*'