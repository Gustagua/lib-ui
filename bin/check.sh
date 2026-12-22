#!/usr/bin/env bash
# Check del repo, DENTRO del contenedor: dependencias + análisis estático + tests.
#   docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh
# Con la cola de la PC: docker-slot.sh lib-ui -- docker compose -f compose.dev.yml run --rm flutter ./bin/check.sh
set -euo pipefail
cd "$(dirname "$0")/.."

# Una sola versión de Flutter (.flutter-version): la imagen y el pubspec tienen que coincidir.
# (lib-ui no tiene Codemagic ni workflows de CI; si se agregan, sumarlos acá.)
V="$(tr -d '[:space:]' < .flutter-version)"
actual="$(flutter --version --machine | sed -n 's/.*"frameworkVersion": *"\([^"]*\)".*/\1/p')"
[ "$actual" = "$V" ] || { echo "Flutter $actual no coincide con .flutter-version ($V)"; exit 1; }
grep -q "^FROM ghcr.io/cirruslabs/flutter:$V\$" dockerfile.dev || { echo "dockerfile.dev no usa Flutter $V"; exit 1; }
grep -qE "^  flutter: \">=$V <" pubspec.yaml || { echo "pubspec.yaml: environment.flutter no acorde a $V"; exit 1; }

flutter pub get
# BASELINE (2026-12-22): hay 1 aviso `info` preexistente (DropdownButtonFormField `value` deprecado,
# usar `initialValue`, en lib/src/widgets/estado_chip.dart:64); no frena el check. Warnings y errores sí lo frenan.
# Arreglarlo es otro issue; al arreglarlo, sacar --no-fatal-infos.
flutter analyze --no-fatal-infos
flutter test
