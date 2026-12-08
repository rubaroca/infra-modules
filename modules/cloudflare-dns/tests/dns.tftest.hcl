mock_provider "cloudflare" {}

variables {
  zone_id = "0123456789abcdef0123456789abcdef"
}

run "sin_registros" {
  command = plan

  assert {
    condition     = length(cloudflare_dns_record.this) == 0
    error_message = "Sin records no debe crearse nada."
  }
}

run "crea_un_recurso_por_clave" {
  command = plan

  variables {
    records = {
      web = { name = "@", type = "CNAME", content = "usuario.github.io", proxied = true }
      mx  = { name = "@", type = "MX", content = "mail.example.com", priority = 10, ttl = 3600 }
    }
  }

  assert {
    condition     = length(cloudflare_dns_record.this) == 2
    error_message = "Debe crear un registro por clave."
  }

  assert {
    condition     = cloudflare_dns_record.this["web"].proxied == true && cloudflare_dns_record.this["web"].ttl == 1
    error_message = "El CNAME debe estar proxificado con ttl automático."
  }

  assert {
    condition     = cloudflare_dns_record.this["mx"].priority == 10
    error_message = "El MX debe conservar su prioridad."
  }
}

run "rechaza_txt_proxificado" {
  command = plan

  variables {
    records = {
      txt = { name = "@", type = "TXT", content = "hola", proxied = true }
    }
  }

  expect_failures = [var.records]
}

run "rechaza_mx_sin_prioridad" {
  command = plan

  variables {
    records = {
      mx = { name = "@", type = "MX", content = "mail.example.com" }
    }
  }

  expect_failures = [var.records]
}

run "rechaza_ttl_fuera_de_rango" {
  command = plan

  variables {
    records = {
      a = { name = "www", type = "A", content = "192.0.2.1", ttl = 5 }
    }
  }

  expect_failures = [var.records]
}

run "rechaza_proxied_con_ttl_manual" {
  command = plan

  variables {
    records = {
      a = { name = "www", type = "A", content = "192.0.2.1", ttl = 300, proxied = true }
    }
  }

  expect_failures = [var.records]
}

run "crea_caa_con_datos" {
  command = plan

  variables {
    records = {
      caa = { name = "@", type = "CAA", caa = { tag = "issue", value = ";" } }
    }
  }

  assert {
    condition     = cloudflare_dns_record.this["caa"].data.tag == "issue" && cloudflare_dns_record.this["caa"].data.value == ";" && cloudflare_dns_record.this["caa"].data.flags == 0
    error_message = "El CAA debe llevar tag, value y flags 0."
  }
}

run "rechaza_caa_sin_datos" {
  command = plan

  variables {
    records = {
      caa = { name = "@", type = "CAA", content = "0 issue \";\"" }
    }
  }

  expect_failures = [var.records]
}

run "rechaza_registro_sin_contenido" {
  command = plan

  variables {
    records = {
      a = { name = "www", type = "A" }
    }
  }

  expect_failures = [var.records]
}

run "rechaza_caa_con_tag_invalido" {
  command = plan

  variables {
    records = {
      caa = { name = "@", type = "CAA", caa = { tag = "otro", value = ";" } }
    }
  }

  expect_failures = [var.records]
}
