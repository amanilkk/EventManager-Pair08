# ========== PVC SQLite ==========


# ========== Deployment Backend ==========
resource "kubernetes_deployment" "backend" {
  metadata {
    name      = "backend-deployment"
    namespace = var.namespace
    labels = {
      app = "backend"
    }
  }
  wait_for_rollout = true
  spec {
    replicas = 1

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

          name              = "backend"
          image             = var.backend_image
          image_pull_policy = "Always"

          port {
            container_port = 8000
          }
          env_from {
            secret_ref {
              name = var.postgres_secret_name
            }
          }
          env {
            name  = "POSTGRES_HOST"
            value = var.postgres_host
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