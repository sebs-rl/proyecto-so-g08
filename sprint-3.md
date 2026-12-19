# Sprint 3 – Cierre

**Grupo:** 08  
**Asignatura:** Sistemas Operativos  
**Universidad:** Universidad del Valle – Sede Yumbo  
**VM gráfica:** Pop!_OS 26.04 LTS  
**VM de consola:** AlmaLinux 10.3  
**Imagen base de Docker:** Debian 13 (Trixie)  
**Entorno de trabajo:** VirtualBox

## Introducción

Durante el Sprint 3 se desarrollaron actividades relacionadas con la creación de imágenes personalizadas mediante Docker, administración de contenedores, publicación de imágenes en Docker Hub y despliegue de aplicaciones en Kubernetes.

Las actividades se realizaron principalmente en la máquina virtual de consola AlmaLinux, aprovechando la instalación de Docker Engine realizada durante el Sprint 2.

Las evidencias se encuentran en el directorio `evidencias/sprint3/`.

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

[Archivo Dockerfile del proyecto](Dockerfile).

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
docker run -it --name g08-prueba g08-debian:1.0 bash
docker ps
docker exec g08-prueba whoami
docker logs --tail 15 g08-prueba
docker inspect --format 'Nombre={{.Name}} Usuario={{.Config.User}} Estado={{.State.Status}}' g08-prueba
docker stop g08-prueba
docker ps -a
docker rm g08-prueba
docker ps -a
docker images
```

### Explicación de comandos

| Comando | Explicación |
|---|---|
| `docker run` | Crea un contenedor a partir de la imagen y ejecuta Bash en modo interactivo. |
| `docker ps` | Lista los contenedores activos; con -a también muestra los detenidos. |
| `docker exec` | Ejecuta un comando en un contenedor activo; whoami verifica el usuario. |
| `docker logs` | Consulta la salida registrada por el contenedor. |
| `docker inspect` | Obtiene información detallada de la configuración y el estado. |
| `docker stop` | Detiene de forma controlada el contenedor. |
| `docker rm` | Elimina el contenedor detenido, sin borrar la imagen. |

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
docker tag g08-debian:1.0 quinterosaray/g08-debian:1.0
docker push quinterosaray/g08-debian:1.0
docker logout
docker image rm g08-debian:1.0 quinterosaray/g08-debian:1.0
docker pull quinterosaray/g08-debian:1.0
docker run --rm quinterosaray/g08-debian:1.0 whoami
```

> Repositorio público: [`quinterosaray/g08-debian:1.0`](https://hub.docker.com/r/quinterosaray/g08-debian/tags).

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

## 5. Despliegue en Kubernetes

### Inicio de Minikube y verificación del nodo
```bash
minikube start
minikube kubectl -- get nodes
minikube kubectl -- get pods -A
```

![Nodo Minikube Ready y pods del sistema Running](evidencias/sprint3/kubernetes/consola-kubernetes-nodo-ready.png)

*Nodo minikube en estado Ready y pods del sistema en ejecución.*

Minikube se reanudó con el usuario normal y el controlador Docker del perfil existente. El comando de arranque inicial solicitado por la guía es minikube start --driver=docker; la prueba de reanudación disponible usó minikube start.

### Dificultad y solución: DNS

Durante el despliegue aparecieron ErrImagePull e ImagePullBackOff. La consulta de eventos mostró que el nodo no podía resolver registry-1.docker.io porque el servidor DNS 192.168.49.1 rechazaba las consultas. Se ajustó temporalmente /etc/resolv.conf dentro del nodo mediante minikube ssh, usando los servidores 1.1.1.1 y 1.0.0.1, y se verificó la resolución con getent ahostsv4. Tras recrear los pods y comprobar el rollout, las réplicas quedaron en Running. El ajuste puede perderse al reiniciar Minikube; no se verificó una solución persistente.

### Configuración del Deployment
[Consultar deployment.yaml en el repositorio](deployment.yaml)
```bash
cat deployment.yaml
```

![Contenido de deployment.yaml con dos réplicas](evidencias/sprint3/kubernetes/consola-kubernetes-deployment-yaml.png)

*Deployment g08-debian: imagen quinterosaray/g08-debian:1.0, dos réplicas y comando sleep infinity.*

### Despliegue de dos réplicas
```bash
minikube kubectl -- apply -f deployment.yaml
minikube kubectl -- rollout status deployment/g08-debian --timeout=300s
minikube kubectl -- get deployments
minikube kubectl -- get pods -o wide
```

![Deployment con dos réplicas disponibles y dos pods Running](evidencias/sprint3/kubernetes/consola-kubernetes-dos-replicas.png)

*Deployment 2/2 y ambos pods en estado Running.*

### Verificación dentro de un pod
```bash
minikube kubectl -- exec -it deployment/g08-debian -- bash
whoami
git --version
exit
```

![Terminal dentro del pod con el usuario grupo08 y Git instalado](evidencias/sprint3/kubernetes/consola-kubernetes-usuario-git.png)

*Usuario grupo08 y Git 2.47.3 dentro del pod.*

### Escalamiento a cuatro réplicas
```bash
minikube kubectl -- scale deployment/g08-debian --replicas=4
minikube kubectl -- rollout status deployment/g08-debian --timeout=180s
minikube kubectl -- get pods -o wide
```

![Cuatro pods en ejecución tras el escalamiento](evidencias/sprint3/kubernetes/consola-kubernetes-cuatro-replicas.png)

*Cuatro pods disponibles en estado Running tras el escalamiento.*

### Eliminación y recreación de un pod

El controlador del ReplicaSet asociado al Deployment comprueba el número de pods que coinciden con la etiqueta de la aplicación. Como el Deployment se escaló a cuatro réplicas, al eliminar un pod el ReplicaSet detectó que quedaban tres y creó uno nuevo para recuperar el estado deseado. El Deployment administra el ReplicaSet; el nuevo pod tiene un identificador diferente.
```bash
minikube kubectl -- get pods
minikube kubectl -- delete pod g08-debian-f496dbf98-44t6h
minikube kubectl -- get pods
```

![Listado de cuatro pods antes y después de eliminar uno](evidencias/sprint3/kubernetes/consola-kubernetes-recreacion-pod.png)

*Listado antes y después: pod terminado en 44t6h eliminado; nuevo pod rmxp2; cuatro pods Running.*

---

## 6. Código del Sprint 3

```bash
echo "YD08-4YNU" > codigo_sprint3.txt
date
cat codigo_sprint3.txt
```

### Máquina virtual de consola — AlmaLinux

![Código del Sprint 3 en g08-consola](evidencias/sprint3/codigo-sprint3/consola-codigo-sprint3.png)

### Máquina virtual gráfica — Pop!_OS

![Código del Sprint 3 en g08-grafica](evidencias/sprint3/codigo-sprint3/grafica-codigo-sprint3.png)

---

## 7. Sitio web y video

[Portada y documentación final](https://sebs-rl.github.io/proyecto-so-g08/).

No hay video disponible para la entrega del Sprint 3. Las capturas y archivos publicados corresponden al trabajo técnico documentado, pero no sustituyen el video ni la sustentación.

## Conclusión

Durante este sprint se avanzó en la creación de una imagen Docker basada en Debian 13, la construcción y administración de contenedores y la publicación de la imagen en Docker Hub y su despliegue en Kubernetes. Estas actividades permitieron aplicar los conocimientos sobre contenedores y fortalecer el manejo de herramientas de virtualización y administración de sistemas.
