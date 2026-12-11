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

![image alt](https://github.com/sebs-rl/proyecto-so-g08/blob/206b662aee027ea32cab3d5e3b82798da619b49c/sprint2jj/Captura%20de%20pantalla%202026-12-11%20102449.png)
  
- evidencias

![image alt](https://github.com/sebs-rl/proyecto-so-g08/blob/91ff4a38ee3453e979a884588ee2ed02b8fb2893/sprint2jj/Captura%20de%20pantalla%202026-12-11%20102625.png)
  
- Comprobar un caso exitoso y uno fallido.
  
  ![image alt](https://github.com/sebs-rl/proyecto-so-g08/blob/32fcd6bb0acad2c0b9cb6d91652152cf58863b0e/sprint2jj/Captura%20de%20pantalla%202026-12-11%20101825.png)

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
