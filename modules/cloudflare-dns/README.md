# cloudflare-dns

Registros DNS de una zona a partir de un mapa tipado. Cada clave del mapa es la identidad del registro en el estado: cambiar su contenido lo actualiza y cambiar la clave lo recrea.

## Uso

```hcl
module "dns" {
  source = "git::https://github.com/rubaroca/infra-modules.git//modules/cloudflare-dns?ref=cloudflare-dns/v0.1.0"

  zone_id = module.zone.zone_id

  records = {
    web = { name = "@", type = "CNAME", content = "usuario.github.io", proxied = true }
    mx  = { name = "@", type = "MX", content = "mail.example.com", priority = 10, ttl = 3600 }
  }
}
```

## Campos de cada registro

| Campo | Por defecto | Notas |
| --- | --- | --- |
| `name` | | `@` para el ápice. |
| `type` | | A, AAAA, CNAME, MX, TXT, NS o CAA. |
| `content` | | Valor del registro (todos menos CAA). |
| `caa` | | Solo CAA: `{ flags = 0, tag = "issue", value = ";" }`. `tag` es `issue`, `issuewild` o `iodef`. |
| `ttl` | `1` (automático) | Entre 60 y 86400, o 1. Obligatorio 1 si `proxied`. |
| `proxied` | `false` | Solo A, AAAA y CNAME. |
| `priority` | | Obligatorio en MX. |
| `comment` | | Nota visible en el panel. |

## Ejemplo de CAA

Un dominio sin web puede prohibir que cualquier CA emita certificados:

```hcl
caa_issue    = { name = "@", type = "CAA", caa = { tag = "issue", value = ";" } }
caa_issuewild = { name = "@", type = "CAA", caa = { tag = "issuewild", value = ";" } }
```

## Salidas

`record_ids`: ID de cada registro por su clave.

## Límites conocidos

- SRV y otros registros con datos estructurados no están soportados todavía.
- Si el plan de un TXT muestra un cambio perpetuo, envuelve el contenido entre comillas (`"\"v=...\""`): es una diferencia de normalización del proveedor.

## Permisos del token

Zone:DNS:Edit (lectura para el token de plan).
