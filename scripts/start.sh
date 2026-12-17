
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/server"

if [ ! -f eula.txt ] || ! grep -q '^eula=true' eula.txt; then
    echo "Você precisa aceitar a EULA em server/eula.txt."
    exit 1
fi

if [ ! -f run.sh ]; then
    echo "Servidor Forge não instalado."
    exit 1
fi

bash run.sh nogui
