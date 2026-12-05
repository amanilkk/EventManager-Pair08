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
        # --- Volume Nginx monté depuis la ConfigMap Ansible ---
        volume {
          name = "nginx-config"
          config_map {
            name = "frontend-nginx-config"
          }
        }

        # --- Non-root (tfsec) ---
        security_context {
          run_as_user     = 101
          run_as_non_root = true
        }

        container {
          name              = "frontend"
          image             = var.frontend_image
          image_pull_policy = "Always"

          port {
            container_port = 8080
          }

          # --- Montage du volume (sous-bloc, pas attributs directs) ---
          volume_mount {
            name       = "nginx-config"
            mount_path = "/etc/nginx/conf.d"
            read_only  = true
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

          # --- Readiness probe ---
          readiness_probe {
            http_get {
              path = "/index.html"
              port = 8080
            }
            initial_delay_seconds = 5
            period_seconds        = 5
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
      port        = 80   # navigateur → localhost:80
      target_port = 8080 # Nginx non-root écoute 8080
    }
  }
}