resource "docker_network" "this" {
  name   = var.network_name
  driver = "bridge"

  labels {
    label = "managed-by"
    value = "terraform"
  }
}
