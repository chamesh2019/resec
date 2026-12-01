#!/usr/bin/env bash
set -euo pipefail

: "${VERSION:?Betterleaks version is required}"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

archive="$tmp_dir/betterleaks.tar.gz"
curl -fsSL "https://github.com/betterleaks/betterleaks/releases/download/v${VERSION}/betterleaks_${VERSION}_linux_x64.tar.gz" \
  -o "$archive"
tar -xzf "$archive" -C "$tmp_dir" betterleaks
chmod +x "$tmp_dir/betterleaks"

BETTERLEAKS_VALIDATE="${BETTERLEAKS_VALIDATE:-false}" "$tmp_dir/betterleaks" git \
  --redact \
  --report-format sarif \
  --report-path betterleaks-results.sarif
