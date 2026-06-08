output "container_id" {
  description = "Redis container ID"
  value       = docker_container.redis.id
}

output "container_name" {
  description = "Redis container name"
  value       = docker_container.redis.name
}
