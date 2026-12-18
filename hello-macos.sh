#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This smoke test must run on macOS." >&2
  exit 1
fi

echo "macOS version:"
sw_vers
echo "Architecture: $(uname -m)"
echo "Bash: $BASH_VERSION"

scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT

printf 'Hello from GitHub Actions on macOS!\n' > "$scratch/hello.txt"
grep -Fqx 'Hello from GitHub Actions on macOS!' "$scratch/hello.txt"

echo "Smoke test passed."
