#!/bin/sh

mkdir build
cd build

cmake ${CMAKE_ARGS} -GNinja .. \
      -DCMAKE_BUILD_TYPE=Release \
      -DBUILD_EXAMPLES:BOOL=ON \
      -Dtomlplusplus_BUILD_TESTS=ON \
      -Dtomlplusplus_USE_VENDORED_LIBS=OFF

cmake --build . --config Release
cmake --build . --config Release --target install
if [[ "${CONDA_BUILD_CROSS_COMPILATION}" != "1" ]]; then
ctest --no-tests=error --output-on-failure -C Release
fi
