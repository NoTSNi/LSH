# LSH - Linux Server Hardening
## Pipeline y Deploy Seguro

Esta referencia cubre el flujo de trabajo para entornos de producción: cómo aplicar la hardenización de forma segura sin romper la conexión SSH.

---

## Semáforo de seguridad

Antes de ejecutar cualquier cambio crítico, pregunta:

| Semáforo | Significado | Acción |
|----------|-------------|--------|
| 🟢 Verde | Cambios de configuración | Proceder normalmente |
| 🟡 Amarillo | Cambios que pueden cortar conexión | Verificar SSH antes y después |
| 🔴 Rojo | Cambios destructivos | Pedir confirmación explícita |

---

## Deploy seguro paso a paso

### Fase 1: Preparación
1. Hacer copia de seguridad de la configuración actual
2. Asegurar acceso SSH con clave desde una sesión estable
3. Verificar que el servidor responda correctamente

```bash
# Copia de seguridad de configuración SSH
sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak.$(date +%Y%m%d)

# Copia de seguridad de firewall
sudo ufw status numbered > firewall-backup.txt
```

### Fase 2: Cambios progresivos
1. Actualizar sistema
2. Crear usuario sudo
3. Configurar SSH
4. Reiniciar SSH **desde la misma sesión** antes de cerrar

### Fase 3: Verificación
1. Verificar que SSH sigue respondiendo
2. Probar conexión desde otra sesión
3. Verificar firewall y Fail2Ban

---

## Checklist antes de cerrar sesión

```
[ ] 1. SSH con clave funciona
[ ] 2. PasswordAuthentication = no
[ ] 3. PermitRootLogin = no
[ ] 4. UFW habilitado correctamente
[ ] 5. Fail2Ban activo
[ ] 6. Logs verificados
```

Si alguna línea no está verificada, NO cierras sesión.

---

## Workflows recomendados

### Workflow 1: Servidor VPS nuevo
```
1. Crear servidor (VPS)
2. Ingresar como root
3. Crear usuario sudo
4. Configurar SSH key
5. Deshabilitar root
6. Habilitar UFW
7. Instalar Fail2Ban
8. Verificar conexión
```

### Workflow 2: Servidor existente
```
1. Respaldar configuración
2. Aplicar Cambios progresivos
3. Verificar cada paso
4. Revisar logs
```

### Workflow 3: Servidor con Apache/Nginx
```
1. Seguir flujo básico
2. Ajustar UFW para puertos del webserver
3. Verificar Fail2Ban para HTTP
```

---

## Configuración básica de Fail2Ban

### archivo `/etc/fail2ban/jail.local`
```ini
[sshd]
enabled = true
port = ssh
filter = sshd
logpath = /var/log/auth.log
maxretry = 3
bantime = 3600
findtime = 600
destempty = false
```

### Parámetros importantes

| Parámetro | Significado | Recomendación |
|-----------|-------------|---------------|
| `maxretry` | Intentos permitidos | 3-5 |
| `bantime` | Tiempo de bloqueo (seg) | 3600 (1h) |
| `findtime` | Ventana temporal (seg) | 600 (10m) |
| `ignoreip` | IPs a ignorar | 127.0.0.1/8 |

---

## Notas de seguridad

1. **Nunca** deshabilites SSH por telnet
2. **Seguir** la regla de "verificar SSH antes de cerrar sesión"
3. **Revisar** logs periódicamente
4. **Actualizar** Fail2Ban para proteger contra nuevos ataques
5. **Revisar** los bloqueos con `fail2ban-client status`

---

## Referencias

- Fail2Ban: https://fail2ban.readthedocs.io/
- UFW: https://help.ubuntu.com/community/UFW
- SSH: https://www.ssh.com/academy/ssh/public-key-authentication
- Hardening: https://disa.gov/linux-hardening
