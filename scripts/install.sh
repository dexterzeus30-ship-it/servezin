
#!/usr/bin/env bash
set -euo pipefail

# Minecraft Forge 1.21.1
FORGE_VERSION="52.1.20"
INSTALLER="forge-1.21.1-${FORGE_VERSION}-installer.jar"
URL="https://maven.minecraftforge.net/net/minecraftforge/forge/1.21.1-${FORGE_VERSION}/${INSTALLER}"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SERVER="$ROOT/server"

mkdir -p "$SERVER"
cd "$SERVER"

echo "Verificando Java..."

if ! command -v java >/dev/null 2>&1; then
    echo "ERRO: Java 21 não encontrado."
    exit 1
fi

JAVA_VERSION=$(java -version 2>&1 | head -n 1)
echo "$JAVA_VERSION"

if ! java -version 2>&1 | grep -q '21'; then
    echo "AVISO: confira se está usando Java 21."
fi

echo "Baixando instalador Forge..."
curl -fL "$URL" -o "$INSTALLER"

echo "Instalando Forge..."
java -jar "$INSTALLER" --installServer

mkdir -p mods config

if [ ! -f eula.txt ]; then
    echo "eula=false" > eula.txt
fi

echo "Instalação concluída!"
echo "Leia e aceite a EULA antes de iniciar."
