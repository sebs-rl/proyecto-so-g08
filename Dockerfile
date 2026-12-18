# Imagen base asignada al Grupo 08: Debian 13 (Trixie).
FROM debian:13

# Actualiza los repositorios e instala Git, curl, nano y las herramientas de compilación.
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    ca-certificates \
    nano \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Crea un usuario normal con su directorio personal y una terminal Bash.
RUN useradd --create-home --shell /bin/bash grupo08

# Establece el directorio de inicio del usuario.
WORKDIR /home/grupo08

# Ejecuta el contenedor sin privilegios de administrador.
USER grupo08

# Abre Bash cuando inicia el contenedor.
CMD ["bash"]
