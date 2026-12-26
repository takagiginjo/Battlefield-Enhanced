# Battlefield 4

**Target:** Battlefield 4 single-player campaign  
**Probe starting point:** Need for Speed Rivals (Frostbite 3 reference)  
**Status:** Reconnaissance — not yet validated

## First tasks

- Reuse the Rivals probe as a starting configuration, not as a drop-in preset.
- Identify and verify the correct depth buffer in Battlefield 4.
- Record depth precision, projection behaviour and MSAA interaction.
- Check HUD contamination and possible pre-HUD effect opportunities.
- Characterize first-person weapon visibility and camera movement.
- Evaluate whether any genuine motion-vector data is accessible.

## VMB

Weapon isolation is a research goal. A stable mask is not yet confirmed, and true per-object velocity data must not be assumed. Any fallback based on image/depth heuristics must be documented as heuristic and tested for edge artefacts.

See [technical reconnaissance](../docs/TECHNICAL-RECON.md).