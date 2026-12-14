# ImGui-Zig · Xoapp Client

An overlay-style menu template built with **Zig**, **Dear ImGui**, **GLFW**, and **OpenGL 4.0 Core**. It includes category navigation, toggles with toast notifications, a theme selector, and a demo preview with sound.

![Zig](https://img.shields.io/badge/Zig-0.17.0-F7A41D?logo=zig&logoColor=white)
![Dear ImGui](https://img.shields.io/badge/Dear%20ImGui-1.92.1-2C2C2C)
![OpenGL](https://img.shields.io/badge/OpenGL-4.0%20Core-5586A4?logo=opengl&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20macOS%20%7C%20Windows-informational)

---

## 🎬 Demo

[![Animated preview of the Xoapp Client menu](resources/demo.gif)](https://cdn.jsdelivr.net/gh/Xoappo/ImGui-Zig@main/resources/2026-12-14%2009-10-00.mp4)

▶️ **[Watch the full demo with sound (MP4, 55 s)](https://cdn.jsdelivr.net/gh/Xoappo/ImGui-Zig@main/resources/2026-12-14%2009-10-00.mp4)**
· [Original file in the repository](resources/2026-12-14%2009-10-00.mp4)

> The image above is an animated preview **without audio**. The link opens the original video —H.264 + AAC stereo— in the browser's media player, with sound.

<!--
  NOTE FOR MAINTAINERS
  GitHub does not play MP4 files hosted in the repository inline because
  raw.githubusercontent.com serves them as application/octet-stream.
  To get a native <video> player with sound inside the README:

  1. Open https://github.com/Xoappo/ImGui-Zig/edit/main/README.md
  2. Drag resources/2026-12-14 09-10-00.mp4 into the web editor.
  3. GitHub will generate a URL like https://github.com/user-attachments/assets/<UUID>.
  4. Add the player:

     <video src="https://github.com/user-attachments/assets/<UUID>"
            controls playsinline width="100%"
            poster="resources/demo-poster.jpg"></video>

  The GIF and the link with sound above work without this step.
-->

---

## ✨ Features

- Full-size main menu with a category sidebar.
- **Aimbot**, **Visual**, and **Appareance** categories.
- Toggles with animated toast notifications (0.4 s fade-out).
- Focus combo box and FOV slider.
- ESP settings and an RGB color picker.
- Three built-in themes: **Dark**, **Light**, and **Classic**.
- **Blur** mode with a panel background opacity control.
- Quick exit with `Ctrl + Q`.
- Window with a minimum size of `420 × 280` px.

---

## 📦 Dependencies

### Versions

| Dependency | Version | Role |
| --- | --- | --- |
| **Zig** | `0.17.0` (minimum `0.17.0-dev.1811+6716bf52e`) | Compiler and toolchain |
| **zglfw** | `0.10.0-dev` | Window, input, and OpenGL context |
| **GLFW** | `3.4` | Windowing backend (bundled with zglfw) |
| **zgui** | `0.6.0-dev` | Dear ImGui bindings for Zig |
| **Dear ImGui** | `1.92.1-docking` | Immediate-mode GUI (bundled with zgui) |
| **zopengl** | `0.6.0-dev` | OpenGL Core function loader |
| **OpenGL** | `4.0 Core` | Rendering API (GPU driver) |
| **system_sdk** | `0.3.0-dev` | Platform headers/libs (lazy dependency) |

`system_sdk` is downloaded automatically the first time you build on Linux/macOS. The other dependencies are **vendored** under `vendor/` as path dependencies, so they do not need to be downloaded.

### Compiled backend

`zgui` is compiled only with the **`glfw_opengl3`** backend:

```zig
const zgui = b.dependency("zgui", .{
    .target = target,
    .optimize = optimize,
    .backend = .glfw_opengl3,
});
```

The optional zgui extensions (ImPlot, ImGuizmo, node editor, knobs, test engine) are **not** compiled in this project.

### System requirements

| Platform | Requirements |
| --- | --- |
| **Linux** | C toolchain, `libc`, **X11** headers and library. Wayland is supported and loaded at runtime. |
| **macOS** | Xcode Command Line Tools (Cocoa, OpenGL, IOKit, Metal frameworks, etc.). |
| **Windows** | Zig toolchain (MinGW) + system libraries `gdi32`, `user32`, and `shell32`. |
| **GPU** | Driver with **OpenGL 4.0 Core** support. |

Installing dependencies on Linux:

```bash
# Debian / Ubuntu
sudo apt install build-essential pkg-config libx11-dev libxkbcommon-dev libwayland-dev

# Fedora
sudo dnf install gcc libX11-devel libxkbcommon-devel wayland-devel

# Arch Linux
sudo pacman -S base-devel libx11 libxkbcommon wayland
```

**Optional** tools for regenerating the demo assets:

- `ffmpeg` (generate the GIF, the poster, or extract audio from the MP4).
- `git` to clone the repository.

---

## 🚀 Building and running

```bash
git clone https://github.com/Xoappo/ImGui-Zig.git
cd ImGui-Zig

# Build (debug)
zig build

# Build and run
zig build run

# Optimized build
zig build run -Doptimize=ReleaseFast
```

The binary is generated at:

```text
zig-out/bin/zig_imgui_menu
```

### Build steps

`build.zig` does the following:

1. Creates the `zig_imgui_menu` executable from `src/main.zig`.
2. Imports **zglfw** and links the static `glfw` library.
3. Imports **zopengl** to load the OpenGL Core profile.
4. Imports **zgui** with the `glfw_opengl3` backend and links `imgui`.
5. Installs the artifact and defines the `run` step.

---

## 🎮 Usage

| Action | Result |
| --- | --- |
| Click a category | Switches the content panel |
| Check a checkbox | Enables the feature and shows a toast |
| `Theme` | Switches between Dark / Light / Classic |
| `Blur` + `Opacity` | Adjusts the menu background transparency |
| `Ctrl + Q` | Closes the application |

> The **Aimbot Focus** combo box and the theme currently share the `state.theme` field; if the project grows, they should be split into separate fields.

---

## 🗂️ Project structure

```text
ImGui-Zig/
├── build.zig                  # Build: exe, dependencies, backend, and run step
├── build.zig.zon              # Manifest: minimum Zig version and vendors
├── src/
│   ├── main.zig               # Entry point, GLFW window, OpenGL, loop, toast, themes
│   ├── menus/
│   │   └── panel_menus.zig    # Menu layout and per-category draw functions
│   └── structures/
│       └── panel_structs.zig  # State, Category, and category list
├── resources/
│   ├── 2026-12-14 09-10-00.mp4 # Original demo video (with audio)
│   ├── demo.gif               # Animated preview without sound
│   └── demo-poster.jpg        # Cover frame
├── vendor/
│   ├── zglfw/                 # GLFW 3.4 + Zig bindings
│   ├── zgui/                  # Dear ImGui + Zig bindings
│   └── zopengl/               # OpenGL loader
├── imgui.ini                  # Layout generated by ImGui (git-ignored)
├── .zig-cache/                # Build cache (git-ignored)
├── zig-out/                   # Build artifacts (git-ignored)
└── zig-pkg/                   # Downloaded packages (git-ignored)
```

### Module descriptions

- **`src/main.zig`**
  Initializes GLFW with OpenGL 4.0 Core, creates the `560 × 380` window titled **Xoapp Client**, loads OpenGL functions with zopengl, initializes zgui, and runs the render loop. It also contains:
  - `showPopup()`: records the toast message and expiration time.
  - `drawToast()`: draws the toast at the bottom center with a fade.
  - `applyTheme()`: applies ImGui's built-in color themes.

- **`src/structures/panel_structs.zig`**
  Defines the shared state and the category system:
  - `State`: all values editable through the UI.
  - `Category`: name + pointer to its draw function.
  - `categories`: static array with Aimbot, Visual, and Appareance.

- **`src/menus/panel_menus.zig`**
  Contains the main layout (`drawMainMenu`) and the `drawAim`, `drawVisual`, and `drawAppareance` functions. The active category is dispatched with `categories[state.selected].draw(state)`.

---

## 🏗️ Architecture

```text
main()
 ├─ zglfw.init()
 ├─ window hints → OpenGL 4.0 Core / double buffer
 ├─ zglfw.Window.create(560, 380)
 ├─ zopengl.loadCoreProfile(...)
 ├─ zgui.init(allocator)
 ├─ zgui.backend.init(window)
 ├─ applyTheme(state.theme)
 └─ while (!window.shouldClose())
      ├─ zglfw.pollEvents()
      ├─ Ctrl + Q → close
      ├─ gl.viewport(...)
      ├─ zgui.backend.newFrame(width, height)
      ├─ panels.drawMainMenu(&state)
      ├─ drawToast(&state)
      ├─ zgui.backend.draw()
      └─ window.swapBuffers()
```

The state is passed by pointer to zgui widgets, so ImGui modifies `State` fields directly without intermediate layers.

### State model (`State`)

| Field | Type | Purpose |
| --- | --- | --- |
| `selected` | `usize` | Index of the active category |
| `name_buf` | `[64:0]u8` | Reserved text buffer |
| `theme` | `i32` | Current theme: `0` dark, `1` light, `2` classic |
| `blur` | `bool` | Enables the semi-transparent background |
| `opacity` | `f32` | Background opacity in blur mode (`0.2`–`1.0`) |
| `aimbot_rage` / `aimbot_legit` / `aimbot_neck` | `bool` | Aimbot toggles |
| `aimfov` | `i32` | Aimbot FOV (`0`–`200`) |
| `esp_name` / `esp_box` / `esp_skeleton` / `esp_line` | `bool` | ESP toggles |
| `esp_color` | `[3]f32` | ESP RGB color |
| `toast_msg` | `[:0]const u8` | Active toast message |
| `toast_until` | `f64` | Timestamp when the toast expires |

---

## 🎞️ Demo assets

| File | Details |
| --- | --- |
| `resources/2026-12-14 09-10-00.mp4` | 55.48 s · 1280 × 720 · 50 fps · H.264 · AAC stereo 48 kHz |
| `resources/demo.gif` | 20 s · 560 px · 10 fps · no audio (~373 KB) |
| `resources/demo-poster.jpg` | 1280 × 720 cover frame |

The GIF is generated from seconds **16–36** of the original video. To regenerate it:

```bash
ffmpeg -ss 16 -t 20 -i "resources/2026-12-14 09-10-00.mp4" \
  -vf "fps=10,scale=560:-1:flags=lanczos,split[s0][s1];[s0]palettegen=max_colors=128:stats_mode=diff[p];[s1][p]paletteuse=dither=bayer:bayer_scale=3:diff_mode=rectangle" \
  -loop 0 resources/demo.gif
```

---

## 🧩 Vendored dependencies and upstream projects

| Vendor | Upstream project | License |
| --- | --- | --- |
| `vendor/zglfw` | [zig-gamedev/zglfw](https://github.com/zig-gamedev/zglfw) · GLFW 3.4 | zlib/libpng (GLFW) |
| `vendor/zgui` | [zig-gamedev/zgui](https://github.com/zig-gamedev/zgui) · Dear ImGui | MIT (Dear ImGui) |
| `vendor/zopengl` | [zig-gamedev/zopengl](https://github.com/zig-gamedev/zopengl) | MIT |

Each vendored directory keeps its own `README`, `build.zig`, and `LICENSE`.

---

## 📝 Notes and limitations

- This project is a **visual template**: the toggles and sliders do not implement any real game logic.
- It does not use a transparent framebuffer or click-through; it is a regular GLFW window.
- `imgui.ini`, `.zig-cache/`, `zig-out/`, and `zig-pkg/` are git-ignored.
- GitHub does not play repository-hosted MP4 files inline; that is why the demo uses a GIF plus a link to the video with sound. The HTML comment in the **Demo** section explains how to embed a native `<video>` player with a `user-attachments` URL if needed.
- The repository does not include its own `LICENSE` file. Add one before distributing the code.

---

## 🙌 Credits

- [Dear ImGui](https://github.com/ocornut/imgui) — Omar Cornut.
- [GLFW](https://www.glfw.org/) — the GLFW team.
- [zig-gamedev](https://github.com/zig-gamedev) — zgui, zglfw, zopengl, and system_sdk.
- [Zig](https://ziglang.org/) — language and toolchain.
