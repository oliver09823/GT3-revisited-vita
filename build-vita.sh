#!/bin/sh
set -e
cd "$(dirname "$0")"
cmake -S . -B build-vita \
  -DCMAKE_TOOLCHAIN_FILE=$VITASDK/share/vita.toolchain.cmake \
  -DCMAKE_BUILD_TYPE=Release -DCMAKE_PROJECT_INCLUDE=$PWD/cmake/vita_overrides.cmake -DCMAKE_POSITION_INDEPENDENT_CODE=OFF \
  -DGT3R_BUILD_TOOLS=OFF -DGT3R_BUILD_TESTS=OFF -DGT3R_GLES=OFF \
  -DCMAKE_CXX_STANDARD_LIBRARIES="-Wl,--whole-archive -lpthread -Wl,--no-whole-archive" -DCMAKE_EXE_LINKER_FLAGS="-Wl,--gc-sections" -DCMAKE_CXX_FLAGS="-ffunction-sections -fdata-sections -Wno-psabi -D_GNU_SOURCE -include $PWD/src/platform/vita/vita_compat.h"
cmake --build build-vita --target "${1:-gt3r_engine}" -- -k -j"$(nproc)" 2>&1 | tee build-vita.log
echo "=== errors ==="
grep -E "error:|undefined reference" build-vita.log | sort | uniq -c | sort -rn | head -40 || true
