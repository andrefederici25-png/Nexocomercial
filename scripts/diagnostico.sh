#!/bin/bash

LOG="$HOME/diagnostico.log"

echo "================================" | tee -a "$LOG"
echo "DIAGNOSTICO NEXOCOMERCIAL" | tee -a "$LOG"
date | tee -a "$LOG"
echo "================================" | tee -a "$LOG"

echo "ESTADO DE SERVICIOS" | tee -a "$LOG"

for servicio in mariadb apache2 smbd cups; do

    if systemctl list-unit-files "$servicio.service" --no-legend | grep -q "$servicio.service"; then
        systemctl is-active "$servicio" | tee -a "$LOG"
    fi

done

echo "DISCO" | tee -a "$LOG"
df -h | tee -a "$LOG"

echo "MEMORIA" | tee -a "$LOG"
free -h | tee -a "$LOG"

echo "PUERTOS" | tee -a "$LOG"
sudo ss -tulpn | tee -a "$LOG"

echo "REGISTROS RECIENTES" | tee -a "$LOG"
sudo journalctl -p err -n 10 --no-pager | tee -a "$LOG"

echo "DIAGNOSTICO FINALIZADO" | tee -a "$LOG"

