variable "docker_host" {
  description = "Docker engine to talk to; the workflow sets TF_VAR_docker_host"
  type        = string
}

variable "port" {
  description = "Host port the proxy publishes on; the workflow sets TF_VAR_port"
  type        = number
}

variable "bind_ip" {
  description = "Host address the proxy binds to; the workflow sets TF_VAR_bind_ip"
  type        = string
  default     = "127.0.0.1"
}

variable "public_url" {
  description = "Public address of the stack; the workflow sets TF_VAR_public_url"
  type        = string
  default     = ""
}

variable "web_count" {
  description = "How many web copies sit behind the proxy"
  type        = number
  default     = 2
}
