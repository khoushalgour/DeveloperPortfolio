#!/usr/bin/env bash
# Usage: bash file_organizer.sh DIRECTORY
set -euo pipefail
if [ "$#" -ne 1 ] || [ ! -d "$1" ]; then echo "Usage: $0 DIRECTORY"; exit 1; fi
target="${1%/}"
shopt -s nullglob dotglob
for file in "$target"/*; do
  [ -f "$file" ] || continue
  name="$(basename "$file")"
  if [[ "$name" == *.* ]]; then ext="${name##*.}"; ext="$(printf '%s' "$ext" | tr '[:upper:]' '[:lower:]')"; else ext="no_extension"; fi
  mkdir -p "$target/$ext"
  mv -- "$file" "$target/$ext/"
  echo "Moved $name into $ext/"
done
echo "Organization complete."
