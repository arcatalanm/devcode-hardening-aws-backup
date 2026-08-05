# 🛡️ DevCode — Infraestructura Híbrida AWS, Hardening Linux & Automatización de Backups S3

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Red Hat](https://img.shields.io/badge/Red_Hat_10-EE0000?style=for-the-badge&logo=red-hat&logoColor=white)
![Bash](https://img.shields.io/badge/Bash_Scripting-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![ISO 27001](https://img.shields.io/badge/Security-ISO_27001-blue?style=for-the-badge)

---

## 📌 Descripción del Proyecto

El proyecto **DevCode** documenta e implementa una infraestructura híbrida segura en la nube de **Amazon Web Services (AWS)** junto con un servidor corporativo en **Red Hat Enterprise Linux 10 (RHEL 10)**. 

El objetivo principal es resolver los desafíos comunes de entornos colaborativos empresariales garantizando la **Confidencialidad, Integridad y Disponibilidad (Tríada CID)** de la información bajo los alineamientos del estándar **ISO/IEC 27001**.

---

## 📑 Tabla de Contenidos

- [📐 Arquitectura de Infraestructura](#-arquitectura-de-infraestructura)
- [☁️ Servicios AWS Utilizados](#️-servicios-aws-utilizados)
- [📂 Estructura del Repositorio](#-estructura-del-repositorio)
- [🚀 Guía de Despliegue Paso a Paso](#-guía-de-despliegue-paso-a-paso)
  - [Fase 1: Red Virtual Dedicada en AWS (VPC)](#fase-1-red-virtual-dedicada-en-aws-vpc)
  - [Fase 2: Configuración de Security Groups e Instancia (EC2)](#fase-2-configuración-de-security-groups-e-instancia-ec2)
  - [Fase 3: Gestión de Usuarios y Permisos Colaborativos](#fase-3-gestión-de-usuarios-y-permisos-colaborativos)
  - [Fase 4: Endurecimiento de Seguridad (Hardening SSH)](#fase-4-endurecimiento-de-seguridad-hardening-ssh)
  - [Fase 5: Automatización de Respaldo y Logs a S3](#fase-5-automatización-de-respaldo-y-logs-a-s3)
- [🛡️ Principios de Ciberseguridad Aplicados (ISO 27001)](#️-principios-de-ciberseguridad-aplicados-iso-27001)

---

## 📐 Arquitectura de Infraestructura

El entorno de red está diseñado en capas aisladas dentro de **AWS VPC**:

![Diagrama de Arquitectura AWS MVP](docs/evidences/AWS_MVP.png)

---

## ☁️ Servicios AWS Utilizados

| Servicio | Función y Rol en el Proyecto |
| :--- | :--- |
| **AWS VPC** | Red privada virtual segmentada en subredes pública y privada para aislar los entornos de cómputo y desarrollo. |
| **AWS Security Group** | Cortafuegos virtual a nivel de instancia para controlar el tráfico entrante y saliente permitido (SSH restringido). |
| **AWS EC2** | Instancia virtual en **RHEL 10** que funciona como servidor central de desarrollo colaborativo. |
| **AWS S3** | Almacenamiento de objetos escalable y seguro para el resguardo persistente de backups comprimidos y registros de auditoría. |
| **AWS IAM** | Control de accesos y asignación de roles para la instancia EC2, garantizando el principio de menor privilegio sin exponer credenciales estáticas. |

---

## 📂 Estructura del Repositorio

```text
devcode-hardening-aws-backup/
├── README.md                          # Documentación principal del proyecto
├── .gitignore                         # Exclusión de claves privadas (.pem) y temporales
├── configs/                           # Módulos de configuración del servidor RHEL 10
│   ├── configs.txt                    # Índice maestro de configuraciones
│   ├── 01_usuarios_y_grupos.sh        # Script de creación de usuarios y grupos
│   ├── 02_permisos_directorios.sh     # Script de permisos colaborativos y SGID (2770)
│   ├── 03_instalacion_paquetes.sh     # Script de actualización e instalación de dependencias
│   └── sshd_config                    # Políticas de endurecimiento para /etc/ssh/sshd_config
├── scripts/
└── docs/
    └── evidences/                     # Evidencias visuales y diagramas de arquitectura
        └── AWS_MVP.png                # Diagrama en formato PNG
```

---

## 🚀 Guía de Despliegue Paso a Paso

### Fase 1: Red Virtual Dedicada en AWS (VPC)
1. Crear una **VPC** dedicada con un bloque CIDR asignado (ej. `10.0.0.0/16`).
2. Configurar la segmentación de red:
   - **Subred Pública**: Para salida a Internet mediante Internet Gateway (IGW).
   - **Subred Privada**: Para alojar el servidor y recursos internos.

### Fase 2: Configuración de Security Groups e Instancia (EC2)
1. **Crear el Security Group (SG)**:
   - Definir reglas de entrada (*Inbound Rules*): Permitir tráfico **SSH (Puerto 22)** únicamente desde cualquier direccion IPv4 pública.
   - Definir reglas de salida (*Outbound Rules*): Permitir tráfico saliente necesario para actualización de paquetes y envío de respaldos a AWS S3.
2. **Lanzar Instancia EC2**:
   - Seleccionar la AMI de **Red Hat Enterprise Linux 10 (RHEL 10)**.
   - Asociar el **Security Group** previamente configurado.
   - Asignar el **Rol IAM** con permisos de escritura restringidos sobre el bucket de AWS S3.

### Fase 3: Gestión de Usuarios y Permisos Colaborativos
Ejecutar los scripts modulares para la administración de la identidad local en RHEL 10:


- Crear usuarios y grupos del proyecto: configs/01_usuarios_y_grupos.sh

- Configurar el directorio colaborativo /devcode/proyecto: configs/02_permisos_directorios.sh

### Fase 4: Endurecimiento de Seguridad (Hardening SSH)
1. Instalar las dependencias iniciales:
   ```bash
   configs/03_instalacion_paquetes.sh
   ```
2. Anexar las políticas de seguridad del archivo `configs/sshd_config` a `/etc/ssh/sshd_config`:
   - `PermitRootLogin no`: Bloquea el acceso directo como superusuario.
   - `PasswordAuthentication no`: Exige autenticación mediante pares de llaves SSH.
   - `AllowUsers administrador desarrollador tester`: Restringe el acceso solo a usuarios autorizados.
3. Reiniciar el servicio SSH:
   ```bash
   sudo systemctl restart sshd
   ```

---

## 🛡️ Principios de Ciberseguridad Aplicados (ISO 27001)

- **Confidencialidad**: Deshabilitación de acceso root directo, restricción de acceso SSH exclusivo por llave pública y filtrado de usuarios vía `AllowUsers`.
- **Integridad**: Directorio colaborativo con pertenencia de grupo forzada mediante **SGID** y permisos `2770` para prevenir accesos no autorizados de terceros.
- **Disponibilidad**: Respaldos periódicos automatizados empaquetados en `.tar.gz` con destino a **AWS S3** y trazabilidad de eventos mediante logs locales en `/var/log/devcode_backup.log`.
- **Mínimo Privilegio**: Asignación estricta de reglas en **Security Groups**, sudoers locales y uso de Roles IAM para la comunicación de la instancia EC2 con S3.
