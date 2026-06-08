variable "container_name" {
  description = "Name for the Nginx container"
  type        = string
}

variable "network_id" {
  description = "Docker network ID to attach the container to"
  type        = string
}

variable "nginx_port" {
  description = "Host port to bind Nginx to"
  type        = number
}

variable "nginx_tag" {
  description = "Nginx image tag"
  type        = string
}
