# ========== Deployment Frontend ==========
resource "kubernetes_deployment" "frontend" {
  metadata {
    name      = "frontend-deployment"
    namespace = var.namespace
    labels = {
      app = "frontend"
    }
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = {
        app = "frontend"
      }
    }

    template {
      metadata {
        labels = {
          app = "frontend"
        }
      }

      spec {
        # --- Non-root (tfsec) ---
        security_context {
          run_as_user     = 1000
          run_as_non_root = true
        }

        container {
          name              = "frontend"
          image             = var.frontend_image
          image_pull_policy = "Always"
          port {
            container_port = 80
          }

          env {
            name  = "VITE_API_BASE_URL"
            value = var.backend_api_url
          }

          # --- Resources (tfsec) ---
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
        }
      }
    }
  }
}

# ========== Service LoadBalancer ==========
resource "kubernetes_service" "frontend" {
  metadata {
    name      = "frontend-service"
    namespace = var.namespace
  }

  spec {
    type = "LoadBalancer"

    selector = {
      app = "frontend"
    }

    port {
      port        = 80
      target_port = 80
    }
  }
}