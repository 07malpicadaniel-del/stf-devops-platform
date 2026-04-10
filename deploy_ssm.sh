#!/bin/bash
# Script de despliegue continuo vía AWS Systems Manager
echo "Iniciando actualización en producción..."
cd /home/ubuntu/stf-devops-platform/app_financiera

# Detener versión actual y levantar la nueva
docker-compose down
docker-compose up -d --build

echo "¡Despliegue exitoso!"
