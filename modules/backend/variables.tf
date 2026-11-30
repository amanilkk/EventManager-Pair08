variable "backend_image" {
  description = "Docker image for backend"
  type        = string
  default     = "amanilkk/eventmanager-backend:latest"
}

variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
  default     = "default"
}