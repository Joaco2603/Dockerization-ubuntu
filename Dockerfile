FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive

# Instalar escritorio XFCE, servidor VNC y noVNC
RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-goodies \
    xfce4-terminal \
    tigervnc-standalone-server \
    tigervnc-common \
    novnc \
    websockify \
    dbus-x11 \
    x11-xserver-utils \
    sudo \
    nano \
    curl \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Crear usuario 'ubuntu' con contraseña 'ubuntu'
RUN useradd -m -s /bin/bash ubuntu \
 && echo 'ubuntu:ubuntu' | chpasswd \
 && adduser ubuntu sudo

# Configurar VNC para el usuario (contraseña: ubuntu)
USER ubuntu
RUN mkdir -p /home/ubuntu/.vnc \
 && echo 'ubuntu' | vncpasswd -f > /home/ubuntu/.vnc/passwd \
 && chmod 600 /home/ubuntu/.vnc/passwd

# Script de inicio del entorno gráfico
RUN printf '#!/bin/bash\nexport XKL_XMODMAP_DISABLE=1\nstartxfce4\n' > /home/ubuntu/.vnc/xstartup \
 && chmod +x /home/ubuntu/.vnc/xstartup

USER root
COPY start.sh /start.sh
RUN chmod +x /start.sh

# 5901 = VNC directo | 6901 = noVNC (navegador web)
EXPOSE 5901 6901

CMD ["/start.sh"]
