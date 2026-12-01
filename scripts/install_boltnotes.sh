#!/usr/bin/env bash
sudo flatpak remote-add --system --if-not-exists boltnotes https://boltnoak.github.io/boltnotes/boltnotes.flatpakrepo
flatpak install -y boltnotes com.boltnoak.boltnotes