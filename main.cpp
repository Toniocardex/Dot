#include "raylib.h"

#if defined(PLATFORM_WEB) || defined(__EMSCRIPTEN__)
    #include <emscripten/emscripten.h>
#endif

struct Component {
    virtual void Update() = 0;
    virtual void Draw() = 0;
    virtual ~Component() = default;
};

constexpr int screenWidth = 1280;
constexpr int screenHeight = 720;

void UpdateDrawFrame()
{
    BeginDrawing();
    ClearBackground({ 45, 55, 72, 255 });

    DrawText("Dot - Pixel Art Editor Engine", 20, 20, 20, LIGHTGRAY);

    EndDrawing();
}

int main()
{
    InitWindow(screenWidth, screenHeight, "Dot - Core Engine");

#if defined(PLATFORM_WEB) || defined(__EMSCRIPTEN__)
    emscripten_set_main_loop(UpdateDrawFrame, 0, 1);
#else
    SetTargetFPS(60);

    while (!WindowShouldClose()) {
        UpdateDrawFrame();
    }
#endif

    CloseWindow();
    return 0;
}
