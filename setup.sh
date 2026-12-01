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
konsave -i "$DIR/saved-configs.knsv"
konsave -a saved-configs

echo -e "\nOrganizando home...\n"
ProjectDir="$(xdg-user-dir "PROJECTS")"
SystemDir="$HOME/Sistema"

mkdir -p $HOME/Sistema
ln -sfn $HOME/.config $SystemDir/Configs
ln -sfn $HOME/.fonts $SystemDir/Fonts
ln -sfn $HOME/.local $SystemDir/Local
ln -sfn $HOME/.var $SystemDir/Var
printf '[Desktop Entry]\nIcon=folder-activities\n' > "$SystemDir/.directory"
printf '[Desktop Entry]\nIcon=folder-development\n' > "$ProjectDir/.directory"
for name in PUBLICSHARE TEMPLATES; do
    dir="$(xdg-user-dir "$name")"
    [ -n "$dir" ] && [ "$dir" != "$HOME" ] && rmdir "$dir" 2>/dev/null || true
done

echo -e "\nDefinindo Fish como padrão...\n" 
chsh -s "$(command -v fish)"
fish -c "set -U fish_greeting"

echo -e "\nPost Install Finalizado! Renicie para aplicar as alterações."
