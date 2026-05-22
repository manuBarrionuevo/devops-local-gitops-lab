# Comandos útiles

## Kubernetes

```bash
kubectl get nodes
kubectl get ns
kubectl get pods -A
kubectl get svc -A
```

## Kind

```bash
kind get clusters
kind delete cluster --name devops-lab
kind load docker-image devops-local-gitops-app:1.0.0 --name devops-lab
```

## Terraform

```bash
cd terraform
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
```

## Helm

```bash
helm lint helm/devops-app
helm template devops-app helm/devops-app
```

## Argo CD

```bash
kubectl get applications -n argocd
kubectl describe application devops-app -n argocd
```
