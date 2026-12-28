#!/bin/bash
# Copies the courses and the lessons into the app's assets.
cd "$(dirname "$0")/.." && mkdir -p app/assets/courses app/assets/lessons &&
  rm -f app/assets/courses/*.pgn app/assets/lessons/*.txt &&
  /bin/cp -f content/courses/*.pgn app/assets/courses/ &&
  /bin/cp -f content/lessons/*.txt app/assets/lessons/
