#!/usr/bin/env bash
# Gate final: build + lint + test. Saída 0 = pode dizer "pronto". Uso: scripts/verify.sh
set -euo pipefail
cd "$(dirname "$0")"
./build.sh
./lint.sh
./test.sh
echo "verify: OK"
