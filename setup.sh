#!/usr/bin/env bash
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "\nAtualizando sistema...\n"
sudo dnf update -y

bash "$DIR/scripts/remove_bloat.sh"
bash "$DIR/scripts/install_dnf_apps.sh"

echo -e "\nHabilitando Flathub...\n"
sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
sudo flatpak remote-modify --disable fedora || true

bash "$DIR/scripts/install_flatpak_apps.sh"
bash "$DIR/scripts/install_boltnotes.sh"

echo -e "\nImportando configurações...\n"
pipx install konsave
export PATH="$HOME/.local/bin:$PATH"
konsave -i "$DIR/configs/saved-configs.knsv"
konsave -a saved-configs

echo -e "\nCriando links pra home...\n"
ln -s $HOME/.config $HOME/Configs
ln -s $HOME/.local $HOME/Local
ln -s $HOME/.var $HOME/Var
printf "data\nsessions\n" > $HOME/.hidden

echo -e "\nDefinindo Fish como padrão...\n" 
chsh -s "$(command -v fish)"
fish -c "set -U fish_greeting"

echo -e "\nPost Install Finalizado!"
