# Sprint 3 – Cierre

**Grupo:** 08  
**Asignatura:** Sistemas Operativos  
**Universidad:** Universidad del Valle – Sede Yumbo  
**VM gráfica:** Pop!_OS 26.04 LTS  
**VM de consola:** AlmaLinux 10.3  
**Imagen base de Docker:** Debian 13 (Trixie)  
**Entorno de trabajo:** VirtualBox

## Introducción

Durante el Sprint 3 se desarrollarán actividades relacionadas con la creación de imágenes personalizadas mediante Docker, administración de contenedores, publicación de imágenes en Docker Hub y despliegue de aplicaciones en Kubernetes.

Las actividades se realizarán principalmente en la máquina virtual de consola AlmaLinux, aprovechando la instalación de Docker Engine realizada durante el Sprint 

Las evidencias se organizarán en el directorio evidencias/sprint3/.

---

## 1. Creación del Dockerfile

Se elaboró un Dockerfile utilizando Debian 13 (Trixie) como imagen base, de acuerdo con la distribución asignada al Grupo 08.

Se incluyeron las instrucciones necesarias para actualizar los repositorios, instalar herramientas de trabajo, crear un usuario normal y establecer su directorio de trabajo.

### Configuración realizada

- Selección de Debian 13 como imagen base.
- Instalación de Git, curl, ca-certificates, nano y herramientas de compilación.
- Creación del usuario `grupo08`.
- Configuración del directorio `/home/grupo08`.
- Ejecución del contenedor con un usuario sin privilegios de administrador.
- Configuración de Bash como terminal inicial.

### Dockerfile

```dockerfile
FROM debian:13

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    ca-certificates \
    nano \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --shell /bin/bash grupo08

WORKDIR /home/grupo08

USER grupo08

CMD ["bash"]
```

### Evidencias

![Dockerfile Debian 13](evidencias/sprint3/dockerfile/consola-dockerfile-debian13.png)

*Configuración del Dockerfile con Debian 13.*

---

## 2. Construcción de la imagen Docker

A partir del Dockerfile se construyó una imagen personalizada con el nombre `g08-debian` y la etiqueta `1.0`.

### Comando utilizado

```bash
docker build -t g08-debian:1.0 .
```

### Verificación

```bash
docker images
```

La construcción permitió generar la imagen que posteriormente se utilizó para crear y ejecutar contenedores.

### Evidencia

![Construcción de imagen Docker](evidencias/sprint3/dockerfile/consola-docker-build-imagen.png)

*Construcción de la imagen personalizada y verificación en Docker.*

---

## 3. Creación y administración de contenedores

Se realizaron pruebas de ejecución y administración de contenedores utilizando la imagen creada para el Grupo 08.

Se trabajó con la ejecución interactiva del contenedor y con comandos para consultar, detener y eliminar contenedores.

### Actividades realizadas

- Ejecución interactiva de un contenedor.
- Administración y consulta de contenedores.
- Detención de contenedores.
- Eliminación de contenedores.

### Comandos de referencia

```bash
docker run -it --name contenedor-g08 g08-debian:1.0
docker ps
docker ps -a
docker exec -it contenedor-g08 bash
docker stop contenedor-g08
docker rm contenedor-g08
```

### Evidencias

![Contenedor interactivo](evidencias/sprint3/contenedor/consola-docker-contenedor-interactivo.png)

*Ejecución interactiva de un contenedor.*

![Administración de contenedores](evidencias/sprint3/contenedor/consola-docker-administracion-contenedor.png)

*Consulta y administración de contenedores Docker.*

![Detención y eliminación](evidencias/sprint3/contenedor/consola-docker-stop-rm.png)

*Detención y eliminación de un contenedor.*

---

## 4. Publicación de la imagen en Docker Hub

Se realizó la publicación de la imagen Docker en Docker Hub para disponer de ella desde un repositorio remoto.

También se realizó el proceso de descarga de la imagen, con el propósito de comprobar su disponibilidad en el registro.

### Actividades realizadas

- Preparación de la imagen para su publicación.
- Envío de la imagen a Docker Hub.
- Verificación de la imagen publicada.
- Descarga de la imagen desde Docker Hub.
- Documentación del repositorio de la imagen.

### Comandos de referencia

```bash
docker login
docker tag g08-debian:1.0 USUARIO_DOCKERHUB/g08-debian:1.0
docker push USUARIO_DOCKERHUB/g08-debian:1.0
docker pull USUARIO_DOCKERHUB/g08-debian:1.0
```

> `USUARIO_DOCKERHUB` representa el nombre de usuario utilizado en Docker Hub.

### Evidencias

![Publicación en Docker Hub](evidencias/sprint3/dockerhub/consola-docker-hub-push.png)

*Publicación de la imagen en Docker Hub.*

![Descarga desde Docker Hub](evidencias/sprint3/dockerhub/consola-docker-hub-pull.png)

*Descarga de la imagen desde Docker Hub.*

![Imagen publicada](evidencias/sprint3/dockerhub/docker-hub-imagen-publicada.png)

*Imagen disponible en el repositorio de Docker Hub.*

![Documentación Docker Hub](evidencias/sprint3/dockerhub/docker-hub-documentacion.png)

*Documentación del repositorio de la imagen.*

---

## 5. Actividades en desarrollo

Se contempla el trabajo con Kubernetes como parte de las actividades de cierre del proyecto. Esta actividad continúa en desarrollo y se documentará cuando se completen las pruebas y se disponga de las evidencias correspondientes.

---

## Conclusión

Durante este sprint se avanzó en la creación de una imagen Docker basada en Debian 13, la construcción y administración de contenedores y la publicación de la imagen en Docker Hub. Estas actividades permitieron aplicar los conocimientos sobre contenedores y fortalecer el manejo de herramientas de virtualización y administración de sistemas. Las actividades restantes del cierre del proyecto continuarán documentándose a medida que se completen.
