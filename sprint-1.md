
# Sprint 1 | Montaje de máquinas virtuales

- **Grupo:** 08.
- **Asignatura:** Sistemas Operativos.
- **Universidad:** Universidad del Valle, sede Yumbo.
- **Distribución gráfica:** Pop!_OS 26.04 LTS.
- **Distribución de consola:** AlmaLinux 10.3.
- **Puntos del sprint:** VM gráfica, VM de consola, red, SSH e instantáneas.

Las evidencias actualizadas corresponden a la recuperación del Sprint 1 realizada el 4 de diciembre de 2026.

## 1. VM gráfica (g08-grafica)

### Pop!_OS

Para la máquina virtual gráfica utilizamos Pop!_OS 26.04 LTS, una distribución de Linux que cuenta con el entorno de escritorio COSMIC, el cual permite interactuar con el sistema mediante ventanas, aplicaciones y una terminal.

La máquina virtual fue creada en VirtualBox con el nombre `g08-grafica` y un disco virtual de 25 GiB. Durante la instalación realizamos el particionado manual del disco para separar los archivos del sistema operativo de los archivos personales del usuario.

Durante la recuperación se corrigió el hostname del sistema a `g08-grafica` y se verificó el funcionamiento de las aplicaciones instaladas.

### Particiones del disco

| Partición | Tamaño | Justificación |
|---|---|---|
| `/` | 13,3 GiB | Espacio destinado al sistema operativo y los programas instalados. |
| Swap | 2 GiB | Memoria de intercambio que sirve de apoyo a la memoria RAM. |
| `/home` | 9,7 GiB | Espacio independiente para los archivos personales y configuraciones del usuario. |

### Particionado manual

![Particionado manual](evidencias/maquina-virtual-grafica/particionado.png)

### Versión del sistema y hostname

![Versión y hostname](evidencias/maquina-virtual-grafica/grafica-version-hostname.png)

### Verificación del almacenamiento

Comandos utilizados:

- `date`
- `lsblk`
- `df -h`
- `cat /etc/fstab`

![Verificación del particionado](evidencias/maquina-virtual-grafica/grafica-particionado-verificado.png)

Durante la recuperación se liberaron aproximadamente 4 GiB de la partición raíz mediante la eliminación de un archivo swap adicional, conservando la partición swap original.

![Corrección del almacenamiento](evidencias/maquina-virtual-grafica/grafica-correccion-almacenamiento.png)

### Navegadores instalados

Se verificó el funcionamiento de Firefox y Chromium.

![Navegadores](evidencias/maquina-virtual-grafica/grafica-navegadores-verificados.png)

### Editores de texto

Se verificó el funcionamiento de GNU Nano y Visual Studio Code mediante la creación y apertura de un mismo archivo de texto llamado evidencia.txt.

![Editores](evidencias/maquina-virtual-grafica/grafica-editores-verificados.png)

![Versiones de los editores](evidencias/maquina-virtual-grafica/grafica-editores-versiones.png)

## 2. VM de consola (g08-consola)

### AlmaLinux

Durante la recuperación se realizó una nueva instalación de AlmaLinux 10.3, utilizando la imagen minimal para la arquitectura x86_64_v2.

Se seleccionó la instalación mínima, sin entorno gráfico, y se configuró el hostname `g08-consola`.

La máquina cuenta con 4 GiB de memoria RAM, dos procesadores virtuales y un disco virtual de 25 GiB.

### Particionado manual

| Partición | Tamaño | Justificación |
|---|---|---|
| `/` | 10 GiB | Almacena el sistema operativo y las herramientas instaladas. |
| `/home` | 3 GiB | Almacena los archivos personales del usuario. |
| `/var` | 8 GiB inicialmente; 16 GiB desde el 18/12/2026 | Almacena registros, datos variables y archivos de servicios como Docker. |
| `/boot` | 1 GiB | Almacena el kernel y los archivos necesarios para el arranque. |
| Swap | 2 GiB | Sirve como memoria de intercambio. |
| BIOS Boot | 1 MiB | Permite el arranque mediante GRUB en un disco GPT con BIOS. |

![Particionado manual](evidencias/maquina-virtual-consola/consola-particionado-manual.png)

![Resumen del particionado](evidencias/maquina-virtual-consola/consola-resumen-particionado.png)

### Instalación y verificación

![Resumen de instalación](evidencias/maquina-virtual-consola/consola-resumen-instalacion.png)

![Instalación completada](evidencias/maquina-virtual-consola/consola-instalacion-completada.png)

![Verificación del sistema](evidencias/maquina-virtual-consola/consola-verificacion-sistema.png)

Comandos utilizados para verificar el almacenamiento:

- `date`
- `lsblk`
- `df -h`
- `cat /etc/fstab`

![Verificación de particiones](evidencias/maquina-virtual-consola/consola-verificacion-particiones.png)

### Herramientas instaladas

Se instalaron y comprobaron las cinco herramientas solicitadas: make, rsync, curl, git y wget.

![Versiones de las herramientas](evidencias/maquina-virtual-consola/consola-versiones-herramientas.png)

#### Make

Se creó un Makefile y se ejecutó el comando `make` para comprobar su funcionamiento.

