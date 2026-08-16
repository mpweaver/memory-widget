#!/usr/bin/env bash
set -euo pipefail

repo_url="https://github.com/mpweaver/memory-widget"

if omarchy plugin list --json | jq -e '.[] | select(.id == "user.memory")' >/dev/null; then
  echo "user.memory is already installed"
  exit 0
fi

omarchy plugin add "$repo_url" --enable --yes
omarchy bar move user.memory --section right

echo "Installed user.memory in the right side of the Omarchy bar"
