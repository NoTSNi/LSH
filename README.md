# LSH - Linux Server Hardening

Skill que proporciona una guía práctica para asegurar un servidor Linux recién creado. Incluye los 5 pasos esenciales (actualización, evitar root, SSH keys, firewall, Fail2Ban), referencias, plantillas y un script de automatización.

---

## Estructura

```
LSH/
├── SKILL.md                      # Guía principal
├── reference/
│   ├── commands.md              # Comandos detallados por distro
│   ├── devops.md                # Pipeline y deploy seguro
│   └── troubleshooting.md       # Errores comunes y soluciones
├── templates/
│   ├── checklists/
│   │   ├── basic.md             # Checklist básico
│   │   └── advanced.md          # Checklist avanzado
│   └── monitoring/
│       └── fail2ban_jail.conf   # Configuración Fail2Ban
├── scripts/
│   └── harden.sh                # Script de automatización
├── examples/
│   └── nginx_fail2ban.conf      # Configuración Fail2Ban para Nginx
└── README.md                    # Este archivo
```

---

## Instalación

### Opción 1: Manual (este repositorio)

1. Descargar o clonar este repositorio:
   ```bash
   git clone https://github.com/<tu-usuario>/LSH.git
   ```

2. Copiar la carpeta `LSH` a tu ruta de habilidades de Hermes:
   ```bash
   cp -r LSH /ruta/a/hermes/skills/
   ```

3. Reinicia Hermes.

### Opción 2: Como skill de Hermes

```bash
hermes skill add LSH /ruta/a/LSH
```

---

## Uso

### Consultar el skill
```
/LSH
```

### Verificar checklist básico
```
/LSH basic
```

### Verificar checklist avanzado
```
/LSH advanced
```

### Verificar comando de referencia
```
/LSH commands
```

### Verificar troubleshooting
```
/LSH troubleshooting
```

### Ejecutar script de automatización
```bash
sudo bash LSH/scripts/harden.sh <username>
```

---

## Contenido del skill

### 1. 5 Pasos Esenciales

1. **Actualizar el sistema** - Actualizaciones y seguridad automática
2. **No usar root** - Usuario sudo y login root deshabilitado
3. **SSH con clave** - Clave pública en lugar de password
4. **Firewall UFW** - Reglas para cerrar todo y abrir solo lo necesario
5. **Fail2Ban** - Bloqueo automático de intentos fallidos

### 2. Referencia de comandos

- Actualización de sistemas (Ubuntu/Debian/RHEL)
- Creación de usuario sudo
- Configuración SSH
- Configuración UFW
- Configuración Fail2Ban

### 3. Checklist de verificación

- Básico (9 puntos)
- Avanzado (6 puntos de seguridad adicional)

### 4. Referencia de DevOps

- Flujos de trabajo para entornos de producción
- Configuración de Fail2Ban
- Fulgor de seguridad (rojo/amarillo/verde)

### 5. Troubleshooting

- Errores comunes y soluciones
- Casos de uso frecuentes
- Logs importantes

### 6. Ejemplos

- Configuración Fail2Ban para Nginx
- Jail de Fail2Ban para SSH

---

## Requisitos

- Sistema Linux (Ubuntu/Debian recomendados, RHEL/CentOS soportados)
- Acceso root (sudo)
- Internet para descargar paquetes

---

## Licencia

MIT
