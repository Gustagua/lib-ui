# lib-ui

Design System compartido: temas, colores, tipografía y widgets reutilizables

**Estado: migrado desde el monorepo `gustagua`** — repo creado según la nomenclatura de [ADR-001](https://github.com/Gustagua/docs-organizacion/blob/main/docs/decisiones/ADR-001-multi-repo-capa-usuario-plataforma.md); el código y su historial vienen del monorepo original.

## Contexto

Parte del sistema [Gustagua](https://github.com/Gustagua). La arquitectura, los flujos y las decisiones viven en la [documentación de la organización](https://github.com/Gustagua/docs-organizacion).

- Antes: `packages/ui`. Depende de [`lib-core`](https://github.com/Gustagua/lib-core) por git. Lo usan todos los `front-*`.
- Stack: Flutter (paquete `gustagua_ui`).

## Solo presentación

Aquí vive **solo presentación**: temas, assets de marca y widgets sin reglas de negocio ni acceso a datos. Si un widget necesita saber *qué* mostrar, recibe los datos por parámetro.

## Desarrollo (Docker)

Todo corre en Docker; no hace falta Flutter en el host. La imagen (`lib-ui-dev:latest`) usa la misma versión de Flutter que `front-pileteria-pileteros-mobile` (3.35.7).

```sh
docker compose -f compose.dev.yml build            # solo cuando cambia dockerfile.dev
docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh   # pub get + análisis + tests
```

`bin/check.sh` reproduce el estado actual como línea base: 1 aviso `info` de análisis preexistente (`value` deprecado en `estado_chip.dart`) no frena el check; está anotado dentro del script. Skills de dominio y su procedencia: `.claude/skills/PROCEDENCIA.md`.

## Licencia

Uso propio — todos los derechos reservados. Ver [LICENSE](./LICENSE).
