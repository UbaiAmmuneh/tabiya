#!/bin/bash
# hf.sh <command…>: the HyperFrames CLI in the film's folder, without telemetry
cd "$(dirname "$0")/.." || exit 1; cd film || exit 1; export HYPERFRAMES_NO_TELEMETRY=1 DO_NOT_TRACK=1
exec npx -y hyperframes@0.10.84 "$@"
