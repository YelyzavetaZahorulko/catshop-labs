output "url" {
  description = "Where the stack answers"
  value       = var.public_url != "" ? trimsuffix(var.public_url, "/") : "http://${var.bind_ip}:${var.port}"
}

output "web_copies" {
  description = "Names of the web copies behind the proxy"
  value       = docker_container.web[*].name
}
