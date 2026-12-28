#!/bin/bash
# Copies the courses and the lessons into the app's assets, except those named in content/DRAFTS.
cd "$(dirname "$0")/.." || exit 1
mkdir -p app/assets/courses app/assets/lessons
rm -f app/assets/courses/*.pgn app/assets/lessons/*.txt
copy() {
  local to=$1 file; shift
  for file in "$@"; do
    grep -qxF "$(basename "$file")" content/DRAFTS || /bin/cp -f "$file" "$to/" || exit 1
  done
}
copy app/assets/courses content/courses/*.pgn
copy app/assets/lessons content/lessons/*.txt
