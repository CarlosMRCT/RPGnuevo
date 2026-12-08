#!/usr/bin/env bash
# Roda a suíte GdUnit4 em headless. Uso local.
# Uso: GODOT_BIN=/caminho/para/godot ./run_tests.sh [pasta_de_testes]
set -euo pipefail
cd "$(dirname "$0")"

: "${GODOT_BIN:?Defina GODOT_BIN com o caminho do executável do Godot 4.7.2}"
TEST_PATH="${1:-res://tests}"

# Importa o projeto (gera .godot/ e o cache de class_name) antes dos testes.
"$GODOT_BIN" --headless --path . --import >/dev/null 2>&1 || true

# GdUnit4 v6 recusa rodar em headless sem --ignoreHeadlessMode.
# Testes de regra (scripts/core) não dependem de input de UI, então é seguro.
chmod +x addons/gdUnit4/runtest.sh
GODOT_BIN="$GODOT_BIN" ./addons/gdUnit4/runtest.sh --headless -a "$TEST_PATH" --ignoreHeadlessMode
