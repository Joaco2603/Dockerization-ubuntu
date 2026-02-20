#!/bin/bash
set -e

# Limpiar sesiones VNC anteriores
su - ubuntu -c "vncserver -kill :1" 2>/dev/null || true
rm -f /tmp/.X1-lock /tmp/.X11-unix/X1 2>/dev/null || true

# Iniciar servidor VNC en display :1 (resolución 1280x720)
su - ubuntu -c "vncserver :1 -geometry 1280x720 -depth 24 -localhost no"

echo "✅ VNC disponible en el puerto 5901"
echo "✅ Navegador disponible en http://localhost:6901/vnc.html"

# Iniciar noVNC (puente websocket → VNC)
websockify --web /usr/share/novnc/ 6901 localhost:5901
