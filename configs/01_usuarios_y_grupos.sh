#!/bin/bash
# ==============================================================================
# DevCode - Gestión de Usuarios y Grupos (RHEL 10)
# ==============================================================================
# Este script crea el grupo del proyecto, añade los usuarios correspondientes
# y otorga privilegios administrativos según el principio de mínimo privilegio.

# 1. Creación del grupo corporativo
sudo groupadd proyecto

# 2. Creación de usuarios asignándolos al grupo principal 'proyecto'
sudo useradd -g proyecto administrador
sudo useradd -g proyecto desarrollador
sudo useradd -g proyecto tester

# 3. Establecer contraseñas iniciales de forma interactiva y segura
echo "Estableciendo contraseñas para los usuarios..."
sudo passwd administrador
sudo passwd desarrollador
sudo passwd tester

# 4. Privilegios Administrativos para el Administrador
# Asignar usuario 'administrador' al grupo 'wheel' para permisos sudo
sudo usermod -aG wheel administrador

# Nota: Para verificar la configuración de sudoers, ejecute: sudo visudo
