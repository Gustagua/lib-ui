#!/usr/bin/env bash
# Check del repo, DENTRO del contenedor: dependencias + análisis estático + tests.
#   docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh
# Con la cola de la PC: docker-slot.sh lib-ui -- docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh
set -euo pipefail
cd "$(dirname "$0")/.."

flutter pub get
# BASELINE (2026-12-22): hay 1 aviso `info` preexistente (DropdownButtonFormField `value` deprecado,
# usar `initialValue`, en lib/src/widgets/estado_chip.dart:64); no frena el check. Warnings y errores sí lo frenan.
# Arreglarlo es otro issue; al arreglarlo, sacar --no-fatal-infos.
flutter analyze --no-fatal-infos
flutter test
