# Módulos

Cada módulo vive en `modules/<nombre>/` y se publica con su propio tag `<nombre>/vX.Y.Z`.

## Publicados

| Módulo | Tag | Contenido |
| --- | --- | --- |
| [`cloudflare-zone`](cloudflare-zone/) | `cloudflare-zone/v0.1.1` | Zona, TLS y HTTPS, DNSSEC |
| [`cloudflare-dns`](cloudflare-dns/) | `cloudflare-dns/v0.1.1` | Registros a partir de un mapa tipado |

## Previstos

| Módulo | Contenido | Fase |
| --- | --- | --- |
| `email-baseline` | SPF, DMARC, CAA y Email Routing | 4 |
| `cloudflare-security` | WAF, reglas personalizadas y rate limiting | 4 |
| `azure-static-web-app` | Static Web App con dominio personalizado | 4 |

El resource group de cada proyecto y el budget los crea `infra-platform`, así que el módulo `azure-foundation` del diseño inicial no hace falta por ahora.

## Convenciones

- Estructura: `versions.tf`, `variables.tf`, `main.tf`, `outputs.tf`, `README.md`, `examples/basic/` y `tests/*.tftest.hcl`.
- Sin bloques `provider`: los configura quien consume el módulo. `required_providers` con versión mínima (`>=`), y el consumidor fija la exacta en su `.terraform.lock.hcl`.
- Cada variable con `description` y `type`, y `validation` donde un valor erróneo cueste caro. Las salidas con `description`.
- Nombres de Azure según CAF (`<tipo>-<proyecto>-<entorno>-<región>`) y etiquetas recibidas como variable.
- Pruebas con `terraform test` y proveedores simulados (`mock_provider`), sin credenciales.
- Publicación: PR, merge con squash y tag `<nombre>/vX.Y.Z` en el commit de `main`.
