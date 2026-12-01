# ========== PVC SQLite ==========
resource "kubernetes_persistent_volume_claim" "sqlite_pvc" {
  metadata {
    name      = "sqlite-pvc"
    namespace = var.namespace
  }

  spec {
    access_modes = ["ReadWriteOnce"]
    resources {
      requests = {
        storage = "1Gi"
      }
    }
  }

  wait_until_bound = false
}

# ========== Deployment Backend ==========
resource "kubernetes_deployment" "backend" {
  metadata {
    name      = "backend-deployment"
    namespace = var.namespace
    labels = {
      app = "backend"
    }
  }
  wait_for_rollout = false
  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "backend"
      }
    }

    template {
      metadata {
        labels = {
          app = "backend"
        }
      }

      spec {
        security_context {
          run_as_user     = 1000
          run_as_non_root = true
          fs_group        = 1000
        }

        container {
          name  = "backend"
          image = var.backend_image

          port {
            container_port = 8000
          }

          env {
            name  = "DATABASE_URL"
            value = "sqlite:////app/data/events.db"
          }

          resources {
            limits = {
              cpu    = "500m"
              memory = "512Mi"
            }
            requests = {
              cpu    = "100m"
              memory = "128Mi"
            }
          }

          liveness_probe {
            http_get {
              path = "/events/"
              port = 8000
            }
            initial_delay_seconds = 5
            period_seconds        = 10
          }

          readiness_probe {
            http_get {
              path = "/events/"
              port = 8000
            }
            initial_delay_seconds = 3
            period_seconds        = 5
          }

          volume_mount {
            mount_path = "/app/data"
            name       = "sqlite-storage"
          }
        }

        volume {
          name = "sqlite-storage"
          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim.sqlite_pvc.metadata[0].name
          }
        }
      }
    }
  }
}

# ========== Service ClusterIP ==========
resource "kubernetes_service" "backend" {
  metadata {
    name      = "backend-service"
    namespace = var.namespace
  }

  spec {
    type = "ClusterIP"

    selector = {
      app = "backend"
    }

    port {
      port        = 8000
      target_port = 8000
    }
  }
}