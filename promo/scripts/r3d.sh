#!/bin/bash
# r3d.sh <shot,shot> <percent> <samples> [a-b]: renders pictures of the 3D shots into build/shots/<shot>_<percent>
cd "$(dirname "$0")/.." || exit 1; mkdir -p build; L=build/r3d_${1%%,*}_$2.txt
CYCLES_CONCURRENT_STATES_FACTOR=0.05 GUARD_MAX_SEC=${MAX:-100} ../tools/guard.sh heavy "${BLENDER:-/Applications/Blender.app/Contents/MacOS/Blender}" -b --factory-startup --python-exit-code 1 -P scripts/film3d.py -- "$@" > $L 2>&1
grep "SHOT\|Error\|error:\|line [0-9]\|guard" $L | tail -12
