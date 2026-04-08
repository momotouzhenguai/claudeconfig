#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

python3 - <<'PY'
import re
import sys
from pathlib import Path

agents_dir = Path("codex/agents")
manifest = Path("codex/AGENTS.md").read_text(encoding="utf-8")

managed_names = []
for path in sorted(agents_dir.glob("*.toml")):
    text = path.read_text(encoding="utf-8")
    match = re.search(r'^name\s*=\s*"([a-z0-9_]+)"\s*$', text, re.MULTILINE)
    if not match:
        print(f"FAIL: missing name field in {path}")
        sys.exit(1)
    managed_names.append(match.group(1))

start = manifest.find("- `~/.codex/agents/`")
end = manifest.find("- `~/.agents/skills/`", start)
if start == -1 or end == -1:
    print("FAIL: codex/AGENTS.md missing agents section markers")
    sys.exit(1)

section = manifest[start:end]
listed_names = re.findall(r"`([a-z0-9_]+)`", section)

managed_set = set(managed_names)
listed_set = set(listed_names)

missing = sorted(managed_set - listed_set)
extra = sorted(listed_set - managed_set)

if missing or extra:
    if missing:
        print("FAIL: codex/AGENTS.md missing agent names:")
        for name in missing:
            print(name)
    if extra:
        print("FAIL: codex/AGENTS.md lists unknown agent names:")
        for name in extra:
            print(name)
    sys.exit(1)

print("PASS: codex agent manifest matches installed agent definitions")
PY
