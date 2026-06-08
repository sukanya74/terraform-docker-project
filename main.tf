terraform {
  required_version = ">= 1.5"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

module "network" {
  source       = "./modules/network"
  network_name = "${var.project_name}-${var.environment}-net"
}

module "redis" {
  source         = "./modules/redis"
  container_name = "${var.project_name}-${var.environment}-redis"
  network_id     = module.network.network_id
  redis_port     = var.redis_port
  redis_tag      = var.redis_tag
}

module "nginx" {
  source         = "./modules/nginx"
  container_name = "${var.project_name}-${var.environment}-nginx"
  network_id     = module.network.network_id
  nginx_port     = var.nginx_port
  nginx_tag      = var.nginx_tag
  depends_on     = [module.redis]
}
