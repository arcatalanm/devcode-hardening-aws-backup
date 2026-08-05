#!/bin/bash
# ==============================================================================
# DevCode - Actualización de Sistema y Paquetes Requeridos
# ==============================================================================
# Instalación de herramientas necesarias para la operación, administración y automatización.

# 1. Actualización del sistema operativo
echo "Actualizando paquetes del sistema..."
sudo dnf update -y

# 2. Instalación de paquetes esenciales
echo "Instalando herramientas de administración y AWS CLI..."
sudo dnf install -y nano awscli cronie tar gzip

# 3. Activación e inicio del daemon crond para automatización de respaldos
sudo systemctl enable crond
sudo systemctl start crond

# 4. Verificación del estado del servicio cron
sudo systemctl status crond
