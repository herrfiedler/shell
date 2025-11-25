#!/bin/bash
#
# Systemupdate-Skript für Debian/Ubuntu Linux (APT)
# Autor: Herr Fiedler
# Lizenz: MIT License
# Dieses Skript aktualisiert das System und räumt alte Dateien auf.
#

echo ">>> Starte Systemaktualisierung..."

# Paketlisten aktualisieren
echo ">>> Aktualisiere Paketlisten (apt-get update)..."
sudo apt-get update -y

# Installierte Pakete aktualisieren
echo ">>> Aktualisiere installierte Pakete (apt-get upgrade)..."
sudo apt-get upgrade -y

# System-/Kernel-Upgrade durchführen
echo ">>> Führe vollständiges Upgrade durch (apt-get dist-upgrade)..."
sudo apt-get dist-upgrade -y

# Nicht mehr benötigte Pakete entfernen
echo ">>> Entferne nicht mehr benötigte Pakete (autoremove)..."
sudo apt-get autoremove -y

# Alte Paketdateien bereinigen
echo ">>> Bereinige alten Paket-Cache (autoclean)..."
sudo apt-get autoclean -y

echo ">>> System erfolgreich aktualisiert!"
