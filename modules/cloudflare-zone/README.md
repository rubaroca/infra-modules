# cloudflare-zone

Zona de Cloudflare con TLS estricto, HTTPS forzado y DNSSEC. No crea registros DNS (eso lo hace `cloudflare-dns`).

La zona de un dominio transferido a Cloudflare ya existe: adóptala con un bloque `import` en el repo que use el módulo (ver `rubenaroca-infra`).

## Uso

```hcl
module "zone" {
  source = "git::https://github.com/rubaroca/infra-modules.git//modules/cloudflare-zone?ref=cloudflare-zone/v0.1.1"

  name       = "rubenaroca.com"
  account_id = var.cloudflare_account_id
}
```

## Qué gestiona

| Recurso | Para qué |
| --- | --- |
| `cloudflare_zone` | La zona (tipo `full`). |
| `cloudflare_zone_setting` | `ssl` (strict), `min_tls_version` (1.2), `tls_1_3`, `always_use_https` y `automatic_https_rewrites`. |
| `cloudflare_zone_dnssec` | DNSSEC activo. Con Cloudflare Registrar el registro DS se publica solo. |

## Variables

| Nombre | Por defecto | Descripción |
| --- | --- | --- |
| `name` | | Dominio de la zona. |
| `account_id` | | ID de la cuenta de Cloudflare. |
| `paused` | `false` | Pausa la proxificación (solo DNS). |
| `ssl_mode` | `strict` | `off`, `flexible`, `full` o `strict`. |
| `min_tls_version` | `1.2` | Versión mínima de TLS. |
| `always_use_https` | `true` | Redirección HTTP a HTTPS. |
| `automatic_https_rewrites` | `true` | Reescritura de enlaces http. |
| `enable_dnssec` | `true` | Activa DNSSEC. |

## Salidas

`zone_id`, `name`, `name_servers`, `status` y `dnssec_ds`.

## Permisos del token

Zone:Zone:Edit, Zone:Zone Settings:Edit y Zone:DNS:Edit (los tres en lectura para el token de plan).

## Pruebas

`terraform test` con proveedor simulado, sin credenciales.
