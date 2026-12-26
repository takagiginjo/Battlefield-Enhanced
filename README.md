# Gughech Industries — Battlefield Enhanced

A modular ReShade enhancement project for **Battlefield 3** and **Battlefield 4**.

The project aims to give both campaigns a cohesive visual treatment while respecting their different Frostbite generations. Shared artistic goals do not mean shared assumptions about depth, motion data, injection order, or anti-aliasing behaviour.

## Targets

| Game | Starting probe lineage | Status |
|---|---|---|
| Battlefield 3 | Need for Speed: The Run / Frostbite 2-era | Reconnaissance |
| Battlefield 4 | Need for Speed Rivals / Frostbite 3 | Reconnaissance |

Existing probes are starting points only. Each game must be validated independently before its configuration is considered supported.

## Planned features

- Adjustable colour grading, tonemapping and LUT workflow.
- Configurable bloom and restrained highlight response.
- Independent chromatic aberration and vignette controls.
- Adjustable peripheral defocus, independent of chromatic aberration.
- Optional sharpening with a true neutral/off position; never forced.
- Ambient-occlusion experiments only where depth quality and performance justify them.
- **VMB 2.0 research:** weapon/object isolation, camera-motion handling and conservative rejection. True per-object motion vectors will not be claimed unless the game actually exposes usable data; heuristic masks will be identified as such.
- HUD-aware effect ordering wherever the game's render pipeline permits it.

## Project principles

1. Preserve the game's intended image; avoid forced film grain, excessive sharpening and gratuitous blur.
2. Keep effects independently adjustable through the ReShade GUI.
3. Prefer stable, documented techniques over impressive but fragile tricks.
4. Profile on representative hardware, including mid-range GPUs and CPU-limited systems.
5. Keep Battlefield 3 and Battlefield 4 configurations separate where engine behaviour differs.
6. Document known limitations, compatibility notes and tested settings.

## Development status

This repository currently contains project documentation and a validation plan. No game-specific shader, depth preset or VMB implementation is declared production-ready yet.

See [Technical reconnaissance](docs/TECHNICAL-RECON.md), [Battlefield 3](Battlefield-3/README.md), [Battlefield 4](Battlefield-4/README.md), and [Shared effects](Shared/README.md).

## Requirements (planned baseline)

- ReShade 6.7.3 as the initial compatibility target.
- Game-specific depth-buffer verification.
- Screenshots and buffer captures from the actual game build before tuning or publishing presets.

## Credits

Gughech Industries — open modding project.