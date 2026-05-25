# Dot. Pixel art editor

Editor di pixel art scritto in C++ con [Raylib](https://www.raylib.com/) e CMake. Supporta build desktop e WebAssembly per distribuzione su itch.io.

## Requisiti

- CMake 3.14+
- Compilatore C++17
- Per la build desktop su Windows: Visual Studio Build Tools e Ninja

## Build desktop

```powershell
cmake -B build
cmake --build build
```

Su Windows, con Visual Studio Build Tools e Ninja già configurati:

```powershell
.\scripts\build-desktop.bat
```

L'eseguibile viene generato in `build/Dot.exe`.

## Build WebAssembly

Prerequisito: ambiente [Emscripten](https://emscripten.org/) attivo.

```powershell
emcmake cmake -B build-web
cmake --build build-web
```

I file per itch.io saranno nella cartella `build-web`.

## Licenza

Progetto in sviluppo.
