#!/bin/bash
# np.sh <script> <args…>: runs a script with numpy
cd "$(dirname "$0")/.." || exit 1
exec uv run -q --no-project --python 3.12 --with numpy python "$@"
