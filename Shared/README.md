# Shared effects

This directory is reserved for effects and documentation that can be shared between the two game targets.

## Intended modules

- Colour grading and tonemapping controls.
- Bloom and highlight response.
- Chromatic aberration.
- Peripheral defocus.
- Vignette.
- Optional sharpening.
- Experimental VMB components where the required inputs are verified.

Shared shader code must not force shared depth assumptions. Game-specific buffer acquisition, projection constants, masks and injection behaviour belong in each game's configuration layer.

No shader implementation is considered ready until its inputs, neutral settings, performance cost and failure modes are documented.