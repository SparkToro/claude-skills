#!/usr/bin/env bash
# Copy the shared reference files into every skill that uses them.
# shared/references/ is the source of truth. Each skill keeps its own copy because
# uploaded skill zips must be self-contained.
#   scripts/sync-references.sh          copy shared files into each skill
#   scripts/sync-references.sh --check  fail if any skill's copy differs (used in CI)
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
shared="$root/shared/references"
mode="${1:-sync}"
status=0

for skill in "$root"/plugins/*/skills/*/; do
  refs="$skill/references"
  # Only skills that already carry the shared files take part.
  [[ -f "$refs/sparktoro-data-guide.md" ]] || continue
  for file in "$shared"/*.md; do
    name="$(basename "$file")"
    if [[ "$mode" == "--check" ]]; then
      if ! cmp -s "$file" "$refs/$name"; then
        echo "::error::$(basename "$skill")/references/$name differs from shared/references/$name (run scripts/sync-references.sh)"
        status=1
      fi
    else
      cp "$file" "$refs/$name"
    fi
  done
done

exit $status
