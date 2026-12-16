output "config_hash" {
  description = "The hash /ready will report"
  # A one-way hash of fingerprints; /ready publishes the same value
  value = nonsensitive(local.config_hash)
}

output "digest" {
  description = "The digest /version will report"
  value       = local.digest
}
