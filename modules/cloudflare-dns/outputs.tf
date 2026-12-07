output "record_ids" {
  description = "ID de cada registro, por la misma clave que en records."
  value       = { for key, record in cloudflare_dns_record.this : key => record.id }
}
