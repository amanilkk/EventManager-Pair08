
output "frontend_deployment_name" {
  description = "Frontend Deployment name"
  value       = kubernetes_deployment.frontend.metadata[0].name
}

output "frontend_service_name" {
  description = "Frontend Service name"
  value       = kubernetes_service.frontend.metadata[0].name
}

output "frontend_service_type" {
  description = "Frontend Service type"
  value       = kubernetes_service.frontend.spec[0].type
}

output "frontend_node_port" {
  description = "Frontend NodePort"
  value       = try(
    kubernetes_service.frontend.spec[0].port[0].node_port,
    null
  )
}
