#!/bin/sh
set -e
cd "$(dirname "$0")"
cmake -S . -B build-vita \
  -DCMAKE_TOOLCHAIN_FILE=$VITASDK/share/vita.toolchain.cmake \
  -DCMAKE_BUILD_TYPE=Release \
  -DGT3R_BUILD_TOOLS=OFF -DGT3R_BUILD_TESTS=OFF -DGT3R_GLES=OFF \
  -DCMAKE_CXX_FLAGS="-Wno-psabi -D_GNU_SOURCE -include $PWD/src/platform/vita/vita_compat.h"
cmake --build build-vita --target "${1:-gt3r_engine}" -- -k -j"$(nproc)" 2>&1 | tee build-vita.log
echo "=== errors ==="
grep -E "error:|undefined reference" build-vita.log | sort | uniq -c | sort -rn | head -40 || true
