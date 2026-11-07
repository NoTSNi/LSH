---
name: LSH
description: >
  Guía práctica para asegurar un servidor Linux recién creado.
  5 pasos esenciales: actualización, evitar root, SSH keys, firewall UFW y Fail2Ban.
  Incluye checklist, comandos, referencias profundas y script de automatización.
  Use when: crear un servidor Linux nuevo, configurar seguridad básica,
  o implementar buenas prácticas de hardening.
---

# LSH - Linux Server Hardening

## Responde antes que responder

Esta habilidad es la guía completa. Si necesitas contenido profundo (comandos CI, deploy seguro, logs, etc.), abre `references/`. Si necesitas algo reusable (checklists, plantillas), abre `templates/`. Si necesitas un script automático, abre `scripts/`.

## 5 Pasos Esenciales

### 1. Actualizar el sistema

La mayoría de ataques usan vulnerabilidades ya conocidas y parchadas.

**Comandos:**
```bash
sudo apt update && sudo apt upgrade -y
sudo apt dist-upgrade -y
```

**Seguridad automática:**
```bash
# Ubuntu/Debian
sudo apt install unattended-upgrades
sudo dpkg-reconfigure unattended-upgrades

# RHEL/CentOS
sudo yum install yum-cron
sudo systemctl enable --now yum-cron
```

**Errores comunes:**
- No instalar actualizaciones de seguridad automáticas
- Olvidar reiniciar servicios tras actualización

### 2. No usar root para login

El usuario root es el primer objetivo de cada bot. Crear un usuario con sudo es más seguro.

**Crear usuario:**
```bash
sudo adduser <usuario>
sudo usermod -aG sudo <usuario>
```

**Deshabilitar login root:**
```bash
sudo sed -i 's/^PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sudo systemctl restart sshd
```

**Verificar:**
```bash
grep PermitRootLogin /etc/ssh/sshd_config
```

**Errores comunes:**
- Olvidar añadir el usuario a `sudo`/`wheel` grupo
- No reiniciar el servicio SSH
- Permitir root por defecto sin verificar

### 3. SSH con clave, no contraseña

Los ataques de fuerza bruta intentan contraseñas comunes. Las claves SSH son invulnerables a este tipo de ataques.

**Generar clave (desde cliente):**
```bash
ssh-keygen -t ed25519 -C "tus-apuntes@email.com"
```

**Copiar clave al servidor:**
```bash
ssh-copy-id <usuario>@<server-ip>
```

**Deshabilitar password en SSH:**
```bash
sudo sed -i 's/^PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo systemctl restart sshd
```

**Verificar:**
```bash
grep PasswordAuthentication /etc/ssh/sshd_config
```

**Errores comunes:**
- No colocar passphrase a la clave
- Olvidar copiar la clave pública antes de deshabilitar passwords
- No verificar que SSH funciona antes de cerrar sesión

### 4. Habilitar firewall (UFW)

Cerrar todo y abrir solo lo necesario reduce la superficie de ataque.

**Configurar UFW:**
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp   # SSH
sudo ufw allow 80/tcp   # HTTP
sudo ufw allow 443/tcp  # HTTPS
sudo ufw enable
```

**Verificar:**
```bash
sudo ufw status verbose
```

**Errores comunes:**
- Deshabilitar SSH antes de configurar reglas → se pierde conexión
- Permitir puertos innecesarios
- No verificar estado después de habilitar

### 5. Instalar Fail2Ban

Fail2Ban bloquea automáticamente a los que intentan acceder con credenciales incorrectas.

**Instalación:**
```bash
sudo apt install fail2ban
sudo systemctl enable --now fail2ban
```

**Verificar:**
```bash
sudo fail2ban-client status
sudo fail2ban-client status sshd
```

**Errores comunes:**
- No permitir IPs de confianza
- No revisar logs de bloqueos
- No conocer la configuración de jail por defecto

## Checklist de Verificación

- [ ] Sistema actualizado (`sudo apt update && sudo apt upgrade`)
- [ ] Actualizaciones automáticas activadas
- [ ] Usuario sudo creado
- [ ] Login root deshabilitado
- [ ] SSH key configurado
- [ ] PasswordAuthentication deshabilitado
- [ ] UFW habilitado con solo puertos necesarios
- [ ] Fail2Ban instalado y activo
- [ ] Configuración de tailscale (opcional) verificada

## Referencias

- UFW: https://help.ubuntu.com/community/UFW
- Fail2Ban: https://fail2ban.readthedocs.io/
- SSH: https://www.ssh.com/academy/ssh/public-key-authentication

## ¿Cómo usar este skill? (Novedades de GitHub)

Si eres novato en GitHub y quieres subir LSH a tu cuenta:
1. Crea un repositorio en GitHub (nombre: `LSH`).
2. En Git Bash, navega al directorio de la habilidad: `cd C:/Users/JasCano/AppData/Local/hermes/skills/autonomous-ai-agents/ECC/skills/LSH`.
3. Inicializa Git: `git init`.
4. Añade todos los archivos: `git add .`.
5. Haz commit: `git commit -m "Initial commit: LSH Linux Server Hardening skill"`.
6. Conecta el repositorio remoto: `git remote add origin https://github.com/<tu-usuario>/LSH.git`.
7. Sube los cambios: `git push -u origin main`.

Para usar el skill en Hermes:
```
/LSH
```

Para ver el checklist básico:
```
/LSH basic
```

---

## Referencias

- UFW: https://help.ubuntu.com/community/UFW
- Fail2Ban: https://fail2ban.readthedocs.io/
- SSH: https://www.ssh.com/academy/ssh/public-key-authentication
