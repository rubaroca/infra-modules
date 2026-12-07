# ADR 0001: un repositorio de módulos con tags por módulo

- Estado: aceptada
- Fecha: 2026-12-07

## Contexto

Varios repositorios de infraestructura (`rubenaroca-infra`, `integriatek-infra`, `amantie-infra` e `infra-platform`) usan los mismos módulos y los mismos workflows. Hay una sola persona que los mantiene. Hay dos modelos conocidos: un repositorio por módulo, versionado, o los módulos dentro del propio repositorio de infraestructura.

## Decisión

- Un único repositorio público, `infra-modules`, con los módulos en `modules/<nombre>` y los workflows reutilizables en `.github/workflows`.
- Versionado independiente con tags: `<módulo>/vX.Y.Z` para cada módulo y `workflows/vX.Y.Z` para los workflows.
- Tags inmutables por ruleset: una versión publicada no se mueve ni se borra.
- Los consumidores fijan el tag exacto en `source` (módulos) o en `uses` (workflows).

## Consecuencias

- Versionado y fijación de versiones como con un repositorio por módulo, pero con un solo sitio para CI, pruebas, documentación y Dependabot.
- Un cambio transversal (por ejemplo, subir la versión mínima de un provider) es un solo PR, con un tag por módulo afectado.
- Cada `source` de git descarga el repositorio entero. Es pequeño, así que no importa.
- Sin registro de módulos no hay restricciones de versión del tipo `~> 1.2`: subir de versión es cambiar el tag en un PR del repositorio consumidor.
- Al ser público forma parte del portfolio, lo que obliga a no incluir datos de entorno.

## Alternativas descartadas

- **Un repositorio por módulo**: semver y ciclo de vida propios, pero muchos repositorios, y cada cambio pequeño pide un PR en el módulo, una release y un PR en cada consumidor. Encaja con muchos equipos consumidores.
- **Módulos dentro de cada repositorio de infraestructura**: un solo PR cambia módulo y uso, pero con varios repositorios de infraestructura el código se duplica o los acopla a todos a la vez.
