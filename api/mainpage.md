# ThorVG C++ API v1.2

| Header | Use it to |
| --- | --- |
| `thorvg.h` | Draw paths with @ref tvg::Shape, load images with @ref tvg::Picture, and group objects with @ref tvg::Scene. |
| `thorvg_lottie.h` | Control markers and frame transitions with @ref tvg::LottieAnimation. |
| `thorvg_media.h` | Play video with the experimental @ref tvg::Video API. |

## Draw your first shape

This example uses the software renderer to draw a blue rectangle into a 64 × 64 pixel buffer. It checks the center pixel after rendering.

```cpp
#include <thorvg.h>

int main()
{
    using namespace tvg;
    if (Initializer::init() != Result::Success) return 1;

    uint32_t pixels[64 * 64] = {};
    auto canvas = SwCanvas::gen();
    bool ok = false;
    if (canvas && canvas->target(pixels, 64, 64, 64, ColorSpace::ARGB8888) == Result::Success) {
        auto shape = Shape::gen();
        shape->appendRect(8, 8, 48, 48);
        shape->fill(0, 128, 255);
        canvas->add(shape);
        ok = canvas->draw() == Result::Success &&
             canvas->sync() == Result::Success;
    }
    delete canvas;
    Initializer::term();
    return ok && pixels[32 * 64 + 32] == 0xff0080ff ? 0 : 1;
}
```

## Rendering and ownership

- A @ref tvg::Canvas draws objects in the order you add them. Choose @ref tvg::SwCanvas for CPU rendering, @ref tvg::GlCanvas for OpenGL, or @ref tvg::WgCanvas for WebGPU.
- A successful @ref tvg::Canvas::add() transfers ownership of the paint to the canvas. To keep a separate reference, call @ref tvg::Paint::ref() before adding it and pair that call with @ref tvg::Paint::unref() when finished.
- Wait for @ref tvg::Canvas::sync() before reading the buffer or modifying the scene. For animated pictures, use @ref tvg::Animation to select the next frame.

## What's new in 1.2

- Use @ref tvg::ConicGradient to sweep colors around a center point.
- Set a target frame with @ref tvg::LottieAnimation::tweenTo() and advance the transition with @ref tvg::LottieAnimation::tween(float).

## API stability

- [Experimental APIs](experimental.html) may change in future releases.
- See [Deprecated APIs](deprecated.html) for recommended replacements.

Browse [thorvg.example](https://github.com/thorvg/thorvg.example) for complete C++ examples.
