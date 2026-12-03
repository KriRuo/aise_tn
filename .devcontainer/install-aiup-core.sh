#!/usr/bin/env bash
set -euo pipefail

revision=ebd0681cb59bacb228226f751b20a0a680df4988
source_url=https://github.com/AI-Unified-Process/marketplace.git
workspace=$(git rev-parse --show-toplevel)
marketplace="$workspace/.aiup/marketplace"

if [ ! -e "$marketplace" ]; then
  mkdir -p "$workspace/.aiup"
  git clone --quiet --no-checkout "$source_url" "$marketplace"
  git -C "$marketplace" checkout --quiet --detach "$revision"
else
  actual=$(git -C "$marketplace" rev-parse HEAD)
  if [ "$actual" != "$revision" ]; then
    echo "AI Unified Process checkout at $marketplace is not at $revision; refusing to change it." >&2
    exit 1
  fi
fi

test -f "$marketplace/aiup-core/plugin.json"
test -f "$marketplace/aiup-core/skills/requirements/SKILL.md"
test -f "$marketplace/aiup-core/agents/uc-coverage-layered.md"
echo "AI Unified Process core plugin is ready at $marketplace/aiup-core."
