# SPRINT 2 – SERVICIOS (1, 2)

**Grupo:** 08  
**Asignatura:** Sistemas Operativos  
**Universidad:** Universidad del Valle – Sede Yumbo

## Entorno de trabajo

- **VM gráfica:** pop-os_26.04_amd64_generic_8.
- **VM de consola:** AlmaLinux.

## Actividades

### 1. Usuarios y grupos
- Crear usuarios y grupo del proyecto.
- Configurar permisos de la carpeta `/srv/proyecto`.
- Verificar accesos permitidos y denegados.

### 2. Sudo y permisos
- Configurar un usuario con sudo y otro sin sudo.
- Comprobar permisos.
- Realizar ejemplos de `chmod` y `chown`.

### 3. Firewall
- Activar el firewall.
- Permitir conexiones SSH y bloquear los demás accesos.
- Levantar un servidor en el puerto 8080.
- Verificar la conexión desde la VM gráfica.

### 4. Llave SSH y actualización
- Generar un par de llaves SSH en la VM gráfica.
- Copiar la llave pública a la VM de consola.
- Verificar el ingreso sin contraseña.
- Actualizar el sistema.

### 5. Script gráfico
- Crear un script Bash con función, condicional, ciclo y comentarios.
- Crear un lanzador `.desktop` con icono.
- Comprobar su ejecución desde el entorno gráfico.

### 6. Script de consola
- Codigo
  
#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "ERROR: Debes indicar un nombre para la copia."
    echo "Uso: $0 nombre_copia"
    exit 1
fi

NOMBRE="$1"
echo "DEBUG: El nombre recibido es: [$NOMBRE]"

if [[ -z "$NOMBRE" || "$NOMBRE" == *[!a-zA-Z0-9_-]* ]]; then
    echo "ERROR: El nombre solo puede contener letras, numeros, guiones y guiones bajos"
    exit 2
fi

ORIGEN="/srv/proyecto"
DESTINO="/var/backups"

if [ ! -d "$ORIGEN" ]; then
    echo "ERROR:No existe la carpeta $ORIGEN."
    exit 3
fi

if [ ! -r "$ORIGEN" ]; then
    echo "ERROR:No tienes permisos para leer $ORIGEN."
    exit 4
fi

if ! mkdir -p "$DESTINO"; then
    echo "ERROR: No se puedo crear $DESTINO."
    exit 5
fi

ARCHIVO="$DESTINO/${NOMBRE}_$(date +%Y%m%d_%H%M%S).tar.gz"

if tar -czf "$ARCHIVO" -C /srv proyecto && [ -s "$ARCHIVO" ]; then
    echo "EXITO: Copia de seguridad creada correctamente."
    echo "Ubicacion:$ARCHIVO"
    exit 0
else
    rm -f "$ARCHIVO"
    echo "ERROR no se puede crear la copia de seguridad."
    exit 6
fi
- evidencias
  
- Comprobar un caso exitoso y uno fallido.

### 7. Procesos
- Utilizar los comandos `ps`, `top`, `htop`, `pstree` y `pgrep`.
- Practicar `kill`, `pkill`, `nice` y `renice`.
- Identificar procesos en ejecución.

### 8. Docker Engine
- Instalar Docker Engine.
- Agregar el usuario al grupo `docker`.
- Comprobar que `docker ps` funciona sin sudo.
- Habilitar el servicio Docker.
- Ejecutar `hello-world`.
- Consultar `docker version` y `docker info`.
- Identificar Docker Root Dir.
- Consultar el almacenamiento con `df -h /var/lib/docker`.
- Explicar por qué pertenecer al grupo docker equivale a tener privilegios de administrador.

## Entregables

- Evidencias mediante capturas de pantalla.
- Comandos utilizados.
- Archivos y scripts desarrollados.
- Verificación del funcionamiento de las actividades.
