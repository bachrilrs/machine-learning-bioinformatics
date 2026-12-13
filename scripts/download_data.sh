#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST_DIR="$ROOT_DIR/data/raw/pfam/random_split"
TMP_DIR="$(mktemp -d)"
REPO_URL="https://gitlab.com/jeromefarinas/m2-bioinfo.git"
DATA_COMMIT="588b015491d2b1e0f8a53508b41339d96042e5a3"
DATA_PATH="RNN/random_split/random_split"
trap 'rm -rf "$TMP_DIR"' EXIT

command -v git >/dev/null 2>&1 || {
  echo "Error: git is required to retrieve the protein-family data." >&2
  exit 1
}

mkdir -p "$DEST_DIR"
git -C "$TMP_DIR" init -q
git -C "$TMP_DIR" remote add origin "$REPO_URL"
git -C "$TMP_DIR" fetch --depth 1 --filter=blob:none origin "$DATA_COMMIT"
git -C "$TMP_DIR" sparse-checkout init --cone
git -C "$TMP_DIR" sparse-checkout set "$DATA_PATH"
git -C "$TMP_DIR" checkout --detach FETCH_HEAD

[[ -d "$TMP_DIR/$DATA_PATH/train" && -d "$TMP_DIR/$DATA_PATH/dev" && -d "$TMP_DIR/$DATA_PATH/test" ]] || {
  echo "Error: expected train/dev/test data partitions were not found." >&2
  exit 1
}
cp -R "$TMP_DIR/$DATA_PATH/." "$DEST_DIR/"
echo "Protein-family data downloaded to data/raw/pfam/random_split/."
