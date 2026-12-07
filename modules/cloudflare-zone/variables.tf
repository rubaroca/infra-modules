variable "name" {
  description = "Nombre de la zona (el dominio), por ejemplo rubenaroca.com."
  type        = string

  validation {
    condition     = can(regex("^([a-z0-9]([a-z0-9-]*[a-z0-9])?\\.)+[a-z]{2,}$", var.name))
    error_message = "name debe ser un dominio en minúsculas, por ejemplo rubenaroca.com."
  }
}

variable "account_id" {
  description = "ID de la cuenta de Cloudflare propietaria de la zona."
  type        = string

  validation {
    condition     = can(regex("^[0-9a-f]{32}$", var.account_id))
    error_message = "account_id debe ser un ID de Cloudflare (32 caracteres hexadecimales)."
  }
}

variable "paused" {
  description = "Si es true, Cloudflare deja de proxificar la zona (solo DNS). Para emergencias."
  type        = bool
  default     = false
}

variable "ssl_mode" {
  description = "Modo de cifrado entre Cloudflare y el origen. strict exige un certificado válido en el origen."
  type        = string
  default     = "strict"

  validation {
    condition     = contains(["off", "flexible", "full", "strict"], var.ssl_mode)
    error_message = "ssl_mode debe ser off, flexible, full o strict."
  }
}

variable "min_tls_version" {
  description = "Versión mínima de TLS que acepta Cloudflare de los visitantes."
  type        = string
  default     = "1.2"

  validation {
    condition     = contains(["1.0", "1.1", "1.2", "1.3"], var.min_tls_version)
    error_message = "min_tls_version debe ser 1.0, 1.1, 1.2 o 1.3."
  }
}

variable "always_use_https" {
  description = "Redirige todo el tráfico HTTP a HTTPS."
  type        = bool
  default     = true
}

variable "automatic_https_rewrites" {
  description = "Reescribe enlaces http:// a https:// en el contenido servido."
  type        = bool
  default     = true
}

variable "enable_dnssec" {
  description = "Activa DNSSEC. Si el registrador es Cloudflare, el registro DS se publica solo."
  type        = bool
  default     = true
}
