# Technical reconnaissance

This phase determines what each game actually exposes to ReShade. Engine family is a useful clue, not proof of identical buffer layouts or behaviour.

## Validation matrix

| Area | Battlefield 3 | Battlefield 4 | Evidence required |
|---|---|---|---|
| Depth buffer | Pending | Pending | ReShade depth view; correct scene coverage |
| Reversed-Z / depth range | Pending | Pending | Near/far and precision inspection |
| MSAA interaction | Pending | Pending | Compare MSAA off/on and depth availability |
| HUD contamination | Pending | Pending | HUD and world separation captures |
| Camera motion | Pending | Pending | Static scene during controlled camera movement |
| Weapon isolation | Pending | Pending | First-person weapon coverage across lighting/materials |
| Motion vectors | Unverified | Unverified | Actual accessible velocity data, not inference |
| Injection order | Pending | Pending | Before/after HUD and post-processing comparisons |
| Performance | Pending | Pending | GPU and CPU frame-time measurements |

## Probe reuse

- **Battlefield 3:** begin with the Need for Speed: The Run probe as a Frostbite 2-era reference.
- **Battlefield 4:** begin with the Need for Speed Rivals probe as a Frostbite 3 reference.

Do not copy offsets, depth selection rules, projection assumptions, or shader constants blindly. Re-identify the correct buffer in each title and record the game build, display mode, resolution, AA state and ReShade version.

## VMB 2.0 feasibility gates

VMB work is split into distinct claims:

1. **Camera-motion response:** determine whether camera motion can be estimated robustly.
2. **Weapon segmentation:** test whether a stable first-person weapon mask can be obtained. Record failures from animation, reloads, particles, transparency, lighting and weapon swaps.
3. **World rejection:** prevent the weapon mask from creating hard cut-outs or drawn boundaries in nearby geometry.
4. **True object velocity:** only implement vector-driven per-object blur if an actual usable velocity buffer is found and validated.
5. **Heuristic fallback:** if velocity data is unavailable, label any motion estimate as heuristic. Do not market it as native per-object vectors.

Initial quality targets: 8 and 16 samples only. No 32-sample mode in the initial design. Provide a clear off switch and conservative defaults.

## Capture protocol

For each game, collect:
- ReShade version and complete add-on/shader list.
- Game executable/build and API (DX11 where applicable).
- Resolution, fullscreen mode, AA/MSAA settings and render scale.
- ReShade depth-buffer selection screenshot.
- Depth view in a static scene, during camera movement, and during weapon animation.
- HUD on/off comparison where possible.
- GPU and CPU frame-time baseline, then effect-by-effect measurements.

## Safety and compatibility

Do not assume multiplayer anti-cheat compatibility. Initial development and validation should be performed in the single-player campaigns. Do not use injection or modifications in protected online play unless the game's publisher explicitly permits them.

## Exit criteria

A game's probe is ready for shader integration only when depth selection is repeatable, HUD contamination is understood, camera motion is characterized, and the AA/depth interaction is documented. VMB remains experimental until weapon masking and rejection artefacts are demonstrated to be acceptable in varied scenes.