# Checklist Avanzado de LSH

Para servidores con restricciones adicionales (entornos de producción, multi-tenant, etc.)

---

## Seguridad avanzada

| ✅ | Punto a verificar | Comando | Estado |
|----|------------------|---------|--------|
| ☐ | Logging central | `ls /var/log/` | ✅ / ❌ |
| ☐ | rotación de logs | `sudo systemctl status logrotate` | ✅ / ❌ |
| ☐ | Intrusion detection | `sudo systemctl status auditd` | ✅ / ❌ |
| ☐ | Seguridad de containers | `docker ps` | ✅ / ❌ |
| ☐ | Hardenizacion de kernel | `sysctl -a | grep kernel` | ✅ / ❌ |
| ☐ | Interdición de su ejecución de scripts no firmados | `getenforce` | ✅ / ❌ |
| ☐ | Monitoreo de cambios | `sudo systemctl status aide` | ✅ / ❌ |

---

## Principios adicionales

1. **Reducir superficie de ataque**: Asegurar que solo los puertos necesarios están abiertos
2. **Relacionar perfiles de usuario**: Usuarios con privilegios limitados
3. **Revisión periódica**: Auditar configuraciones y logs regularmente
4. **Monitoreo continuo**: Alertas de actividad sospechosa
5. **Respaldo**: Verificar respaldos periódicos

---

## Flujo de trabajo para producción

```
1. Respaldar configuración (SSH, UFW, Fail2Ban)
2. Aplicar cambios progresivos
3. Verificar cada paso
4. Revisar logs
5. Firmar la verificación
```

---

## Links de referencia

- Fail2Ban: https://fail2ban.readthedocs.io/
- Auditd: https://github.com/linux-audit/auditd
- Hardening: https://disa.mil/cybersecurity/information-assurance/information-assurance-tasks/security-support-initiative/
