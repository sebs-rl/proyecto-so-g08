
# Sprint 2 – Servicios (1 y 2)

**Grupo:** 08  
**Asignatura:** Sistemas Operativos  
**Universidad:** Universidad del Valle – Sede Yumbo  
**VM gráfica:** Pop!_OS 26.04 LTS  
**VM de consola:** AlmaLinux 10.3  
**Entorno de trabajo:** VirtualBox

## Introducción

Durante el Sprint 2 se realizaron actividades relacionadas con la administración de usuarios y grupos, gestión de permisos, configuración del firewall, conexión SSH mediante llaves, automatización de tareas con scripts Bash, administración de procesos y configuración de Docker Engine.

Las actividades se desarrollaron principalmente en la máquina virtual de consola AlmaLinux, utilizando la máquina gráfica Pop!_OS para realizar las pruebas de conexión y ejecución correspondientes.

Las evidencias se encuentran organizadas en el directorio `evidencias/sprint2/`.

---

## 1. Usuarios y grupos

Se crearon usuarios y un grupo para administrar el acceso a los recursos del proyecto.

También se configuraron los permisos de la carpeta `/srv/proyecto`, con el propósito de permitir el acceso a los usuarios autorizados y restringirlo a quienes no pertenecen al grupo correspondiente.

### Actividades realizadas

- Creación de usuarios.
- Creación del grupo del proyecto.
- Asignación de usuarios al grupo.
- Configuración de permisos sobre `/srv/proyecto`.
- Verificación de accesos permitidos y denegados.

### Comandos de verificación

```bash
id
getent group proyecto
ls -ld /srv/proyecto
```

### Evidencias

![Creación de usuarios](evidencias/sprint2/usuarios-grupos/consola-creacion-usuarios.png)

![Grupo del proyecto](evidencias/sprint2/usuarios-grupos/consola-grupo-proyecto.png)

![Permisos del proyecto](evidencias/sprint2/usuarios-grupos/consola-permisos-proyecto.png)

![Acceso permitido](evidencias/sprint2/usuarios-grupos/consola-acceso-permitido.png)

![Acceso denegado](evidencias/sprint2/usuarios-grupos/consola-acceso-denegado.png)

---

## 2. Sudo y permisos

Se configuraron los permisos administrativos para diferenciar un usuario con privilegios de sudo de otro usuario sin estos privilegios.

Además, se realizaron pruebas con los comandos `chmod` y `chown` para modificar los permisos y la propiedad de los archivos.

### Actividades realizadas

- Configuración del grupo administrativo `wheel`.
- Verificación de los privilegios de sudo.
- Comprobación del acceso administrativo permitido y denegado.
- Modificación de permisos mediante `chmod`.
- Modificación de propietarios mediante `chown`.

### Comandos de verificación

```bash
groups
getent group wheel
sudo -l
```

Ejemplos de administración de permisos:

```bash
chmod 640 archivo.txt
chown usuario archivo.txt
```

### Evidencias

![Grupo wheel](evidencias/sprint2/sudo-permisos/consola-grupo-wheel.png)

![Sudo permitido](evidencias/sprint2/sudo-permisos/consola-sudo-permitido.png)

![Sudo denegado](evidencias/sprint2/sudo-permisos/consola-sudo-denegado.png)

![Prueba chmod](evidencias/sprint2/sudo-permisos/consola-prueba-chmod.png)

![Prueba chown](evidencias/sprint2/sudo-permisos/consola-prueba-chown.png)

---

## 3. Firewall

Se configuró el firewall de AlmaLinux mediante `firewalld`, con el objetivo de controlar las conexiones entrantes y permitir los servicios necesarios para las pruebas.

Se habilitó el acceso SSH y se configuró el puerto 8080 para comprobar la comunicación entre las máquinas virtuales.

### Actividades realizadas

- Verificación del estado del firewall.
- Configuración de las reglas de acceso.
- Habilitación del servicio SSH.
- Configuración del puerto TCP 8080.
- Inicio de un servidor de prueba.
- Comprobación del acceso desde la máquina gráfica.

### Comandos utilizados

```bash
firewall-cmd --state
firewall-cmd --list-all
firewall-cmd --reload
```

### Evidencias

![Firewall configurado](evidencias/sprint2/firewall/consola-firewall-configurado.png)

![Servidor en puerto 8080](evidencias/sprint2/firewall/consola-servidor-8080.png)

