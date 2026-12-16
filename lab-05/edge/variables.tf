variable "docker_host" {
  description = "Docker engine to talk to; set by catshop-cert"
  type        = string
}

variable "port" {
  description = "The one host port this space was given; set by catshop-cert"
  type        = number
}

variable "bind_ip" {
  description = "Host address the port binds to; only Caddy may face the internet"
  type        = string
  default     = "127.0.0.1"
}

variable "public_url" {
  description = "Public address of the space; set by catshop-cert"
  type        = string
  default     = ""
}

variable "environments" {
  description = "Each name becomes a route /<name>/ to the container <name>-proxy"
  type        = list(string)
  default     = ["integration", "prod"]
}
