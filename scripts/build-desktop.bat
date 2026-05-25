@echo off
setlocal

set "ROOT=%~dp0.."
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
set "NINJA=C:\Users\Anton\DevTools\ninja\ninja.exe"

if not exist "%VSWHERE%" (
    echo vswhere.exe non trovato.
    exit /b 1
)

for /f "usebackq tokens=*" %%I in (`"%VSWHERE%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do (
    set "VSINSTALL=%%I"
)

if not defined VSINSTALL (
    echo Toolchain C++ di Visual Studio non trovata.
    exit /b 1
)

call "%VSINSTALL%\Common7\Tools\VsDevCmd.bat" -arch=x64 -host_arch=x64
if errorlevel 1 exit /b 1

if not exist "%NINJA%" (
    echo ninja.exe non trovato in "%NINJA%".
    exit /b 1
)

cmake -S "%ROOT%" -B "%ROOT%\build" -G Ninja -DCMAKE_MAKE_PROGRAM="%NINJA%"
if errorlevel 1 exit /b 1

cmake --build "%ROOT%\build"
