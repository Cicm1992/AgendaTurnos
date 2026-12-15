
# AgendaTurnos

## Descripción del proyecto

AgendaTurnos es un portal web de información y solicitud
de horas médicas desarrollado como proyecto académico
para la asignatura DevOps de Ingeniería en Informática
del Instituto Profesional IACC, Semana 8, año 2026.

El proyecto tiene como objetivo implementar un pipeline
CI/CD que permita automatizar la construcción, las pruebas,
el despliegue controlado y la verificación de un servicio web.

## Características

- Portal web estático desarrollado con HTML y CSS.
- Información de especialidades médicas.
- Horarios de atención simulados.
- Formulario demostrativo de solicitud de horas médicas.
- Página de verificación del servicio.
- Servidor web Nginx mediante Docker.
- Despliegue local mediante Docker Compose.
- Automatización mediante GitHub Actions.
- Monitoreo mediante Docker Logs y Docker Stats.

## Tecnologías utilizadas

- HTML5
- CSS3
- Nginx
- Docker
- Docker Compose
- Git
- GitHub
- GitHub Actions
- Visual Studio Code

## Estructura del proyecto

    AgendaTurnos/
    ├── .github/
    │   └── workflows/
    │       └── ci-cd.yml
    ├── src/
    │   ├── index.html
    │   ├── styles.css
    │   └── verificacion.html
    ├── Dockerfile
    ├── compose.yaml
    ├── .gitignore
    └── README.md

## Requisitos previos

- Git instalado.
- Docker Desktop instalado y en ejecución.
- Docker Compose disponible.
- Visual Studio Code u otro editor de código.
- Navegador web.

## Ejecución local

Desde la carpeta principal del proyecto, validar la
configuración de Docker Compose:

    docker compose config

Construir la imagen del servicio:

    docker compose build

Iniciar el contenedor:

    docker compose up -d

Verificar el estado del contenedor:

    docker compose ps

## Acceso al portal

Página principal:

http://localhost:8080

Página de verificación:

http://localhost:8080/verificacion.html

## Verificación mediante PowerShell

    curl.exe -i http://localhost:8080/

    curl.exe -i http://localhost:8080/verificacion.html

## Monitoreo del servicio

Consultar los registros del contenedor:

    docker logs agendaturnos-web

Consultar las métricas de consumo de recursos:

    docker stats --no-stream agendaturnos-web

## Detención del servicio

Para detener y eliminar el contenedor:

    docker compose down

## Pipeline CI/CD

El pipeline se organiza en tres trabajos principales:

1. Build: construcción de la imagen Docker.
2. Test: comprobación del contenido y las rutas del portal.
3. Deploy: despliegue controlado en un entorno simulado.

El despliegue depende de la aprobación de las pruebas
y se ejecuta únicamente mediante push a la rama main.

## Seguridad y privacidad

Este proyecto utiliza exclusivamente información simulada
con fines académicos.

El formulario no almacena datos personales ni genera
reservas médicas reales.

No se deben publicar credenciales, contraseñas, tokens
ni información personal en el repositorio.

## Contexto académico

- Institución: Instituto Profesional IACC.
- Carrera: Ingeniería en Informática.
- Asignatura: DevOps.
- Semana: 8.
- Unidad: 3.
- Año: 2026.

Proyecto desarrollado exclusivamente con fines académicos.

## Validación de cambios mediante Pull Request

Los cambios realizados en ramas secundarias deben ser
validados mediante GitHub Actions antes de integrarse
en la rama principal main.

El pipeline ejecuta automáticamente los jobs Build y Test
cuando se genera un Pull Request.

El job Deploy se ejecuta únicamente cuando se realiza
un push sobre la rama principal main.

Este mecanismo permite controlar la calidad de los cambios
y evitar despliegues de versiones que no hayan superado
las pruebas automatizadas.