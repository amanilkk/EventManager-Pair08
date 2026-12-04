
variable "backend_image" {
  type    = string
  default = "amanilkk/eventmanager-backend:latest"
}

variable "frontend_image" {
  type    = string
  default = "amanilkk/eventmanager-frontend:v2"
}

variable "backend_api_url" {
  type    = string
  default = "http://100.126.198.16:8000"
}

variable "postgres_password" {
  type      = string
  sensitive = true
  default   = null
}
