#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "[1/6] shell syntax"
bash -n install.sh
bash -n install-claude.sh
bash -n install-codex.sh

echo "[2/6] help output"
bash install.sh --help >/dev/null

echo "[3/6] dry-run claude"
bash install.sh claude --dry-run >/dev/null

echo "[4/6] dry-run codex"
bash install.sh codex --dry-run >/dev/null

echo "[5/6] dry-run all"
bash install.sh all --dry-run >/dev/null

echo "[6/6] isolation checks"
bash scripts/check-codex-isolation.sh >/dev/null
bash scripts/check-claude-isolation.sh >/dev/null

echo "PASS: install validation checks passed"
