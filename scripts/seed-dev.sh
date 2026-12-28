#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_ROOT"

ARGS=("run" "--project" "Techora.Api" "--launch-profile" "http" "--" "--seed-demo")
if [[ "${1:-}" == "--force" ]]; then
  ARGS+=("--force")
fi

dotnet "${ARGS[@]}"
