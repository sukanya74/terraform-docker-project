resource "docker_image" "redis" {
  name         = "redis:${var.redis_tag}"
  keep_locally = true
}

resource "docker_container" "redis" {
  name  = var.container_name
  image = docker_image.redis.image_id

  restart = "unless-stopped"

  command = [
    "redis-server",
    "--save", "60", "1",
    "--loglevel", "warning",
  ]

  ports {
    internal = 6379
    external = var.redis_port
  }

  networks_advanced {
    name = var.network_id
  }

  healthcheck {
    test     = ["CMD", "redis-cli", "ping"]
    interval = "30s"
    timeout  = "5s"
    retries  = 3
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}
