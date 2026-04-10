#!/bin/bash
# Script para instalar dependencias esenciales (Git, Vim, Docker, Python3)

echo "Actualizando repositorios..."
sudo apt-get update -y

echo "Instalando Git, Vim y Python3..."
sudo apt-get install -y git vim python3 python3-pip

echo "Instalando Docker..."
sudo apt-get install -y docker.io
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker ubuntu

echo "¡Entorno configurado con éxito!"
