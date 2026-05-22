#!/bin/bash

set -euo pipefail

VAULT_DIR="$HOME/vault"
cd "$VAULT_DIR"

git add -A

if git diff --cached --quiet; then
	exit 0
fi


git commit -m "vault backup: $(date -u +%Y-%m-%dT%H:%M)"

git push origin "$(git branch --show-current)"
