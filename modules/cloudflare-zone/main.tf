locals {
  on_off = { true = "on", false = "off" }

  # Ajustes de zona que gestiona el módulo: setting_id de la API => valor.
  settings = {
    ssl                      = var.ssl_mode
    min_tls_version          = var.min_tls_version
    tls_1_3                  = "on"
    always_use_https         = local.on_off[tostring(var.always_use_https)]
    automatic_https_rewrites = local.on_off[tostring(var.automatic_https_rewrites)]
  }
}

resource "cloudflare_zone" "this" {
  name   = var.name
  type   = "full"
  paused = var.paused

  account = {
    id = var.account_id
  }
}

resource "cloudflare_zone_setting" "this" {
  for_each = local.settings

  zone_id    = cloudflare_zone.this.id
  setting_id = each.key
  value      = each.value
}

resource "cloudflare_zone_dnssec" "this" {
  count = var.enable_dnssec ? 1 : 0

  zone_id = cloudflare_zone.this.id
  status  = "active"
}
