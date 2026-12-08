#!/usr/bin/env bash
# Testes .NET. Uso: scripts/test.sh [--filter <expressão>]
# `dotnet test` funciona com qualquer framework de testes; o framework é decisão do bootstrap (#2).
set -euo pipefail
cd "$(dirname "$0")/.."
FILTER=""
while [ $# -gt 0 ]; do case "$1" in
  --filter) FILTER="$2"; shift;;
  *) echo "arg desconhecido: $1" >&2; exit 2;;
esac; shift; done
dotnet test --nologo ${FILTER:+--filter "$FILTER"}