![Puerto 8080 en firewall](evidencias/sprint2/firewall/consola-firewall-puerto-8080.png)

![Acceso permitido](evidencias/sprint2/firewall/grafica-firewall-acceso-permitido.png)

![Acceso bloqueado](evidencias/sprint2/firewall/grafica-firewall-acceso-bloqueado.png)

---

## 4. Llave SSH y actualización del sistema

Se generó un par de llaves SSH en la máquina gráfica y se copió la llave pública a la máquina de consola para permitir la autenticación mediante llaves, sin necesidad de introducir la contraseña del usuario en cada conexión.

También se realizó la actualización del sistema operativo de la máquina de consola.

### Actividades realizadas

- Generación del par de llaves SSH.
- Copia de la llave pública a AlmaLinux.
- Verificación de la conexión SSH sin contraseña.
- Actualización del sistema.

### Comandos utilizados

```bash
ssh-keygen -t ed25519
ssh-copy-id usuario@IP_CONSOLA
ssh usuario@IP_CONSOLA
```

Para actualizar AlmaLinux:

```bash
sudo dnf update -y
```

### Evidencias

![Generación de llaves SSH](evidencias/sprint2/llave-ssh/grafica-generacion-llaves-ssh.png)

![Copia de llave pública](evidencias/sprint2/llave-ssh/grafica-copia-llave-publica.png)

![Conexión SSH sin contraseña](evidencias/sprint2/llave-ssh/grafica-ssh-sin-contrasena.png)

![Actualización del sistema](evidencias/sprint2/llave-ssh/consola-actualizacion-sistema.png)

---

## 5. Script gráfico

Se desarrolló un script Bash para organizar archivos de texto dentro de una carpeta seleccionada por el usuario.

El script utiliza una función, un ciclo y una condición para comprobar los archivos y trasladarlos a una carpeta denominada `Textos`.

También se creó un lanzador `.desktop` para facilitar su ejecución desde el entorno gráfico.

### Funcionamiento

1. El usuario selecciona una carpeta mediante una ventana gráfica.
2. El script verifica que la carpeta seleccionada exista.
3. Se crea una subcarpeta llamada `Textos`.
4. Los archivos con extensión `.txt` se trasladan a dicha carpeta.
5. Se muestra un mensaje indicando que la organización finalizó.

### Archivos desarrollados

- `organizador.sh`
- `organizador.desktop`

### Evidencias

[Ver código del script organizador.sh](evidencias/sprint2/script-grafico/organizador.sh)

[Ver archivo organizador.desktop](evidencias/sprint2/script-grafico/organizador.desktop)

![Explorador de archivos](evidencias/sprint2/script-grafico/grafica-organizador-seleccion-carpeta.png)

El archivo del lanzador y el resultado de la organización están disponibles. La captura de la carpeta muestra el explorador de archivos, no el selector del script; no se conserva una captura que demuestre directamente la ejecución mediante el icono o lanzador gráfico.

![Resultado del organizador](evidencias/sprint2/script-grafico/grafica-organizador-resultado.png)

---

## 6. Script de consola

Se desarrolló un script Bash para realizar copias de seguridad del directorio `/srv/proyecto`.

El script recibe como argumento la carpeta de destino, crea el directorio cuando es necesario y genera un archivo comprimido llamado `proyecto.tar.gz`.

### Funcionamiento

1. Verifica que se haya proporcionado un argumento.
2. Crea el directorio de destino.
3. Ejecuta el respaldo mediante `tar`.
4. Informa si el respaldo se realizó correctamente o si ocurrió un error.

### Códigos de salida

| Código | Descripción |
|---|---|
| `0` | Respaldo realizado correctamente. |
| `1` | No se proporcionó el argumento requerido. |
| `2` | No fue posible crear el directorio de destino. |
| `3` | Ocurrió un error durante la creación del respaldo. |

### Comandos de ejecución

```bash
chmod +x respaldo.sh
./respaldo.sh /tmp/respaldo
echo $?
```

### Evidencias

[Ver código del script respaldo.sh](evidencias/sprint2/script-consola/respaldo.sh)

![Pruebas del respaldo](evidencias/sprint2/script-consola/consola-respaldo-pruebas.png)

---

## 7. Administración de procesos

Se realizaron prácticas de administración de procesos en AlmaLinux para identificar su estado, consultar información, modificar prioridades y controlar su ejecución.

### Actividades realizadas

