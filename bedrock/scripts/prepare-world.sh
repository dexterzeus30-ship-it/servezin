#!/usr/bin/env sh
set -eu
ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
WORLD="$ROOT/data/worlds/Bedrock level"
mkdir -p "$WORLD/behavior_packs" "$WORLD/resource_packs"
printf 'Estrutura criada em: %s\n' "$WORLD"
printf 'Coloque os packs nas pastas correspondentes e configure os JSON de ativação com os UUIDs reais dos manifests.\n'
