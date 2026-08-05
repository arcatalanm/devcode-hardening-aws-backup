#!/bin/bash
# ==============================================================================
# DevCode - Creación de Directorios y Permisos Colaborativos (ISO 27001)
# ==============================================================================
# Configuración del directorio compartido con permisos restrictivos y bit SGID.

# 1. Creación de la estructura de directorios
sudo mkdir -p /devcode/proyecto

# 2. Asignación de propietario (administrador) y grupo (proyecto)
sudo chown -R administrador:proyecto /devcode/proyecto

# 3. Aplicar permisos SGID (2770)
# - 2 (SGID): Nuevos archivos/carpetas heredan el grupo 'proyecto' automáticamente.
# - 7 (rwx): Propietario tiene acceso completo.
# - 7 (rwx): Miembros del grupo 'proyecto' tienen acceso completo.
# - 0 (---): Otros usuarios no tienen ningún acceso.
sudo chmod 2770 /devcode/proyecto

# 4. Verificación de permisos aplicados
ls -ld /devcode/proyecto