- Consulta de procesos en ejecución.
- Visualización de procesos mediante herramientas de terminal.
- Identificación de procesos y sus identificadores PID.
- Reconocimiento de estados de los procesos.
- Ejecución de procesos en segundo plano.
- Identificación de procesos detenidos y procesos zombi.
- Finalización de procesos.
- Modificación de prioridades mediante `nice` y `renice`.

### Comandos utilizados

Consultar procesos:

```bash
ps -e -o pid,ppid,user,stat,comm
top
htop
pstree -p
pgrep -a bash
```

Controlar procesos:

```bash
jobs -l
kill PID
pkill nombre_proceso
nice -n 10 comando
renice 5 -p PID
```

### Evidencias

![Consulta de procesos](evidencias/sprint2/procesos/consola-consulta-procesos.png)

![Estados de procesos](evidencias/sprint2/procesos/consola-estados-procesos.png)

![Proceso zombi](evidencias/sprint2/procesos/consola-ejecucion-zombi.png)

![Proceso detenido](evidencias/sprint2/procesos/consola-proceso-detenido-proc.png)

![Finalización de procesos](evidencias/sprint2/procesos/consola-finalizacion-procesos.png)

![Prioridad de procesos](evidencias/sprint2/procesos/consola-prioridad-procesos.png)

---

## 8. Docker Engine

Se instaló y verificó Docker Engine en la máquina de consola, comprobando el funcionamiento del servicio, la ejecución de contenedores y la ubicación del almacenamiento utilizado por Docker.

### Actividades realizadas

- Verificación de la versión de Docker.
- Comprobación de los permisos y del funcionamiento del servicio.
- Ejecución del contenedor de prueba `hello-world`.
- Consulta de la información del motor Docker.
- Verificación del directorio de almacenamiento.
- Comprobación del espacio disponible.

### Comandos utilizados

```bash
docker version
systemctl status docker
docker run hello-world
docker info
```

Consultar la ubicación de almacenamiento:

```bash
docker info | grep "Docker Root Dir"
df -h /var/lib/docker
```

### Evidencias

![Versión y permisos de Docker](evidencias/sprint2/docker/consola-docker-version-permisos.png)

![Servicios de Docker](evidencias/sprint2/docker/consola-docker-servicios-activos.png)

![Contenedor hello-world](evidencias/sprint2/docker/consola-docker-hello-world.png)

![Almacenamiento de Docker](evidencias/sprint2/docker/consola-docker-var-ampliado.png)

![Verificación del almacenamiento](evidencias/sprint2/docker/consola-docker-verificacion-almacenamiento.png)

---

### Alcance de los permisos y documentación

Pertenecer al grupo docker permite comunicarse con el daemon de Docker sin usar sudo. En una instalación convencional, ese acceso implica privilegios equivalentes a los de root sobre el anfitrión; por eso debe limitarse a usuarios de confianza.

[Prueba de docker ps sin sudo (Sprint 3)](evidencias/sprint3/contenedor/consola-docker-administracion-contenedor.png). Referencia de instalación: [Docker para RHEL](https://docs.docker.com/engine/install/rhel/). No se conserva un registro completo del procedimiento exacto de instalación.

## 9. Código del Sprint 2

`cat ~/codigo_sprint2.txt` y `date`.

![Código consola](evidencias/sprint2/codigo-sprint2/consola-codigo-sprint2.png)

![Código gráfica](evidencias/sprint2/codigo-sprint2/grafica-codigo-sprint2.png)

## 10. Video

No hay video disponible para la entrega del Sprint 2. Se conservan los comandos, archivos y evidencias disponibles; estos no sustituyen el requisito audiovisual.

## Entregables

- Evidencias de las actividades mediante capturas de pantalla.
- Comandos utilizados para la configuración y verificación de los servicios.
- Scripts Bash desarrollados para el entorno gráfico y de consola.
- Verificación del funcionamiento de las actividades del Sprint 2.
- Documentación del trabajo realizado.

## Conclusión

Durante el Sprint 2 se desarrollaron actividades de administración de sistemas Linux, incluyendo la gestión de usuarios y grupos, configuración de permisos, control del firewall, autenticación SSH mediante llaves, automatización de tareas con scripts Bash, administración de procesos e instalación y verificación de Docker Engine.

Las pruebas y evidencias recopiladas permiten documentar el funcionamiento de las configuraciones realizadas y los conocimientos aplicados durante el desarrollo del sprint.

