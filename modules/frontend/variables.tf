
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

variable "frontend_image" {
  description = "Docker image of the EventManager frontend"
  type        = string
  default     = "amanilkk/eventmanager-frontend:latest"
}

variable "backend_api_url" {
  description = "Backend API URL"
  type        = string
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
