resource "docker_image" "nginx" {
  name         = "nginx:${var.nginx_tag}"
  keep_locally = true # don't delete image on destroy
}

resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  restart = "unless-stopped"

  ports {
    internal = 80
    external = var.nginx_port
  }

  networks_advanced {
    name = var.network_id
  }

  healthcheck {
    test         = ["CMD", "curl", "-f", "http://localhost"]
    interval     = "30s"
    timeout      = "5s"
    retries      = 3
    start_period = "10s"
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}
