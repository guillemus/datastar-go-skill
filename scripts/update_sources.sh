#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CACHE_DIR="$ROOT/.cache"
DOCS_DIR="$CACHE_DIR/datastar-docs"
FRAMEWORK_DIR="$CACHE_DIR/datastar-framework-repo"
GO_SDK_DIR="$CACHE_DIR/datastar-go-sdk-repo"

DOCS_URL="https://data-star.dev/docs.md"
FRAMEWORK_REPO="https://github.com/starfederation/datastar.git"
GO_SDK_REPO="https://github.com/starfederation/datastar-go.git"

mkdir -p "$DOCS_DIR"

clone_or_update() {
	local repo="$1"
	local dir="$2"

	if [ -d "$dir/.git" ]; then
		git -C "$dir" pull --ff-only
	else
		rm -rf "$dir"
		git clone --depth 1 "$repo" "$dir"
	fi
}

printf 'Refreshing Datastar docs...\n'
curl -fsSL "$DOCS_URL" -o "$DOCS_DIR/docs.md"

printf 'Refreshing Datastar framework repo...\n'
clone_or_update "$FRAMEWORK_REPO" "$FRAMEWORK_DIR"

printf 'Refreshing Datastar Go SDK repo...\n'
clone_or_update "$GO_SDK_REPO" "$GO_SDK_DIR"

export ROOT DOCS_URL FRAMEWORK_DIR GO_SDK_DIR FRAMEWORK_REPO GO_SDK_REPO
python3 - <<'PY'
import json
import os
import pathlib
import subprocess
from datetime import datetime, timezone

root = pathlib.Path(os.environ["ROOT"])

def head_sha(path: str) -> str:
    return subprocess.check_output(["git", "-C", path, "rev-parse", "HEAD"], text=True).strip()

state = {
    "updated_at": datetime.now(timezone.utc).isoformat(),
    "docs": {
        "url": os.environ["DOCS_URL"],
        "path": ".cache/datastar-docs/docs.md",
    },
    "repos": {
        "datastar-framework-repo": {
            "url": os.environ["FRAMEWORK_REPO"],
            "path": ".cache/datastar-framework-repo",
            "head": head_sha(os.environ["FRAMEWORK_DIR"]),
        },
        "datastar-go-sdk-repo": {
            "url": os.environ["GO_SDK_REPO"],
            "path": ".cache/datastar-go-sdk-repo",
            "head": head_sha(os.environ["GO_SDK_DIR"]),
        },
    },
}

(root / ".cache" / "source-state.json").write_text(json.dumps(state, indent=2) + "\n")
PY

printf 'Done. Cache refreshed in %s\n' "$CACHE_DIR"
