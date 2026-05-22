# Arquitectura del laboratorio

Este laboratorio simula un flujo DevOps moderno usando herramientas reales.

## Componentes

- GitHub Actions: orquestador de CI/CD.
- Self-hosted runner: ejecuta los jobs en Ubuntu local.
- Docker: construye la imagen de la aplicación.
- Kind: cluster Kubernetes local.
- Terraform: instala plataforma base.
- Helm: empaqueta la aplicación.
- Argo CD: sincroniza el estado deseado desde Git.
- Ansible: prepara/configura la máquina local.

## Flujo

1. El developer pushea código al repo.
2. GitHub Actions detecta el cambio.
3. El runner local ejecuta los jobs.
4. CI valida app, Helm y Docker.
5. Terraform aplica infraestructura local sobre Kubernetes.
6. Argo CD despliega la app desde el Helm chart.
