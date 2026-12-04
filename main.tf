
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "> 2.20"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "docker-desktop"
}

module "postgres" {
  source   = "./modules/postgres"
  password = var.postgres_password
}

module "backend" {
  source               = "./modules/backend"
  backend_image        = var.backend_image
  postgres_secret_name = module.postgres.secret_name
  postgres_host        = module.postgres.service_name
  depends_on           = [module.postgres]
}

module "frontend" {
  source          = "./modules/frontend"
  frontend_image  = var.frontend_image
  backend_api_url = var.backend_api_url
}
