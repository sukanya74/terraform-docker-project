variable "project_name" {
  description = "Project name prefix for all resources"
  type        = string
  default     = "myapp"
}

variable "environment" {
  description = "Deployment environment (dev | prod)"
  type        = string
  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be 'dev' or 'prod'."
  }
}

variable "nginx_port" {
  description = "Host port to expose Nginx on"
  type        = number
  default     = 8080
}

variable "nginx_tag" {
  description = "Nginx Docker image tag"
  type        = string
  default     = "1.25-alpine"
}

variable "redis_port" {
  description = "Host port to expose Redis on"
  type        = number
  default     = 6379
}

variable "redis_tag" {
  description = "Redis Docker image tag"
  type        = string
  default     = "7.2-alpine"
}
