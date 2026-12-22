mkdir build
cd build

:: Match the string-view support in the Windows Catch2 package.
cmake ^
    -G "Ninja" ^
    -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DCMAKE_CXX_FLAGS_INIT="/DCATCH_CONFIG_NO_CPP17_STRING_VIEW" ^
    -DCMAKE_INSTALL_SYSTEM_RUNTIME_LIBS_SKIP=True ^
    -DBUILD_EXAMPLES:BOOL=ON ^
    -DCMAKE_PREFIX_PATH="%LIBRARY_PREFIX%" ^
    -Dtomlplusplus_BUILD_TESTS=ON ^
    -Dtomlplusplus_USE_VENDORED_LIBS=OFF ^
    %SRC_DIR%
if errorlevel 1 exit 1

:: Build.
cmake --build . --config Release
if errorlevel 1 exit 1

:: Install.
cmake --build . --config Release --target install
if errorlevel 1 exit 1

:: Test
ctest --no-tests=error --output-on-failure -C Release
if errorlevel 1 exit 1
