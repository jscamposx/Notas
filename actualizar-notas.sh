#!/usr/bin/env bash
set -euo pipefail

BOVEDA="/home/campos/Estudio/Campos"

cd "$(dirname "$0")"

if [ ! -d "$BOVEDA/.obsidian" ]; then
  echo "No encuentro la bóveda en $BOVEDA" >&2
  exit 1
fi

rsync -a --delete --exclude='.obsidian/' --exclude='.trash/' --exclude='*.py' "$BOVEDA/" content/
git status --short -- content
