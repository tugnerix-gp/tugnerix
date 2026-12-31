#!/bin/bash
## 
## Symlinks für Icons und Themes erzeugen.

# ---------------------------------------------------------
# TEIL 1: ICON SETS VON GITHUB ODER GNOME_LOOK INSTALLIEREN
# ---------------------------------------------------------

mkdir -p "$HOME/.local/share/icons"

# buuf-for-many-desktops könnte auch unter buuf-nestor oder nur master... installiert sein
SEARCH_DIR="$HOME/.tugnerix/icons" # Hier sollten die entpackten Icon Archive liegen
TARGET_LINK="$HOME/.local/share/icons/buuf-for-many-desktops"

# Sucht nach einer index.theme, die in den ersten Zeilen "Name=Buuf" (groß/klein egal) enthält
THEME_FILE=$(grep -rilE "^Name=.*buuf" "$SEARCH_DIR" --include="index.theme" 2>/dev/null | head -n 1)

if [ -n "$THEME_FILE" ]; then
    # Extrahiert den exakten Ordnerpfad, in dem die index.theme liegt
    SOURCE_DIR=$(dirname "$THEME_FILE")
    
    rm -rf "$TARGET_LINK"
    ln -s "$SOURCE_DIR" "$TARGET_LINK"
    
    echo "Symlink erfolgreich angelegt: $TARGET_LINK -> $SOURCE_DIR"
else
    echo "Fehler: Kein entpacktes Buuf-Iconset in $SEARCH_DIR gefunden, lege Standard Link an"
    ln -sfn "$SEARCH_DIR/buuf-for-many-desktops" "$TARGET_LINK"
fi

# erzeuge symbolische Links
# -------------------------
cd "$HOME/.local/share/icons" || exit 1
ln -sfn "$HOME/.tugnerix/icons/BeautyLine/BeautyLine" .
ln -sfn "$HOME/.tugnerix/icons/KDE-Modern-Classic" .
ln -sfn "$HOME/.tugnerix/icons/GNUstep" .
ln -sfn "$HOME/.tugnerix/icons/chicago95/Icons/Chicago95" .


# ----------------------------------------------------
# TEIL 2: GTK-THEMES INSTALLIEREN
# ----------------------------------------------------

mkdir -p "$HOME/.local/share/themes"

# erzeuge symbolische Links
# -------------------------
cd "$HOME/.local/share/themes" || exit 1
ln -sfn "$HOME/.tugnerix/themes/Shades-of-gray-theme/Shades-of-gray-Orient" .
ln -sfn "$HOME/.tugnerix/themes/Irixium" .
ln -sfn "HOME/.tugnerix/themes/cde-motif-theme/cdetheme" .
ln -sfn "$HOME/.tugnerix/themes/cde-motif-theme/cdetheme-solaris" .
ln -sfn "HOME/.tugnerix/themes/OneStepBack" .
