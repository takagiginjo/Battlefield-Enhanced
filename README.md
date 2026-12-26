# Gughech Industries — Battlefield Enhanced

A modular ReShade enhancement project for **Battlefield 3** and **Battlefield 4**.

The project gives both campaigns a cohesive visual treatment while respecting their different Frostbite generations. The technical probes are being built cleanly for each title; no mystery offsets or borrowed buffer assumptions.

## Targets

| Game | Engine generation | Probe status |
|---|---|---|
| Battlefield 3 | Frostbite 2 generation | Clean depth probe scaffold created; in-game validation pending |
| Battlefield 4 | Frostbite 3 generation | Clean depth probe scaffold created; in-game validation pending |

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

The first clean diagnostic shader and separate BF3/BF4 capture plans are now in the repository. The depth probe is a diagnostic aid, not proof that a selected buffer is correct. No game-specific depth preset or VMB implementation is declared production-ready.

See [Technical reconnaissance](docs/TECHNICAL-RECON.md), [Battlefield 3 probe](Battlefield-3/Probe/README.md), [Battlefield 4 probe](Battlefield-4/Probe/README.md), and [Shared effects](Shared/README.md).

## Requirements (initial target)

- ReShade 6.7.3.
- Game-specific depth-buffer verification.
- Screenshots and buffer captures from the actual game build before tuning or publishing presets.

## Credits

Gughech Industries — open modding project.
