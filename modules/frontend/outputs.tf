output "frontend_service_name" {
  value = kubernetes_service.frontend.metadata[0].name
}

output "frontend_url" {
  value = "http://localhost"
}
