# 04 — Niri-to-Spheradian 2D Compositor Conversion Plan

## 1. License & Repository Boundary
- `niri` (`v26.04`) is licensed under **GPL-3.0**.
- `spheradian/spheradian` (3D `wgpu`/Smithay compositor) is licensed under **Apache-2.0**.
- Therefore, all Rust modifications to `niri` live strictly as reproducible patches in `patches/niri/*.patch` (GPL-3.0) inside `mendsec/spheradian-workstation` and are never copied into `spheradian/spheradian`.

---

## 2. Conversion Roadmap (`v0.2.0` → `v0.4.0`)

| Phase | Status | Feature | Mechanism | Latency / Ergonomics Budget |
|---|---|---|---|---|
| **P1** | **Done** | **Hot-Edge Panning** | Rust patch in `niri` pointer motion handler (`0001-hot-edge-panning.patch`) | Edge zone `<= 4 px`, cooldown `380 ms`; triggers `focus_left()` / `focus_right()` |
| **P1** | **Done** | **Spheradian Warp / Teleport Shader** | Native Niri `custom-shader` GLSL in `animations { window-open / window-close }` | `120–140 ms` `ease-out-cubic` subtle cyan/teal spatial materialize; `0` continuous GPU idle cost |
| **P2** | **In Progress** | **MRU Window Switcher (`CMP-03`) & Domain Badge** | `scripts/window_switcher.py` (`Alt+Tab`/`Super+Tab`) + compositor `24 px` header cap (`★ ■ ● ◆ ▲`) | `<= 15 ms` MRU rank across all Galaxies; unforgeable domain motif |
| **P3** | **Planned** | **Free Drag-Swap & Galaxy Warp** | Pointer drag-drop across columns and Overview Galaxies | Seamless column reorder + Galaxy teleport |

---

## 3. Hot-Edge Panning State Machine
1. Pointer moves to `x <= 4.0` (left edge) or `x >= output_width - 4.0` (right edge).
2. If not already dwelling on that edge, record `edge_enter_time`.
3. Once `elapsed >= 160 ms` and `last_pan_elapsed >= 380 ms`:
   - Left edge → `focus_column_left()`
   - Right edge → `focus_column_right()`
   - Reset `last_pan_time` so the user never overshoots multiple columns unintentionally.
4. Moving away from the `4 px` edge resets `edge_enter_time` immediately.
