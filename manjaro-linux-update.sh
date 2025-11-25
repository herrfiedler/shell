#!/bin/bash
#
# Manjaro Linux Update Skript
# Autor: Herr Fiedler
# Lizenz: MIT License
# Diese Datei darf frei genutzt, verändert und weitergegeben werden.
# Vollständiger Lizenztext: https://opensource.org/licenses/MIT
#


# Farben definieren
RED='\033[0;36m'
NC='\033[0m' # Keine Farbe / Reset

echo -e "${RED}>>> Systemupdate wird gestartet...${NC}"

# System aktualisieren (normaler Datenbank-Refresh)
sudo pacman -Syu --noconfirm

# Waisenkinder-Pakete entfernen, falls vorhanden
orphans=$(pacman -Qdtq)
if [ -n "$orphans" ]; then
    echo -e "${RED}>>> Entferne nicht benötigte Pakete (Orphans)...${NC}"
    sudo pacman -Rs $orphans --noconfirm
fi

# Paket-Cache bereinigen (nur alte Pakete)
echo -e "${RED}>>> Bereinige Paket-Cache...${NC}"
sudo pacman -Sc --noconfirm

# Optional: kompletten Cache löschen (komplett alte + aktuelle Pakete)
# sudo pacman -Scc --noconfirm

echo -e "${RED}>>> Update erfolgreich abgeschlossen! :-)$NC"
