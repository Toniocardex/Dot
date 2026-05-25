@echo off
setlocal

set "ROOT=%~dp0.."
set "EMSDK=C:\Users\Anton\emsdk"
set "NINJA=C:\Users\Anton\DevTools\ninja\ninja.exe"

if not exist "%EMSDK%\emsdk_env.bat" (
    echo emsdk non trovato in "%EMSDK%".
    exit /b 1
)

if not exist "%NINJA%" (
    echo ninja.exe non trovato in "%NINJA%".
    exit /b 1
)

call "%EMSDK%\emsdk_env.bat"
if errorlevel 1 exit /b 1

emcmake cmake -S "%ROOT%" -B "%ROOT%\build-web" -G Ninja -DCMAKE_MAKE_PROGRAM="%NINJA%"
if errorlevel 1 exit /b 1

cmake --build "%ROOT%\build-web"
if errorlevel 1 exit /b 1

echo Build WebAssembly completata in "%ROOT%\build-web".
