# Under-Desk Removable Armrest - OpenSCAD Prototype

This is a first-pass parametric design for a 3D-printed under-desk armrest.
It uses a permanent under-desk mounting plate with a female dovetail rail and a removable armrest cartridge with a male dovetail carriage.

## Files

- `00_assembly_preview.scad` - non-printing visual assembly preview
- `01_under_desk_mount_plate.scad` - permanent plate screwed only to underside of desk
- `02_sliding_carriage.scad` - removable male dovetail carriage
- `03_side_bracket_left.scad` - triangular side bracket
- `04_side_bracket_right.scad` - mirrored triangular side bracket
- `05_arm_beam.scad` - hollow box beam
- `06_top_pad.scad` - rounded arm pad
- `armrest_common.scad` - shared parameters and modules

## First prototype notes

- Start with PLA for test fit only.
- Use PETG/ASA/ABS for the real version if the armrest will stay loaded all day.
- Dovetail clearance is currently `0.30 mm` per side in `armrest_common.scad`.
- M5 hardware is assumed for structural joints and dovetail locking bolts.
- The female dovetail is intentionally printable with about 45-degree surfaces.
- The design is not mechanically validated; treat this as a shape/fit prototype before trusting body weight to it.

## Suggested print orientation

- Mount plate: desk side down for flatness, or rail side up for cleaner dovetail surfaces.
- Sliding carriage: flat bottom down, male dovetail up.
- Side brackets: flat on their side.
- Beam: long face down.
- Pad: top up if you want better top finish; top down if using textured PEI and want texture on the contact surface.
