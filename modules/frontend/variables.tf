variable "frontend_image" {
  description = "Docker image for frontend"
  type        = string
  default     = "amanilkk/eventmanager-frontend:latest"
}

variable "backend_api_url" {
  description = "URL of Laptop A backend (http://<IP_A>:8000)"
  type        = string
  default     = "http://100.126.198.16:8000" # <-- Remplace par l'IP réelle de Laptop A
}

variable "replicas" {
  description = "Number of frontend replicas"
  type        = number
  default     = 2
}

variable "namespace" {
  type    = string
  default = "default"
}
