#!/usr/bin/env bash
set -euo pipefail

echo "Checking openspec CLI..."

if ! command -v openspec &>/dev/null; then
  echo "WARNING: openspec CLI not found in PATH."
  echo "Install: npm install -g openspec"
  exit 1
fi

version=$(openspec --version 2>/dev/null || echo "unknown")
echo "Found openspec v${version}"

# Symlink wrapper to ~/.local/bin
TARGET_DIR="${HOME}/.local/bin"
SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

mkdir -p "$TARGET_DIR"
chmod +x "${SCRIPT_DIR}/bin/dk-opsx-cli"
ln -sf "${SCRIPT_DIR}/bin/dk-opsx-cli" "${TARGET_DIR}/dk-opsx-cli"

if [[ ":$PATH:" != *":${TARGET_DIR}:"* ]]; then
  echo "Add to PATH: export PATH=\"\$PATH:${TARGET_DIR}\""
fi

echo "dk-opsx: setup complete"
