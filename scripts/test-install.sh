#!/usr/bin/env bash
# Isolated installation tests. Does not modify the caller's real agent directories.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKDIR="$(mktemp -d "${TMPDIR:-/tmp}/skills-install-test.XXXXXX")"
trap 'rm -rf "$WORKDIR"' EXIT

TARGET="$WORKDIR/skills"
OTHER="$WORKDIR/preexisting"
mkdir -p "$TARGET" "$OTHER"
printf 'keep-me\n' > "$OTHER/README.txt"
printf 'original\n' > "$TARGET/unrelated-skill-placeholder"
mkdir -p "$TARGET/decision-driven"
printf 'user-owned\n' > "$TARGET/decision-driven/SKILL.md"

echo "== dry-run install =="
bash "$ROOT/scripts/skills.sh" install --target "$TARGET" --skill independent-verification --dry-run | grep "would install independent-verification"

echo "== conflict detection =="
if bash "$ROOT/scripts/skills.sh" install --target "$TARGET" --skill decision-driven; then
  echo "expected conflict for pre-existing decision-driven" >&2
  exit 1
fi
grep -q "user-owned" "$TARGET/decision-driven/SKILL.md"

echo "== selected install =="
bash "$ROOT/scripts/skills.sh" install --target "$TARGET" --skill independent-verification
test -L "$TARGET/independent-verification" -o -d "$TARGET/independent-verification"

echo "== idempotent reinstall =="
bash "$ROOT/scripts/skills.sh" install --target "$TARGET" --skill independent-verification | grep "unchanged independent-verification"

echo "== copy install =="
COPY_TARGET="$WORKDIR/copy-skills"
bash "$ROOT/scripts/skills.sh" install --target "$COPY_TARGET" --skill causal-analysis --copy
test -f "$COPY_TARGET/causal-analysis/SKILL.md"
test ! -L "$COPY_TARGET/causal-analysis"

echo "== list installed =="
bash "$ROOT/scripts/skills.sh" list --installed --target "$TARGET" | grep independent-verification

echo "== update =="
bash "$ROOT/scripts/skills.sh" update --target "$TARGET" --skill independent-verification | grep "unchanged independent-verification"

echo "== preserve unrelated files =="
grep -q "original" "$TARGET/unrelated-skill-placeholder"
grep -q "keep-me" "$OTHER/README.txt"

echo "== uninstall selected =="
bash "$ROOT/scripts/skills.sh" uninstall --target "$TARGET" --skill independent-verification
test ! -e "$TARGET/independent-verification"
grep -q "user-owned" "$TARGET/decision-driven/SKILL.md"

echo "== force replace conflict =="
bash "$ROOT/scripts/skills.sh" install --target "$TARGET" --skill decision-driven --force
test -f "$TARGET/decision-driven/SKILL.md"

echo "Install tests passed."
