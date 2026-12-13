#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"
command -v uv >/dev/null 2>&1 || { echo "Error: uv is required; install it using its official instructions." >&2; exit 1; }
uv sync --frozen
echo "Environment ready. Data sources and requirements are described in data/README.md."
