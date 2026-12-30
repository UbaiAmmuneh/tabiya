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

# The other replies along every line, once `find_replies` has written them.
if [ -f content/generated/replies.txt ]; then
  /bin/cp -f content/generated/replies.txt app/assets/replies.txt || exit 1
fi

# The store pages say how many openings there are.
COUNT=$(ls app/assets/courses/*.pgn | wc -l | tr -d ' ')
sed -i '' "s/^- [0-9]* opening courses/- $COUNT opening courses/" store/apple/description.txt store/play/full-description.txt
