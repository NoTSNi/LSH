# LSH - Linux Server Hardening
## Referencia rápida de comandos

Esta referencia complementa el archivo `SKILL.md` principal. Contiene todos los comandos organizados por tarea y distribución.

---

## Actualización del sistema

### Ubuntu / Debian
```bash
sudo apt update
sudo apt upgrade -y
sudo apt dist-upgrade -y
sudo apt autoremove -y
```

### RHEL / CentOS / AlmaLinux
```bash
sudo dnf check-update
sudo dnf upgrade -y
sudo dnf autoremove -y
```

**Seguridad automática:**

| Distro | Paquete | Configuración |
|--------|---------|---------------|
| Ubuntu/Debian | `unattended-upgrades` | `sudo dpkg-reconfigure unattended-upgrades` |
| RHEL/CentOS | `yum-cron` | `sudo systemctl enable --now yum-cron` |

---

## Crear usuario sudo

### Ubuntu/Debian
```bash
sudo adduser <usuario>
sudo usermod -aG sudo <usuario>
```

### RHEL/CentOS/AlmaLinux
```bash
sudo adduser <usuario>
sudo usermod -aG wheel <usuario>
```

### Verificar pertenencia al grupo
```bash
groups <usuario>
```

---

## SSH - Clave pública

### Generar clave en cliente
```bash
ssh-keygen -t ed25519 -C "tu.email@ejemplo.com"
```

**Opciones de `ssh-keygen`:**
| Flag | Significado |
|------|-------------|
| `-t ed25519` | Algoritmo de clave |
| `-C "comentario"` | Identificador del usuario |

### Copiar clave al servidor
```bash
ssh-copy-id usuario@ip-servidor
```

### Verificar clave copiada
```bash
cat ~/.ssh/authorized_keys
```

---

## SSH - Bloquear password

### Comprobar configuración actual
```bash
grep PasswordAuthentication /etc/ssh/sshd_config
```

### Deshabilitar
```bash
sudo sed -i 's/^PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo systemctl restart sshd
```

### Verificar cambio
```bash
grep PasswordAuthentication /etc/ssh/sshd_config
```

---

## SSH - Bloquear root

### Comprobar configuración actual
```bash
grep PermitRootLogin /etc/ssh/sshd_config
```

### Deshabilitar
```bash
sudo sed -i 's/^PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sudo systemctl restart sshd
```

### Verificar cambio
```bash
grep PermitRootLogin /etc/ssh/sshd_config
```

---

## Firewall - UFW

### Configurar reglas básicas
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp   # SSH
sudo ufw allow 80/tcp   # HTTP
sudo ufw allow 443/tcp  # HTTPS
sudo ufw enable
```

### Verificar estado
```bash
sudo ufw status verbose
```

### Deshabilitar (solo para pruebas)
```bash
sudo ufw disable
```

### Reglas adicionales
```bash
sudo ufw allow from 192.168.1.0/24 to any port 22
sudo ufw deny 23/tcp    # Bloquear Telnet
sudo ufw delete allow 8080/tcp  # Eliminar regla de puerto 8080
```

---

## Fail2Ban

### Instalación
```bash
sudo apt install fail2ban
sudo systemctl enable --now fail2ban
```

### Verificar estado
```bash
sudo fail2ban-client status
sudo fail2ban-client status sshd
```

### Ver logs de bloqueos
```bash
sudo tail -f /var/log/auth.log
sudo fail2ban-client get sshd logtarget
```

### Reiniciar Fail2Ban
```bash
sudo systemctl restart fail2ban
```

### Ver configuración de jail
```bash
sudo ls /etc/fail2ban/jail.conf.d/
sudo cat /etc/fail2ban/jail.local
```

---

## Comprobación rápida

```bash
# Sistema actualizado
sudo apt update && sudo apt upgrade -y

# Usuario sudo
groups <usuario>

# SSH configurado
grep -E "PasswordAuthentication|PermitRootLogin" /etc/ssh/sshd_config

# Firewall
sudo ufw status verbose

# Fail2Ban
sudo fail2ban-client status
```

---

## Resumen de puertos recomendados

| Puerto | Protocolo | Servicio | ¿Necesario? |
|--------|-----------|----------|-------------|
| 22 | TCP | SSH | Sí |
| 80 | TCP | HTTP | Sí (si tiene web) |
| 443 | TCP | HTTPS | Sí (si tiene web SSL) |
| 3306 | TCP | MySQL/MariaDB | Solo si lo necesita |
| 5432 | TCP | PostgreSQL | Solo si lo necesita |
| 25 | TCP | SMTP | Solo si tiene correo |
