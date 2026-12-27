#!/bin/bash
# Copies the course sources into the app's assets.
cd "$(dirname "$0")/.." && mkdir -p app/assets/courses && rm -f app/assets/courses/*.pgn &&
  /bin/cp -f content/courses/*.pgn app/assets/courses/
