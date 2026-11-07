# Checklist Básico de LSH

Herramienta rápida para verificar que el servidor cumple los 5 pasos esenciales del LSH.

---

## Verificación

| ✅ | Punto a verificar | Comando | Estado |
|----|------------------|---------|--------|
| ☐ | Sistema actualizado | `sudo apt update && sudo apt upgrade -y` | ✅ / ❌ |
| ☐ | Actualizaciones automáticas | `sudo systemctl is-enabled unattended-upgrades` | ✅ / ❌ |
| ☐ | Usuario sudo creado | `id <usuario>` | ✅ / ❌ |
| ☐ | Login root deshabilitado | `grep PermitRootLogin /etc/ssh/sshd_config` | ✅ / ❌ |
| ☐ | SSH con clave configurado | `ls ~/.ssh/authorized_keys` | ✅ / ❌ |
| ☐ | PasswordAuthentication deshabilitado | `grep PasswordAuthentication /etc/ssh/sshd_config` | ✅ / ❌ |
| ☐ | UFW habilitado | `sudo ufw status verbose` | ✅ / ❌ |
| ☐ | Fail2Ban instalado | `sudo fail2ban-client status` | ✅ / ❌ |
| ☐ | Configuración de Tailscale (opcional) | `tailscale status` | ✅ / ❌ |

---

## Añadir a la lista de verificación

Si estás estandarizando el proceso, usa el siguiente formato:

```
[LSH] Verificación del servidor: <IP o hostname>
Fecha: <YYYY-MM-DD>
Responsable: <nombre>
Estado: ⬜ Pendiente / ⬜ En progreso / ⬜ Completado

Puntos verificados:
1. [ ] Actualizando sistema
2. [ ] Añadiendo usuario sudo
3. [ ] Configurando SSH key
4. [ ] Deshabilitando root
5. [ ] Habilitando UFW
6. [ ] Instalando Fail2Ban
7. [ ] Verificando conexión

Resultado: ⬜ Aprobado / ⬜ Revisar
Firmado: <nombre>
```

---

## Links de referencia

- Documentación UFW: https://help.ubuntu.com/community/UFW
- Fail2Ban: https://fail2ban.readthedocs.io/
- SSH: https://www.ssh.com/academy/ssh/public-key-authentication
