#!/usr/bin/env bash
# LSH - Script de Hardening Automático
# Versión básica: actualiza, crea usuario, configura SSH, UFW y Fail2Ban
# Uso: sudo bash harden.sh <username>

set -euo pipefail

# Verificar si se ejecuta como root
if [[ $EUID -ne 0 ]]; then
    echo "Este script debe ejecutarse como root (sudo)."
    exit 1
fi

# Verificar argumentos
if [[ $# -lt 1 ]]; then
    echo "Uso: $0 <username>"
    exit 1
fi

USERNAME="$1"

# Confirmación
echo "=== Script de Hardening Automático ==="
echo "Usuario a crear: $USERNAME"
read -p "¿Continuar? (s/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Ss]$ ]]; then
    echo "Abortado."
    exit 0
fi

# 1. Actualizar sistema
echo "[1/8] Actualizando sistema..."
apt update && apt upgrade -y
echo "  ✓ Sistema actualizado"

# 2. Crear usuario
echo "[2/8] Creando usuario $USERNAME..."
adduser "$USERNAME"
usermod -aG sudo "$USERNAME"
echo "  ✓ Usuario creado"

# 3. Configurar SSH
echo "[3/8] Configurando SSH..."
sed -i 's/^PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sed -i 's/^PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
systemctl restart ssh
echo "  ✓ SSH reconfigurado"

# 4. Habilitar UFW
echo "[4/8] Habilitando firewall UFW..."
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp
ufw enable
echo "  ✓ UFW habilitado"

# 5. Instalar Fail2Ban
echo "[5/8] Instalando Fail2Ban..."
apt install fail2ban -y
systemctl enable --now fail2ban
echo "  ✓ Fail2Ban instalado"

# 6. Actualizaciones automáticas
echo "[6/8] Configurando actualizaciones automáticas..."
apt install unattended-upgrades -y
dpkg-reconfigure unattended-upgrades
echo "  ✓ Actualizaciones automáticas activadas"

# 7. Verificar configuración
echo "[7/8] Verificando configuración..."
grep PasswordAuthentication /etc/ssh/sshd_config
grep PermitRootLogin /etc/ssh/sshd_config
ufw status verbose
fail2ban-client status

# 8. Confirmar conexión
echo ""
echo "=== Verificación de conexión SSH ==="
echo "Prueba la conexión desde otra sesión:"
echo "  ssh $USERNAME@<ip-servidor>"
echo ""
echo "Si la conexión falla, revisa:"
echo "  - /etc/ssh/sshd_config"
echo "  - UFW rules"
echo "  - Logs: /var/log/auth.log"

echo ""
echo "=== ✔️ Hardening completado ==="
