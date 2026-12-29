#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="/opt/servezin"
REPO_URL="https://github.com/dexterzeus30-ship-it/servezin.git"

sudo apt-get update
sudo apt-get install -y docker.io docker-compose-v2 git
sudo systemctl enable --now docker

if [ ! -d "$REPO_DIR/.git" ]; then
  sudo git clone "$REPO_URL" "$REPO_DIR"
else
  sudo git -C "$REPO_DIR" pull --ff-only
fi

sudo chown -R "$USER":"$USER" "$REPO_DIR"
cd "$REPO_DIR/bedrock"

if [ ! -f .env ]; then
  cp .env.example .env
  echo
  echo "Arquivo criado: $REPO_DIR/bedrock/.env"
  echo "Edite ALLOW_LIST_USERS com os gamertags permitidos antes de iniciar."
  echo "Depois execute: cd $REPO_DIR/bedrock && sudo docker compose up -d"
  exit 0
fi

if grep -q "COLOQUE_SEU_GAMERTAG_AQUI" .env; then
  echo "Edite ALLOW_LIST_USERS em $REPO_DIR/bedrock/.env antes de iniciar."
  exit 1
fi

sudo docker compose config >/dev/null
sudo docker compose up -d
sudo docker compose ps
