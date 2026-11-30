output "backend_service_name" {
  value = kubernetes_service.backend.metadata[0].name
}

output "backend_service_port" {
  value = kubernetes_service.backend.spec[0].port[0].port
}

output "sqlite_pvc_name" {
  value = kubernetes_persistent_volume_claim.sqlite_pvc.metadata[0].name
}