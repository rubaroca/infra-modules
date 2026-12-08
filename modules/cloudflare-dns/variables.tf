variable "zone_id" {
  description = "ID de la zona de Cloudflare donde se crean los registros."
  type        = string

  validation {
    condition     = can(regex("^[0-9a-f]{32}$", var.zone_id))
    error_message = "zone_id debe ser un ID de Cloudflare (32 caracteres hexadecimales)."
  }
}

variable "records" {
  description = <<-EOT
    Registros DNS por clave estable (la clave identifica el registro en el estado:
    cambiar su contenido lo actualiza, cambiar la clave lo recrea).
    name acepta @ para el ápice de la zona. ttl = 1 significa automático y es lo único
    válido con proxied = true. priority solo aplica a MX.
  EOT
  type = map(object({
    name     = string
    type     = string
    content  = optional(string)
    ttl      = optional(number, 1)
    proxied  = optional(bool, false)
    priority = optional(number)
    comment  = optional(string)
    # Solo para CAA: flags (0 por defecto), tag (issue, issuewild o iodef) y value.
    caa = optional(object({
      flags = optional(number, 0)
      tag   = string
      value = string
    }))
  }))
  default = {}

  validation {
    condition = alltrue([
      for r in values(var.records) : contains(["A", "AAAA", "CNAME", "MX", "TXT", "NS", "CAA"], r.type)
    ])
    error_message = "type debe ser A, AAAA, CNAME, MX, TXT, NS o CAA."
  }

  validation {
    condition = alltrue([
      for r in values(var.records) : !r.proxied || contains(["A", "AAAA", "CNAME"], r.type)
    ])
    error_message = "Solo los registros A, AAAA y CNAME pueden estar proxificados."
  }

  validation {
    condition = alltrue([
      for r in values(var.records) : r.type != "MX" || r.priority != null
    ])
    error_message = "Los registros MX necesitan priority."
  }

  validation {
    condition = alltrue([
      for r in values(var.records) : r.type == "CAA" ? (r.caa != null && contains(["issue", "issuewild", "iodef"], r.caa.tag)) : (r.caa == null && r.content != null)
    ])
    error_message = "Los registros CAA llevan caa (tag issue, issuewild o iodef) y los demás llevan content."
  }

  validation {
    condition = alltrue([
      for r in values(var.records) : r.ttl == 1 || (r.ttl >= 60 && r.ttl <= 86400)
    ])
    error_message = "ttl debe ser 1 (automático) o estar entre 60 y 86400 segundos."
  }

  validation {
    condition = alltrue([
      for r in values(var.records) : !r.proxied || r.ttl == 1
    ])
    error_message = "Un registro proxificado debe tener ttl = 1."
  }
}
