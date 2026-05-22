variable "kubeconfig_path" {
  description = "Path to local kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "argocd_namespace" {
  description = "Namespace where Argo CD will be installed"
  type        = string
  default     = "argocd"
}

variable "app_namespace" {
  description = "Namespace where the application will run"
  type        = string
  default     = "dev"
}
