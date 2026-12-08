#!/usr/bin/env bash
# Lint + format check. Uso: scripts/lint.sh [--fix]
set -euo pipefail
cd "$(dirname "$0")/.."
FIX=0; [ "${1:-}" = "--fix" ] && FIX=1
# DECISÃO PENDENTE (bootstrap #3): quais ferramentas garantem estilo e qualidade?
# Depois de decidir, troque as duas linhas abaixo pelo comando real e registre no HARNESS.md.
echo "lint: decisão #3 do bootstrap ainda pendente (FIX=$FIX)" >&2
exit 1