![Prueba de make](evidencias/maquina-virtual-consola/consola-prueba-make.png)

#### Rsync

Se sincronizó un archivo entre dos directorios mediante `rsync -av origen/ destino/`.

![Prueba de rsync](evidencias/maquina-virtual-consola/consola-prueba-rsync.png)

#### Curl

Se realizó una solicitud HTTP mediante `curl -I https://example.com`, obteniendo una respuesta exitosa.

![Prueba de curl](evidencias/maquina-virtual-consola/consola-prueba-curl.png)

#### Git

Se inicializó un repositorio local mediante `git init`, se agregó un archivo con `git add` y se verificó su estado mediante `git status`.

![Prueba de git](evidencias/maquina-virtual-consola/consola-prueba-git.png)

#### Wget

Se descargó una página web mediante `wget https://example.com --output-document=ejemplo.html` y se verificó el archivo descargado.

![Prueba de wget](evidencias/maquina-virtual-consola/consola-prueba-wget.png)

## 3. Red

Cada máquina virtual cuenta con dos adaptadores de red:

- Adaptador 1: NAT, para acceder a internet.
- Adaptador 2: solo anfitrión, para permitir la comunicación entre las máquinas virtuales.

### Configuración de los adaptadores

![Configuración de consola](evidencias/red/consola-configuracion-red.png)

![Configuración de gráfica](evidencias/red/grafica-configuracion-red.png)

### Direcciones IP

| Máquina virtual | Interfaz NAT | Interfaz solo anfitrión |
|---|---|---|
| g08-grafica | 10.0.2.15 | 192.168.56.102 |
| g08-consola | 10.0.2.15 | 192.168.56.101 |

Las direcciones corresponden a las asignadas durante las pruebas.

Comandos utilizados: `date` e `ip a`.

![IP de consola](evidencias/red/consola-direccion-ip.png)

![IP de gráfica](evidencias/red/grafica-direccion-ip.png)

### Comunicación bidireccional

Desde la máquina gráfica:

```bash
ping -c 4 192.168.56.101
```

![Ping de gráfica a consola](evidencias/red/grafica-ping-consola.png)

Desde la máquina de consola:

```bash
ping -c 4 192.168.56.102
```

![Ping de consola a gráfica](evidencias/red/consola-ping-grafica.png)

En ambas pruebas se enviaron y recibieron cuatro paquetes, obteniendo un 0 % de pérdida. Esto demuestra que existe comunicación entre las dos máquinas virtuales.

## 4. SSH

Se verificó que el servidor OpenSSH estuviera instalado, habilitado y activo en AlmaLinux.

Comandos utilizados:

```bash
rpm -q openssh-server
systemctl status sshd --no-pager
```

![Servidor SSH](evidencias/ssh/consola-servidor-ssh.png)

Desde Pop!_OS se estableció una conexión remota hacia AlmaLinux utilizando:

```bash
ssh grupo08@192.168.56.101
```

![Conexión SSH](evidencias/ssh/grafica-conexion-ssh.png)

Dentro de la sesión remota se ejecutaron los siguientes comandos:

```bash
hostname
whoami
date
pwd
```

![Verificación de sesión remota](evidencias/ssh/grafica-verificacion-ssh.png)

Los resultados permitieron comprobar que la sesión correspondía al usuario `grupo08` de la máquina `g08-consola`.

## 5. Instantáneas

Se creó una instantánea llamada `instalacion-limpia` en cada máquina virtual, con ambas máquinas apagadas y después de completar las configuraciones de la recuperación.

Estas instantáneas permiten recuperar el estado de las máquinas antes de continuar con el Sprint 2.

### Máquina gráfica

![Instantánea gráfica](evidencias/instantaneas/grafica-instantanea.png)

### Máquina de consola

![Instantánea consola](evidencias/instantaneas/consola-instantanea.png)

## 6. Código del Sprint 1

El código asignado al grupo 08 fue almacenado en el directorio personal del usuario principal de ambas máquinas virtuales.

Comandos utilizados:

```bash
echo "YD08-CKSU" > ~/codigo_sprint1.txt
cat ~/codigo_sprint1.txt
date
```

### Máquina gráfica

![Código en gráfica](evidencias/codigo-sprint1/grafica-codigo-sprint1.png)

### Máquina de consola

![Código en consola](evidencias/codigo-sprint1/consola-codigo-sprint1.png)

## 7. Video de sustentación

Saray Quintero informó que entregó el video del Sprint 1 mediante el Campus Virtual de la universidad. No se adjuntó un enlace de video a este sitio web.

## 8. Conclusión

Durante la recuperación del Sprint 1 se corrigieron las configuraciones pendientes de las máquinas virtuales, se realizó el particionado manual de AlmaLinux, se verificaron las herramientas solicitadas y se comprobó la comunicación entre ambas máquinas mediante ping y SSH.

También se crearon las instantáneas y se almacenó el código correspondiente al grupo 08 en ambas máquinas virtuales.


**Actualización posterior:** [evidencia de la ampliación de `/var` a 16 GiB](evidencias/sprint2/docker/consola-docker-var-ampliado.png), realizada el 18 de diciembre de 2026.
