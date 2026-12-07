output "zone_id" {
  description = "ID de la zona."
  value       = cloudflare_zone.this.id
}

output "name" {
  description = "Nombre de la zona."
  value       = cloudflare_zone.this.name
}

output "name_servers" {
  description = "Servidores de nombres asignados por Cloudflare."
  value       = cloudflare_zone.this.name_servers
}

output "status" {
  description = "Estado de la zona (active cuando el registrador apunta a Cloudflare)."
  value       = cloudflare_zone.this.status
}

output "dnssec_ds" {
  description = "Registro DS para el registrador. Null si DNSSEC está desactivado."
  value       = one(cloudflare_zone_dnssec.this[*].ds)
}
