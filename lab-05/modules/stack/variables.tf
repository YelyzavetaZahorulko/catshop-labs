variable "name" {
  description = "Environment name; prefixes every container, network and volume"
  type        = string
}

variable "image" {
  description = "Application image, pinned by digest"
  type        = string

  validation {
    condition     = can(regex("@sha256:[0-9a-f]{64}$", var.image))
    error_message = "The image must be pinned by digest (name@sha256:...), not by tag."
  }
}

variable "db_password" {
  description = "Postgres password"
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.db_password) >= 12
    error_message = "DB_PASSWORD is missing or shorter than 12 characters in this GitHub Environment."
  }
}

variable "app_secret" {
  description = "Application secret"
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.app_secret) >= 12
    error_message = "APP_SECRET is missing or shorter than 12 characters in this GitHub Environment."
  }
}

variable "cat_greeting" {
  description = "Greeting shown by /cats"
  type        = string

  validation {
    condition     = length(var.cat_greeting) > 0
    error_message = "CAT_GREETING is not set in this GitHub Environment."
  }
}

variable "log_level" {
  description = "Application log level"
  type        = string
}

variable "cats_per_page" {
  description = "Page size of /cats"
  type        = number
}

variable "app_count" {
  description = "How many application copies sit behind the proxy"
  type        = number
  default     = 2
}

variable "edge_network" {
  description = "Network created by the edge root"
  type        = string
  default     = "catshop-edge"
}
