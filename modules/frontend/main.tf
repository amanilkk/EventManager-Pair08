
variable "frontend_image" {
  description = "Docker image of the EventManager frontend"
  type        = string

  default = "YOUR_USERNAME/eventmanager-frontend:latest"
}

variable "laptop_a_ip" {
  description = "Local LAN or Tailscale IP address of Student A"
  type        = string

  # Replace with Student A's actual IP address
  default = "192.168.1.45"
}

variable "replicas" {
  description = "Number of frontend replicas"
  type        = number
  default     = 2
}
