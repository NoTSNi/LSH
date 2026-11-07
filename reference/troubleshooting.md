# LSH - Linux Server Hardening
## Errores comunes y soluciones

| Problema | Causa probable | Solución |
|----------|----------------|----------|
| SSH se corta tras reconfigurar | UFW bloquea puerto SSH | Comprobar `ufw status` antes de reiniciar |
| No se puede iniciar sesión con clave SSH | `PasswordAuthentication` no está deshabilitado | Revisar `/etc/ssh/sshd_config` |
| Fail2Ban no bloquea | Jail no habilitado | Ver `sudo fail2ban-client status` |
| UFW no activa | UFW no está en modo activo | Verificar `sudo ufw enable` |
| Permiso denegado para usuario sudo | Usuario no en grupo sudo | Añadir con `usermod -aG sudo <usuario>` |

---

## Casos de uso frecuentes

### Caso 1: ¿Qué hacer si pierdo la conexión SSH?

1. Ingresa por otro medio (VNC, rescue mode, etc.)
2. Revisa `/etc/ssh/sshd_config`:
   ```bash
   grep PasswordAuthentication /etc/ssh/sshd_config
   ```
3. Revisa UFW:
   ```bash
   sudo ufw status
   ```
4. Si `PasswordAuthentication no`, asegúrate que tu clave está en `authorized_keys`
5. Si UFW bloquea el puerto, añade regla:
   ```bash
   sudo ufw allow from <tu-ip> to any port 22
   ```

---

### Caso 2: ¿No puedo usar Fail2Ban?

1. Verificar paquete instalado:
   ```bash
   sudo apt list --installed | grep fail2ban
   ```
2. Verificar servicio:
   ```bash
   sudo systemctl status fail2ban
   ```
3. Verificar logs:
   ```bash
   sudo tail -f /var/log/fail2ban.log
   ```

---

### Caso 3: ¿No puedo actualizar el sistema?

1. Verificar si hay paquetes sin actualizar:
   ```bash
   sudo apt update
   sudo apt upgrade
   ```
2. Verificar espacio en disco:
   ```bash
   df -h
   ```
3. Reiniciar servicios:
   ```bash
   sudo systemctl restart systemd-resolved
   sudo systemctl restart apt-daily.service
   ```

---

### Caso 4: ¿No puedo usar sudo?

1. Verificar que el usuario está en el grupo sudo:
   ```bash
   groups <usuario>
   ```
2. Añadir al grupo:
   ```bash
   sudo usermod -aG sudo <usuario>
   ```
3. Cerrar sesión y volver a iniciar

---

### Caso 5: ¿No aparece la opción de SSH key?

1. Verificar que el cliente tiene la clave:
   ```bash
   ls -la ~/.ssh/
   ```
2. Verificar permisos:
   ```bash
   chmod 700 ~/.ssh
   chmod 600 ~/.ssh/authorized_keys
   ```
3. Verificar que la clave es válida:
   ```bash
   ssh -i ~/.ssh/id_ed25519 usuario@servidor
   ```

---

## Resumen de logs importantes

| Log | Ubicación | Importancia |
|-----|-----------|-------------|
| SSH | `/var/log/auth.log` | Conf. SSH, fallos de login |
| Firewall | `/var/log/ufw.log` | Actividad de firewall |
| Fail2Ban | `/var/log/fail2ban.log` | Bloqueos y bans |
| Sistema | `/var/log/syslog` | Actividad general |

---

## Verificación rápida

### SSH
```bash
grep PasswordAuthentication /etc/ssh/sshd_config
grep PermitRootLogin /etc/ssh/sshd_config
```

### UFW
```bash
sudo ufw status verbose
sudo ufw status numbered
```

### Fail2Ban
```bash
sudo fail2ban-client status
sudo fail2ban-client status sshd
```

### Sistema
```bash
sudo apt update && sudo apt upgrade -y
```

---

## Referencias rápidas

- Documentación UFW: https://help.ubuntu.com/community/UFW
- Fail2Ban: https://fail2ban.readthedocs.io/
- SSH: https://www.ssh.com/academy/ssh/public-key-authentication
- Ubuntu Server Guide: https://ubuntu.com/server/docs
