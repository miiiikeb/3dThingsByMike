# Rack Hook

Extra hook for an over-the-door wire hook rack, so it holds more bags. It drops over the top rail in the gap between two wire hooks and leans on the bottom rail. No tools or screws. Designed in [OpenSCAD](https://openscad.org/).

**Status at 01 January 2027:** not yet printed or tested. The rack sizes are guesses from a photo, so measure before printing.

![Hooks on the rack](fitted.png)

## Measure first

| Measure | Parameter | Guess |
|---|---|---|
| Thickness of the top rail wire | `railD` | 5 mm |
| Top rail to bottom rail, centre to centre | `railGap` | 40 mm |
| Clear width between two wire hooks | `hookGap` | 35 mm |
| Space between the top rail and the door | `lipT` (must fit in it) | 3.5 mm |
| Top rail centre down to the inside bottom of a wire hook | `drop` (make it about 40 mm more) | 100 mm, so `drop` is 140 |

If the space behind the rail is tight, the rack will sit slightly further off the door.

## Features

- **Lower seat**: bags on the new hooks hang below the ones on the wire hooks
- **Printed on its side**: the layers run along the hook, so the load does not pull them apart
- **Wide, chamfered seat**: 16 mm, kinder to straps than the wire

## Print settings

Load `Rack_Hook_PETG_MK3S.ini` in PrusaSlicer (File > Import > Import Config). It is for an MK3S/MK3S+ (MMU2S Single) with a 0.4 mm nozzle.

- **Material**: PETG. PLA can slowly bend under a constant load
- **Hook**: 34 g, about 2 h 45 min each
- **Layer height**: 0.2 mm
- **Walls and infill**: 6 walls, 30% gyroid
- **Supports**: none
- **Orientation**: flat on its side, as exported

Set `part` to `gauge` and print that first. It is a thin clip that checks the fit on the rail.

## Load

Designed for 10 kg per hook. Calculated stress is about 6 MPa, treating the plastic as solid, which is low for PETG. This is not a tested rating. The rack and door have their own limit, which is not known, and the extra hooks add to what they carry.

## If it does not fit

| Problem | Change |
|---|---|
| Loose or tight on the rail | `clear` |
| Too wide for the gap | `width`, and check the stress it prints |
| Bags still crowd each other | `drop`, or alternate two lengths |
