terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = var.docker_host

  registry_auth {
    address  = "ghcr.io"
    username = var.registry_username
    password = var.registry_password
  }
}

module "stack" {
  source = "../../modules/stack"

  name          = "integration"
  image         = var.image
  db_password   = var.db_password
  app_secret    = var.app_secret
  cat_greeting  = var.cat_greeting
  log_level     = "debug"
  cats_per_page = 2
}

output "config_hash" {
  value = module.stack.config_hash
}

output "digest" {
  value = module.stack.digest
}
