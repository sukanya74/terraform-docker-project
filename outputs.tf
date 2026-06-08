output "nginx_url" {
  description = "Nginx accessible URL on host"
  value       = "http://localhost:${var.nginx_port}"
}

output "redis_host" {
  description = "Redis host for internal services"
  value       = "localhost:${var.redis_port}"
}

output "network_name" {
  description = "Docker network name"
  value       = module.network.network_name
}

output "nginx_container_id" {
  description = "Nginx container ID"
  value       = module.nginx.container_id
}

output "redis_container_id" {
  description = "Redis container ID"
  value       = module.redis.container_id
}
