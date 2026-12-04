variable "backend_image" {
  type    = string
  default = "amanilkk/eventmanager-backend:latest"
}

variable "frontend_image" {
  type    = string
  default = "amanilkk/eventmanager-frontend:latest"
}

variable "backend_api_url" {
  type    = string
  default = "http://192.168.1.6:8000"
}
variable "postgres_password" {
  type      = string
  sensitive = true
  default   = null
}
