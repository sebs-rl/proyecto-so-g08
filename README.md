# Proyecto Final - Sistemas Operativos

**Universidad:** Universidad del Valle  
**Sede:** Yumbo  
**Asignatura:** Sistemas Operativos  
**Semestre:** 2026-2  
**Grupo:** 08

## Descripción del proyecto

En este proyecto vamos a instalar y configurar dos máquinas virtuales con diferentes distribuciones de Linux utilizando VirtualBox. Una tendrá un entorno gráfico y la otra funcionará mediante consola.

También vamos a configurar la comunicación entre ambas máquinas mediante red y SSH, trabajar con usuarios, permisos, scripts, Docker y Kubernetes. Finalmente, vamos a documentar los procedimientos y resultados en un sitio web utilizando GitHub Pages.

## Integrantes del grupo

| Integrante | Aportes identificados |
|---|---|
| Saray Quintero Díaz | Realizó la mayor parte de las configuraciones y pruebas documentadas: recuperación de las VM, red, SSH, usuarios, permisos, firewall, scripts, procesos, Docker, Docker Hub y Kubernetes. Cargó evidencias y actualizó la documentación y el sitio. |
| Sebastián Ramírez | Creó el repositorio, el plan de trabajo, la ficha de versiones y la estructura inicial de la documentación del Sprint 1. Actualizó el registro de responsabilidades. |
| Jorge Arley Muriel | Organizó evidencias de instalación de la VM gráfica, aportó la versión inicial del Dockerfile y actualizó la documentación de los tres sprints, con evidencias de Docker en el Sprint 2. |
| Daniel Alejandro Realpe | Desarrolló la estructura visual y las páginas del sitio; documentó evidencias de la VM de consola en el Sprint 1 y organizó la documentación y las rutas de imágenes de los sprints 2 y 3. |

Los aportes se describen según el historial y las evidencias disponibles, no según el rol inicialmente asignado.

## Distribuciones asignadas

| Uso | Distribución | Versión |
|---|---|---|
| Máquina virtual gráfica | Pop!_OS | 26.04 LTS |
| Máquina virtual de consola | AlmaLinux | 10.3 Minimal (x86_64_v2) |
| Imagen base de Docker | Debian | 13 (Trixie) |

## Etapas del proyecto

- **Sprint 0 - Arranque:** creación del repositorio, plan de trabajo y ficha de versiones.
- **Sprint 1 - Montaje:** instalación de las máquinas virtuales, configuración de red, SSH e instantáneas.
- **Sprint 2 - Servicios:** configuración de usuarios, permisos, firewall, scripts, procesos y Docker.
- **Sprint 3 - Cierre:** creación de la imagen Docker, publicación en Docker Hub, Kubernetes y sitio web completo.

## Documentación

### Sprint 0 - Arranque

- [Plan de trabajo](plan/plan-de-trabajo.md): responsabilidades de los integrantes y cronograma de actividades.
- [Ficha de versiones](plan/ficha-version.md): información técnica de las distribuciones asignadas al grupo.
- [Página web del Sprint 0](docs/sprint0.html).

### Sprint 1 - Montaje

Durante la recuperación del 4 de diciembre de 2026 se corrigieron las configuraciones pendientes de las máquinas virtuales y se completaron las pruebas de funcionamiento.

- [Documentación del Sprint 1](sprint-1.md).
- [Archivo HTML del Sprint 1](docs/sprint1.html).
- [Evidencias de la máquina virtual gráfica](evidencias/maquina-virtual-grafica/).
- [Evidencias de la máquina virtual de consola](evidencias/maquina-virtual-consola/).
- [Configuración de red y pruebas de conectividad](evidencias/red/).
- [Conexión SSH](evidencias/ssh/).
- [Instantáneas](evidencias/instantaneas/).
- [Código del Sprint 1](evidencias/codigo-sprint1/).

### Sprint 2 - Servicios

- [Documentación del Sprint 2](sprint-2.md).
- [Página web del Sprint 2](docs/sprint2.html).
- [Usuarios y grupos](evidencias/sprint2/usuarios-grupos/).
- [Permisos y configuración de sudo](evidencias/sprint2/sudo-permisos/).
- [Configuración del firewall](evidencias/sprint2/firewall/).
- [Configuración de llaves SSH](evidencias/sprint2/llave-ssh/).
- [Script de organización gráfica](evidencias/sprint2/script-grafico/).
- [Script de respaldo en consola](evidencias/sprint2/script-consola/).
- [Administración de procesos](evidencias/sprint2/procesos/).
- [Instalación y configuración de Docker](evidencias/sprint2/docker/).
- [Código del Sprint 2](evidencias/sprint2/codigo-sprint2/).

### Sprint 3 - Cierre

- [Documentación del Sprint 3](sprint-3.md).
- [Página web del Sprint 3](docs/sprint3.html).
- [Construcción de la imagen Docker](evidencias/sprint3/dockerfile/).
- [Administración de contenedores](evidencias/sprint3/contenedor/).
- [Publicación y descarga de la imagen en Docker Hub](evidencias/sprint3/dockerhub/).
- [Dockerfile](Dockerfile) y [Deployment YAML](deployment.yaml).
- [Evidencias de Kubernetes](evidencias/sprint3/kubernetes/).
- [Código del Sprint 3](evidencias/sprint3/codigo-sprint3/).

## Sitio web del proyecto

- [GitHub Pages](https://sebs-rl.github.io/proyecto-so-g08/).
- [Historial de commits](https://github.com/sebs-rl/proyecto-so-g08/commits/main/).

## Objetivo

Aplicar los conocimientos adquiridos en la asignatura de Sistemas Operativos mediante la instalación, configuración y administración de sistemas Linux, el uso de herramientas de virtualización y la implementación de tecnologías de contenedores.


## Estado de los videos

- Sprint 1: Saray Quintero informó que entregó el video del Sprint 1 mediante el Campus Virtual de la universidad. No se adjuntó un enlace de video a este sitio web.
- Sprint 2: No hay video disponible para la entrega del Sprint 2. Se conservan los comandos, archivos y evidencias disponibles; estos no sustituyen el requisito audiovisual.
- Sprint 3: No hay video disponible para la entrega del Sprint 3. Las capturas y archivos publicados corresponden al trabajo técnico documentado, pero no sustituyen el video ni la sustentación.

## Declaración de uso de inteligencia artificial

Se utilizó ChatGPT como apoyo en la consulta y explicación de comandos, diagnóstico de errores, organización de evidencias, redacción y actualización de la documentación y del sitio web. Las configuraciones, ejecuciones y capturas corresponden a las pruebas realizadas en las máquinas virtuales del proyecto. No se generaron capturas de terminal ni se sustituyeron pruebas reales por imágenes de IA. Los aportes se describen a partir del historial y las evidencias disponibles.

[Conclusiones disponibles y aportes](https://sebs-rl.github.io/proyecto-so-g08/#conclusiones).
