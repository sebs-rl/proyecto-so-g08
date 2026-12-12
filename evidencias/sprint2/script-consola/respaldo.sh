#!/bin/bash

# Validar argumento
if [ "$#" -ne 1 ]; then
    echo "Error: indique la carpeta de destino."
    exit 1
fi

# Crear destino
mkdir -p "$1" || exit 2

# Generar respaldo
if tar -czf "$1/proyecto.tar.gz" -C /srv proyecto; then
    echo "Respaldo exitoso."
    exit 0
else
    echo "Error al realizar el respaldo."
    exit 3
fi

