#!/usr/bin/env bash
# Zip each skill for upload in claude.ai / Claude Desktop (Settings > Capabilities > Skills),
# ChatGPT and other assistants that take skill zips, plus one bundle with every skill.
# Each zip contains the skill folder at its root, which is the layout the uploaders expect.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
rm -rf "$out"
mkdir -p "$out"

# Never ship test material or OS junk, even if it ends up inside a skill folder.
exclude=('*.DS_Store' '*/tests/*' '*/test-runs/*' '*/__MACOSX/*')

for skill in "$root"/plugins/*/skills/*/; do
  name="$(basename "$skill")"
  (cd "$(dirname "$skill")" && zip -qr "$out/$name.zip" "$name" -x "${exclude[@]}")
  echo "built dist/$name.zip"
done

# Bundle: every skill folder side by side.
(cd "$root"/plugins/sparktoro/skills && zip -qr "$out/sparktoro-skills-all.zip" . -x "${exclude[@]}")
echo "built dist/sparktoro-skills-all.zip"
