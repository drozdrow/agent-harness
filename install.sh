#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<USAGE
Usage: $0 [--no-review] [--dry-run] TARGET_DIR

Copies the agent harness template (AGENTS.md, documents/, .pi/agents/) into TARGET_DIR.
Existing files are never overwritten; they are reported as "skip".

  --no-review  do not copy .pi/agents/ and remove the optional review blocks from AGENTS.md
  --dry-run    only print what would be copied
USAGE
}

no_review=0
dry_run=0
target=""
while [ $# -gt 0 ]; do
  case "$1" in
    --no-review) no_review=1 ;;
    --dry-run) dry_run=1 ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
    *) [ -z "$target" ] || { echo "Only one TARGET_DIR allowed" >&2; exit 2; }; target="$1" ;;
  esac
  shift
done
[ -n "$target" ] || { usage >&2; exit 2; }
[ -d "$target" ] || { echo "Target directory does not exist: $target" >&2; exit 1; }

src="$(cd "$(dirname "${BASH_SOURCE[0]}")/template" && pwd)"
target="$(cd "$target" && pwd)"
[ "$src" != "$target" ] || { echo "Target is the template itself" >&2; exit 1; }

copied=0
skipped=0
while IFS= read -r -d '' file; do
  rel="${file#"$src"/}"
  if [ "$no_review" -eq 1 ] && [[ "$rel" == .pi/agents/* ]]; then
    continue
  fi
  dest="$target/$rel"
  if [ -e "$dest" ]; then
    echo "skip   $rel (exists)"
    skipped=$((skipped + 1))
    continue
  fi
  echo "copy   $rel"
  copied=$((copied + 1))
  [ "$dry_run" -eq 0 ] || continue
  mkdir -p "$(dirname "$dest")"
  if [ "$no_review" -eq 1 ] && [ "$rel" = "AGENTS.md" ]; then
    awk '/<!-- BEGIN optional:review -->/{skip=1; next} /<!-- END optional:review -->/{skip=0; next} !skip' "$file" > "$dest"
  else
    cp "$file" "$dest"
  fi
done < <(find "$src" -type f -print0 | sort -z)

echo "Done: $copied copied, $skipped skipped$([ "$dry_run" -eq 0 ] || echo ' (dry run)')."
echo "Next: fill in the 'Project-specific information' section of $target/AGENTS.md (see README.md)."
