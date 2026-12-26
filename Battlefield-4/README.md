# Battlefield 4

**Target:** Battlefield 4 single-player campaign  
**Engine generation:** Frostbite 3 generation  
**Probe:** Clean-room diagnostic scaffold created; in-game validation pending.

## Probe workflow

Follow [the BF4 probe capture plan](Probe/README.md) and use the shared [DepthProbe.fx](../../Shared/Probe/DepthProbe.fx).

Do not import BF3 buffer indices or assumptions. The shader only visualizes the selected linearized depth; it cannot choose the correct buffer for us.

## Research checklist

- [ ] Identify candidate depth buffers in ReShade.
- [ ] Verify world and first-person weapon coverage at near/mid/far distances.
- [ ] Check camera movement, particles, transparency and HUD contamination.
- [ ] Compare depth behaviour across AA settings.
- [ ] Record projection/depth-range behaviour and precision.
- [ ] Repeat checks across indoor/outdoor, vehicle and varied campaign scenes.
- [ ] Establish frame-time baseline.
- [ ] Investigate weapon segmentation and motion data only after depth validation.

## VMB

Weapon isolation is a research goal, not a confirmed capability. True per-object velocity data must not be assumed. Any image/depth-based fallback must be labelled heuristic and tested for edge artefacts.

All findings remain unverified until captured in the actual game build.
