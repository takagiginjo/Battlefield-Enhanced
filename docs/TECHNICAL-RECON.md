# Technical reconnaissance

This phase determines what each game actually exposes to ReShade. Engine family is a useful clue, not proof of identical buffer layouts or behaviour. BF3 and BF4 now have independent clean-room probe plans and share only a diagnostic depth-visualization shader.

## Probe files

- [Shared depth diagnostic shader](../Shared/Probe/DepthProbe.fx)
- [Battlefield 3 capture plan](../Battlefield-3/Probe/README.md)
- [Battlefield 4 capture plan](../Battlefield-4/Probe/README.md)

The diagnostic shader visualizes ReShade's currently selected linearized depth. It does not identify the correct buffer automatically, prove depth precision, reveal motion vectors, or guarantee HUD separation. The user must still inspect the Add-ons depth-buffer list and capture representative scenes.

## Validation matrix

| Area | Battlefield 3 | Battlefield 4 | Evidence required |
|---|---|---|---|
| Depth buffer | Pending | Pending | ReShade depth view; correct scene coverage |
| Reversed-Z / depth range | Pending | Pending | Near/far and precision inspection |
| MSAA interaction | Pending | Pending | Compare AA states and depth availability |
| HUD contamination | Pending | Pending | HUD and world separation captures |
| Camera motion | Pending | Pending | Static scene during controlled camera movement |
| Weapon isolation | Pending | Pending | First-person weapon coverage across animations/materials |
| Motion vectors | Unverified | Unverified | Actual accessible velocity data, not inference |
| Injection order | Pending | Pending | Before/after HUD and post-processing comparisons |
| Performance | Pending | Pending | GPU and CPU frame-time measurements |

## Clean-room rules

- Do not reuse buffer indices, offsets, projection constants, depth ranges or shader assumptions between the games.
- Record the game build, ReShade version, API, resolution, display mode and AA state for every capture.
- Test indoor/outdoor scenes, near/far geometry, particles, transparency, weapon animation, vehicles and HUD.
- Treat a depth visualization as one diagnostic signal, not as automatic validation.
- Keep BF3 and BF4 probe settings separate even if early results look similar.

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
- Game executable/build and graphics API.
- Resolution, fullscreen mode, AA/MSAA settings and render scale.
- ReShade depth-buffer selection screenshot.
- Depth view in a static scene, during camera movement, and during weapon animation.
- HUD on/off comparison where possible.
- GPU and CPU frame-time baseline, then effect-by-effect measurements.

## Safety and compatibility

Do not assume multiplayer anti-cheat compatibility. Initial development and validation should be performed in the single-player campaigns. Do not use injection or modifications in protected online play unless the game's publisher explicitly permits them.

## Exit criteria

A game's probe is ready for shader integration only when depth selection is repeatable, HUD contamination is understood, camera motion is characterized, and the AA/depth interaction is documented. VMB remains experimental until weapon masking and rejection artefacts are demonstrated to be acceptable in varied scenes.
