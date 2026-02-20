# 🖥️ Ubuntu VM con Docker (XFCE + noVNC)

Levanta una máquina Ubuntu con escritorio gráfico accesible desde el **navegador** o un **cliente VNC**, sin necesidad de VirtualBox ni VMware.

---

## 📁 Estructura del proyecto

```
.
├── Dockerfile        # Imagen Ubuntu con XFCE + VNC
├── docker-compose.yml
├── start.sh          # Script de arranque del escritorio
├── shared/           # Carpeta compartida PC ↔ Ubuntu
└── readme.md
```

---

## 🚀 Levantar la máquina

```powershell
# Primera vez: construir la imagen (tarda unos minutos)
docker compose up --build -d

# Las siguientes veces
docker compose up -d
```

---

## 🌐 Acceder al escritorio (como máquina virtual)

### Opción 1 — Navegador web (más fácil, sin instalar nada)

Abre en tu navegador:

```
http://localhost:6901/vnc.html
```

- Haz clic en **Connect**
- Contraseña: `ubuntu`

### Opción 2 — Cliente VNC (RealVNC, TigerVNC, etc.)

Conéctate a:

```
localhost:5901
```

- Contraseña: `ubuntu`

---

## 👤 Credenciales del sistema

| Campo | Valor |
|-------|-------|
| Usuario | `ubuntu` |
| Contraseña | `ubuntu` |
| Resolución | 1280 × 720 |

> ⚠️ Cambia la contraseña después del primer acceso ejecutando `passwd` dentro del contenedor.

---

## 📂 Carpeta compartida

Todo lo que pongas en `./shared/` (en tu PC) aparece en `/shared/` dentro de Ubuntu y viceversa.

---

## 🛑 Detener / eliminar la máquina

```powershell
# Detener (mantiene los datos)
docker compose stop

# Eliminar todo (incluye volúmenes y datos)
docker compose down -v
```
