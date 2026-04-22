#!/usr/bin/env bash
# Minimal dev bootstrap. Run once after cloning a repo created from this template.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

if ! command -v uv >/dev/null 2>&1; then
  echo "uv no encontrado. Instalando..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="$HOME/.local/bin:$PATH"
fi

make install

if [ ! -f .env ]; then
  cp .env.example .env
  echo ".env creado a partir de .env.example. Revisa los valores."
fi

if command -v docker >/dev/null 2>&1; then
  echo "Levantando stack docker-compose..."
  make up
else
  echo "Docker no encontrado. Salta el paso docker compose."
fi

echo
echo "Listo. Siguiente paso: editar CLAUDE.md y docs/CODE_ROADMAP.md con el contexto real."
