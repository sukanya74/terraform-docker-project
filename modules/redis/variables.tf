variable "container_name" {
  description = "Name for the Redis container"
  type        = string
}

variable "network_id" {
  description = "Docker network ID to attach the container to"
  type        = string
}

variable "redis_port" {
  description = "Host port to bind Redis to"
  type        = number
}

variable "redis_tag" {
  description = "Redis image tag"
  type        = string
}
