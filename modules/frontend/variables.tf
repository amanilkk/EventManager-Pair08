
variable "kubeconfig_path" {
  description = "Path to Kubernetes configuration file"
  type        = string
  default     = "~/.kube/config"
}

variable "app_name" {
  description = "Frontend application name"
  type        = string
  default     = "eventmanager-frontend"
}

variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
  default     = "default"
}

variable "replicas" {
  description = "Number of frontend replicas"
  type        = number
  default     = 2
}

variable "image" {
  description = "Frontend Docker image"
  type        = string
  default     = "nginx:1.27-alpine"
}

variable "container_port" {
  description = "Frontend container port"
  type        = number
  default     = 80
}

variable "service_port" {
  description = "Frontend service port"
  type        = number
  default     = 80
}

variable "service_type" {
  description = "Kubernetes service type"
  type        = string
  default     = "NodePort"
}
