mock_provider "cloudflare" {}

variables {
  name       = "example.com"
  account_id = "0123456789abcdef0123456789abcdef"
}

run "valores_por_defecto" {
  command = plan

  assert {
    condition     = cloudflare_zone.this.type == "full" && cloudflare_zone.this.paused == false
    error_message = "La zona debe ser de tipo full y no estar pausada."
  }

  assert {
    condition     = length(cloudflare_zone_setting.this) == 5
    error_message = "Debe gestionar cinco ajustes de zona."
  }

  assert {
    condition     = cloudflare_zone_setting.this["ssl"].value == "strict" && cloudflare_zone_setting.this["min_tls_version"].value == "1.2"
    error_message = "ssl debe ser strict y min_tls_version 1.2 por defecto."
  }

  assert {
    condition     = cloudflare_zone_setting.this["always_use_https"].value == "on"
    error_message = "always_use_https debe estar en on por defecto."
  }

  assert {
    condition     = length(cloudflare_zone_dnssec.this) == 1
    error_message = "DNSSEC debe estar activado por defecto."
  }
}

run "sin_dnssec_ni_https_forzado" {
  command = plan

  variables {
    enable_dnssec    = false
    always_use_https = false
  }

  assert {
    condition     = length(cloudflare_zone_dnssec.this) == 0
    error_message = "Con enable_dnssec = false no debe crearse el recurso."
  }

  assert {
    condition     = cloudflare_zone_setting.this["always_use_https"].value == "off"
    error_message = "always_use_https = false debe traducirse a off."
  }
}

run "rechaza_modo_ssl_invalido" {
  command = plan

  variables {
    ssl_mode = "casi"
  }

  expect_failures = [var.ssl_mode]
}

run "rechaza_account_id_invalido" {
  command = plan

  variables {
    account_id = "no-es-un-id"
  }

  expect_failures = [var.account_id]
}

run "rechaza_dominio_invalido" {
  command = plan

  variables {
    name = "Example"
  }

  expect_failures = [var.name]
}
