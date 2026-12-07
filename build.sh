#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
SKALD_ROOT="../Skald"
EXTRA_FLAGS=()

if [[ "$(uname -s)" == "Darwin" ]]; then
    EXTRA_FLAGS+=(-extra-linker-flags:-Wl,-rpath,/usr/local/lib)
fi

odin build . \
    -collection:gui="${SKALD_ROOT}" \
    -debug \
    ${EXTRA_FLAGS[@]+"${EXTRA_FLAGS[@]}"} \
    -out:build/zame

if [[ "${1:-}" == "run" ]]; then
    exec ./build/zame
fi
