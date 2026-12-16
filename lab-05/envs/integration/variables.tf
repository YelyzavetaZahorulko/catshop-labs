variable "docker_host" {
  description = "Docker engine to talk to; set by catshop-cert"
  type        = string
}

variable "registry_username" {
  description = "Who pulls from ghcr.io"
  type        = string
}

variable "registry_password" {
  description = "Token that pulls from ghcr.io"
  type        = string
  sensitive   = true
}

variable "image" {
  description = "Application image, pinned by digest"
  type        = string
}

variable "db_password" {
  description = "DB_PASSWORD secret of this GitHub Environment"
  type        = string
  sensitive   = true
}

variable "app_secret" {
  description = "APP_SECRET secret of this GitHub Environment"
  type        = string
  sensitive   = true
}

variable "cat_greeting" {
  description = "CAT_GREETING variable of this GitHub Environment"
  type        = string
}
