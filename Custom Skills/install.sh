#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
scope="${1:-global}"
case "$scope" in
  global) target="$HOME/.cline/skills" ;;
  project) target="$PWD/.cline/skills" ;;
  *) echo "Usage: $0 [global|project]" >&2; exit 2 ;;
esac

mkdir -p "$target"
for dir in "$script_dir"/*/; do
  [ -f "${dir}SKILL.md" ] || continue
  name="$(basename "$dir")"
  cp -R "$dir" "$target/"
  printf 'Installed %s -> %s\n' "$name" "$target"
done
echo "Done. Enable Skills in Cline and check the Skills panel."
