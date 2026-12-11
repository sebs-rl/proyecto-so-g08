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
- docker version
  
![image alt](https://github.com/sebs-rl/proyecto-so-g08/blob/7ca3fbc20648be3ba19db51eeb7e2fd9c935e1df/sprint2jj/Captura%20de%20pantalla%202026-12-11%20122648.png)

![image alt](https://github.com/sebs-rl/proyecto-so-g08/blob/54db8365797aad35517d6b9e43167273a081ad13/sprint2jj/Captura%20de%20pantalla%202026-12-11%20131310.png)

- hello-world

![image alt](https://github.com/sebs-rl/proyecto-so-g08/blob/5453b5bcfcade7ba60c86e37fdea97e2bf8cae3b/sprint2jj/Captura%20de%20pantalla%202026-12-11%20125620.png)
  
- docker info (Docker Root Dir) y df -h /var/lib/docker
  
![image alt](https://github.com/sebs-rl/proyecto-so-g08/blob/01918e66eea6e6f71734b51ab9c2c38ebd4bc559/sprint2jj/Captura%20de%20pantalla%202026-12-11%20130427.png)

## Entregables

- Evidencias mediante capturas de pantalla.
- Comandos utilizados.
- Archivos y scripts desarrollados.
- Verificación del funcionamiento de las actividades.
