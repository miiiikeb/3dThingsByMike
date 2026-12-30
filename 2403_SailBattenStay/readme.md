# Sail Batten Stay

Strut that joins a sail batten (17.2 mm bore) to the mast trolley through an M10 stud, and bolts to the sail with four M5 bolts. Designed in [OpenSCAD](https://openscad.org/) with BOSL2.

**Status at 31 December 2026:** V1 and V2 have been used, and V2-type struts have broken. V3 is modelled and sliced, but not printed or load tested.

## Versions

| File | Notes |
|---|---|
| `Stay_V1.scad` | In use by 09 March 2024. |
| `Stay_V2.scad` | More plastic around the M5 nuts. |
| `Stay_V3.scad` | Far more plastic around the M10 nut. 95 x 60 x 31.8 mm. |

The broken struts in the photos have faceted sides, so they came from a version later than the V2 file here. That source has not been found.

## Why V3

When the sail is hoisted and the mast trolley binds, the stud is levered sideways. All four photographed struts broke at the M10 nut pocket, and two also lost a front M5 corner. The cracks ran across the layers, not between them, so V3 is still printed end-on.

At the nut, V3's cross-section is about 2.8 times as strong as V2's bending away from the sail, and 3.0 times along the mast. These figures come from geometry only.

The binding track still needs fixing. A jammed trolley may still break V3, or pass the load on to something else.

## Check before fitting V3

- [ ] The M10 stud reaches at least 15 mm into the strut.
- [ ] The M10 nut is no more than 8 mm thick.
- [ ] The batten can stop 13 mm further back than in V2.
- [ ] The stud and batten can sit 3 mm further from the sail.
- [ ] There is room for the 60 mm width.

## Print settings (V3)

Load `Stay_V3_PETG_MK3S.ini` in PrusaSlicer (File > Import > Import Config). It is for an MK3S/MK3S+ (MMU2S Single) with a 0.4 mm brass nozzle.

- **Material**: plain PETG, 149 g, about 10 h 25 min
- **Temperature**: nozzle 250 °C first layer, then 260 °C; bed 85 °C, then 90 °C
- **Layer height**: 0.2 mm
- **Walls and infill**: 8 walls, 100% rectilinear
- **Brim**: 5 mm
- **Supports**: none. Ignore the "collapsing overhang" warning: it is the nut pocket roof, which the nut supports
- **Orientation**: standing on the nose, as exported
- **Nut**: the printer pauses after the 15.0 mm layer. Drop in the M10 nut, then resume

The pause is set for V3 at this layer height. If `noseWall`, `m10NutDepth` or the layer height changes, move it to match the echoed `pauseZ`. Do not use this config for other parts.

## Filament

- Prusament PETG (240–260 °C) suits the config as it is.
- The Jaycar PETGs looked at (eSUN, Elegoo PETG Pro, Slic3D) are listed at 250 °C maximum, so they need a cooler config, not yet made.
- `Stay_V3_SUNLU_PETG-CF_MK3S.ini` and `SUNLU_PETG-CF_filament.ini` are for carbon fibre PETG, which needs a hardened nozzle. Do not use them with the brass one.

## To do

- Print V3 and test it on the boat.
- Commit and push from WSL (`/mnt/c/Users/Bench/3dThingsByMike`): Git on the Windows side has no identity or SSH key.
