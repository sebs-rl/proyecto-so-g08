#!/bin/bash

# Organizador de archivos de texto

organizar() {
    mkdir -p "$1/Textos"

    for archivo in "$1"/*.txt; do
        if [ -f "$archivo" ]; then
            mv -n "$archivo" "$1/Textos/"
        fi
    done
}

# Seleccionar carpeta
carpeta=$(zenity --file-selection --directory)

# Validar carpeta
if [ -d "$carpeta" ]; then
    organizar "$carpeta"
    zenity --info --text="Organizacion finalizada"
else
    exit 1
fi
