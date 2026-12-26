# Battlefield 4 — Clean Probe

**Target:** Battlefield 4 (Frostbite 3 generation)  
**Status:** Probe scaffold; requires in-game validation.

## Purpose

Establish an independent ReShade baseline for BF4. Do not inherit BF3 buffer indices, projection assumptions or depth settings.

## First capture pass

1. Use ReShade 6.7.3 and start in the single-player campaign.
2. Record executable/build, API, resolution, display mode and AA settings.
3. Open ReShade's Add-ons depth-buffer list and identify candidate buffers.
4. Select one candidate at a time. Check the ReShade depth view against:
   - static world geometry at near, middle and far distances;
   - first-person weapon and hands;
   - moving objects and particles;
   - camera rotation and translation;
   - HUD elements and menus.
5. Run `GI_Battlefield_DepthProbe` from `Shared/Probe/DepthProbe.fx`.
6. Repeat with the game's AA options changed, noting when depth becomes unavailable or corrupted.
7. Save screenshots and the exact depth-buffer selection settings.

## BF4-specific questions

- Does the selected depth buffer cover the weapon consistently?
- Does it contain HUD/UI, transparency or particle artefacts?
- Does depth remain stable during camera movement?
- Is depth precision usable at both close weapon distance and distant scenery?
- Does the buffer change with AA, resolution, fullscreen mode or graphics settings?
- Are there differences between campaign scenes, indoor/outdoor lighting and vehicle sections?

## VMB gate

Do not enable weapon blur yet. First establish reliable depth coverage and capture weapon animation sequences (idle, walk, sprint, fire, reload, swap). No native motion-vector claim is permitted without evidence of an actual velocity source.

## Capture naming

Use `BF4_<scene>_<AA>_<buffer-index>_<state>.png`, and include a short text note describing the selected buffer and visible defects.
