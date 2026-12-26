# Battlefield 3

**Target:** Battlefield 3 single-player campaign  
**Engine generation:** Frostbite 2 generation  
**Probe:** Clean-room diagnostic scaffold created; in-game validation pending.

## Probe workflow

Follow [the BF3 probe capture plan](Probe/README.md) and use the shared [DepthProbe.fx](../../Shared/Probe/DepthProbe.fx).

Do not import BF4 buffer indices or assumptions. The shader only visualizes the selected linearized depth; it cannot choose the correct buffer for us.

## Research checklist

- [ ] Identify candidate depth buffers in ReShade.
- [ ] Verify world and first-person weapon coverage at near/mid/far distances.
- [ ] Check camera movement, particles, transparency and HUD contamination.
- [ ] Compare depth behaviour across AA/MSAA settings.
- [ ] Record projection/depth-range behaviour and precision.
- [ ] Establish frame-time baseline.
- [ ] Investigate weapon segmentation and motion data only after depth validation.

## VMB

Weapon isolation is a research goal, not a confirmed capability. True per-object velocity data must not be assumed. Any image/depth-based fallback must be labelled heuristic and tested for edge artefacts.

All findings remain unverified until captured in the actual game build.
