#!/bin/bash

FECHA=$(date +%Y%m%d_%H%M%S)
CARPETA="/var/backups/nexocomercial"
ARCHIVO="$CARPETA/nexocomercial_$FECHA.sql"
LOG="$CARPETA/backup.log"

mkdir -p "$CARPETA"

echo "Iniciando respaldo: $(date)" | tee -a "$LOG"

if mariadb-dump nexocomercial > "$ARCHIVO"; then

    if [ -s "$ARCHIVO" ]; then
        echo "Respaldo creado correctamente: $ARCHIVO" | tee -a "$LOG"
    else
        echo "ERROR: archivo vacio" | tee -a "$LOG"
        rm -f "$ARCHIVO"
        exit 1
    fi

else
    echo "ERROR al generar respaldo" | tee -a "$LOG"
    rm -f "$ARCHIVO"
    exit 1
fi

echo "Proceso finalizado" | tee -a "$LOG"
