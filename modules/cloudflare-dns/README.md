# cloudflare-dns

Registros DNS de una zona a partir de un mapa tipado. Cada clave del mapa es la identidad del registro en el estado: cambiar su contenido lo actualiza y cambiar la clave lo recrea.

## Uso

```hcl
module "dns" {
  source = "git::https://github.com/rubaroca/infra-modules.git//modules/cloudflare-dns?ref=cloudflare-dns/v0.1.1"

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
| `type` | | A, AAAA, CNAME, MX, TXT o NS. |
| `content` | | Valor del registro. |
| `ttl` | `1` (automático) | Entre 60 y 86400, o 1. Obligatorio 1 si `proxied`. |
| `proxied` | `false` | Solo A, AAAA y CNAME. |
| `priority` | | Obligatorio en MX. |
| `comment` | | Nota visible en el panel. |

## Salidas

`record_ids`: ID de cada registro por su clave.

## Límites conocidos

- SRV, CAA y similares con datos estructurados no están soportados todavía: se añadirán con un campo `data` cuando haga falta.
- Si el plan de un TXT muestra un cambio perpetuo, envuelve el contenido entre comillas (`"\"v=...\""`): es una diferencia de normalización del proveedor.

## Permisos del token

Zone:DNS:Edit (lectura para el token de plan).
