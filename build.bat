@echo off

echo Compilation started...

:: Set to x64 to match the libcurl library
set "PLATFORM=x64"
set "VC_PLATFORM=x64"
set "SDK_PLATFORM=x64"

:: Set Visual Studio environment variables for x64
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" %VC_PLATFORM%

:: Set Visual C++ include paths
set "VCROOT=C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Tools\MSVC"
for /d %%i in ("%VCROOT%\*") do set "VCVER=%%~nxi"

:: Set Windows SDK paths
set "SDKROOT=C:\Program Files (x86)\Windows Kits\10"
set "SDKVER=10.0.26100.0"

:: Set include paths (Visual C++ first, then Windows SDK)
set "INCLUDE=%VCROOT%\%VCVER%\include;%SDKROOT%\Include\%SDKVER%\ucrt;%SDKROOT%\Include\%SDKVER%\um;%SDKROOT%\Include\%SDKVER%\shared;%INCLUDE%"

:: Set library paths
set "LIB=%VCROOT%\%VCVER%\lib\%VC_PLATFORM%;%SDKROOT%\Lib\%SDKVER%\ucrt\%SDK_PLATFORM%;%SDKROOT%\Lib\%SDKVER%\um\%SDK_PLATFORM%;%LIB%"

:: Set executable paths
set "PATH=%VCROOT%\%VCVER%\bin\Hostx64\%VC_PLATFORM%;%SDKROOT%\bin\%SDKVER%\%SDK_PLATFORM%;%PATH%"

:: Set libcurl paths (adjust these paths if needed)
set "CURL_INCLUDE=include"
set "CURL_LIB=libcurl.lib"

echo Using Visual C++ Version: %VCVER%
echo Using Windows SDK Version: %SDKVER%
echo Platform: %PLATFORM%
echo INCLUDE: %INCLUDE%
echo LIB: %LIB%

:: Compile the project
echo Compiling source files...
cl /EHsc /MD /std:c++17 ^
   /I "%CURL_INCLUDE%" ^
   src\main.cpp ^
   src\convert.cpp ^
   src\BillBoxDialog.cpp ^
   src\S3Uploader.cpp ^
   /link ^
   /LIBPATH:"." ^
   %CURL_LIB% ^
   Ws2_32.lib ^
   Wldap32.lib ^
   Crypt32.lib ^
   Normaliz.lib ^
   Shlwapi.lib ^
   user32.lib ^
   gdi32.lib ^
   kernel32.lib ^
   comdlg32.lib ^
   advapi32.lib ^
   /SUBSYSTEM:WINDOWS ^
   /MACHINE:%PLATFORM% ^
   /out:gui.exe

if errorlevel 1 (
    echo Build failed...
    pause
    exit /b 1
) else (
    echo Compilation successful!
    echo.
    echo Output: gui.exe
)
