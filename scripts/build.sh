#!/usr/bin/env bash
# Build da solução .NET. Uso: scripts/build.sh
# Falha enquanto a solução não existir (ela nasce na fase "Núcleo do gateway").
set -euo pipefail
cd "$(dirname "$0")/.."
dotnet build --nologo
# Front-end React: adicionar aqui quando a fase Front-end começar.
