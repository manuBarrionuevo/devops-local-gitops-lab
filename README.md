# DevOps Local GitOps Lab

Laboratorio DevOps local usando:

- GitHub Actions self-hosted runner
- Docker
- Kubernetes con Kind
- Terraform
- Helm
- Argo CD
- Ansible
- Node.js app simple

## Objetivo

Este proyecto simula un flujo DevOps real pero 100% local.

El flujo principal es:

1. Push al repositorio personal de GitHub.
2. GitHub Actions corre en un self-hosted runner instalado en Ubuntu.
3. CI valida la app y construye la imagen Docker.
4. La imagen se carga dentro del cluster Kind.
5. Terraform instala Argo CD en Kubernetes.
6. Argo CD despliega la app usando Helm.

## Arquitectura

```text
GitHub Repo
   |
   | push
   v
GitHub Actions Self-Hosted Runner
   |
   | docker build / terraform apply / kubectl apply
   v
Ubuntu local
   |
   v
Kind Kubernetes Cluster
   |
   v
Argo CD
   |
   v
Helm chart devops-app
```

## Requisitos locales

- Ubuntu
- Docker
- Git
- GitHub CLI opcional
- Terraform
- Kubectl
- Helm
- Kind
- Ansible

## Crear cluster local

```bash
./scripts/bootstrap-kind.sh
```

## Probar app localmente

```bash
./scripts/local-test.sh
```

## Cargar imagen Docker dentro de Kind

```bash
./scripts/load-image-to-kind.sh
```

## Instalar Argo CD con Terraform

```bash
cd terraform
terraform init
terraform plan
terraform apply
```

## Aplicar app de Argo CD

```bash
kubectl apply -f argocd/application.yaml
```

## Acceder a Argo CD

```bash
kubectl port-forward svc/argocd-server -n argocd 8080:443
```

Password inicial:

```bash
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d && echo
```

Usuario:

```text
admin
```

URL:

```text
https://localhost:8080
```

## Acceder a la app

```bash
kubectl port-forward svc/devops-app -n dev 3000:3000
```

Abrir:

```text
http://localhost:3000
```
