#!/bin/bash
# Script para limpiar logs del sistema mayores a 7 días

LOG_DIR="/var/log"
echo "Iniciando limpieza de logs en $LOG_DIR a las $(date)" >> /tmp/limpieza_cron.log

# Busca archivos terminados en .log modificados hace más de 7 días y los elimina
sudo find $LOG_DIR -type f -name "*.log" -mtime +7 -exec rm -f {} \;

echo "Limpieza completada." >> /tmp/limpieza_cron.log
