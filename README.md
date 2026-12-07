# infra-modules

Módulos de Terraform y workflows reutilizables de GitHub Actions para mi infraestructura personal en Azure y Cloudflare. Es público a propósito: no contiene identificadores de entorno ni secretos, que viven en los repositorios que lo consumen.

## Workflows reutilizables

| Workflow | Cuándo | Qué hace |
| --- | --- | --- |
| [`terraform-ci.yml`](.github/workflows/terraform-ci.yml) | En cada PR | `fmt`, `validate`, TFLint, Checkov y `plan` con una identidad de solo lectura; comenta el plan en el PR |
| [`terraform-apply.yml`](.github/workflows/terraform-apply.yml) | Push a `main` | `plan` con la identidad de lectura, aprobación en el environment `prod` y `apply` de ese mismo plan con la identidad de escritura |

Uso desde un repositorio de infraestructura:

```yaml
jobs:
  terraform:
    name: terraform
    uses: rubaroca/infra-modules/.github/workflows/terraform-ci.yml@workflows/v0.1.0
    permissions:
      contents: read
      id-token: write
      pull-requests: write
    with:
      azure-client-id: ${{ vars.AZURE_CLIENT_ID_PLAN }}
      azure-tenant-id: ${{ vars.AZURE_TENANT_ID }}
      azure-subscription-id: ${{ vars.AZURE_SUBSCRIPTION_ID }}
```

Los checks resultantes se llaman `terraform / lint`, `terraform / checkov` y `terraform / plan`, que son los nombres que exige el ruleset de `main` de cada repositorio. Azure se autentica por OIDC con identidades administradas: no hay secretos de Azure. Cloudflare, que no ofrece OIDC, recibe un token por secreto (`cloudflare-api-token-plan` y `cloudflare-api-token-apply`).

## Versionado

- Workflows: tags `workflows/vX.Y.Z`. Módulos: `<módulo>/vX.Y.Z`, por ejemplo `cloudflare-zone/v1.2.0`.
- SemVer: MAJOR cambia la interfaz, MINOR añade sin romper, PATCH corrige.
- Los tags son inmutables por ruleset: una versión publicada no se mueve ni se borra. Cada cambio es un tag nuevo.
- Los consumidores fijan el tag exacto, por ejemplo `source = "git::https://github.com/rubaroca/infra-modules.git//modules/cloudflare-zone?ref=cloudflare-zone/v1.2.0"`.

## Cadena de suministro

- Acciones de terceros fijadas por SHA completo, con la versión en un comentario. Dependabot propone las actualizaciones.
- `permissions: {}` en cada workflow; cada job pide solo los permisos que usa.
- `actions/checkout` con `persist-credentials: false`.
- Secret scanning con push protection, y merge solo por PR con squash.

## Módulos

Las convenciones y los módulos previstos están en [`modules/README.md`](modules/README.md). La decisión de usar un solo repositorio con tags por módulo está en el [ADR 0001](docs/adr/0001-un-repo-de-modulos-con-tags.md).
