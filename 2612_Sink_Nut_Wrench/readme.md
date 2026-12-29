# Sink Waste Nut Wrench

A socket wrench for the 44.8 mm x 6 mm hex backnut that holds a bathroom sink waste in place. Designed entirely in [OpenSCAD](https://openscad.org/) with BOSL2.

**Status:** not yet printed or tested.

## Features

- **Thread pocket** – 43 mm bore, 17.5 mm deep, clears the thread
- **Central hole** – 30 mm, saves filament and removes the unsupported bridging where the bar holes cross
- **Shoulder in the socket** – seats on the nut and keeps the rim 0.5 mm clear of the sink
- **Tommy bar holes** – three crossed holes for a 10 mm bar or screwdriver shank, with flat bridged tops. The six openings sit midway between the nut slots, so the bar can be moved every 60 degrees
- **Minimum height** – 38.5 mm, calculated from the thread, bar and `web` (5 mm of solid either side of the bar holes)
- **Reinforcing screws** – six M3x20 socket head cap screws with side-entry nut traps clamp the socket wall to the solid base. They sit behind the end of each flat that is loaded when tightening
- **Fit gauge** – short ring with the same socket, to check the fit first

## Parts

Set `part` in `SinkNutWrench.scad` to `wrench`, `gauge` or `section` (cutaway, for viewing only).

## Print Settings

Load `SinkNutWrench_PETG_MK3S.ini` in PrusaSlicer (File > Import > Import Config). It is the stock 0.20mm QUALITY profile with Prusament PETG for an MK3S/MK3S+ (MMU2S Single), with more walls, solid layers and infill.

- **Material**: PETG
- **Layer height**: 0.2 mm
- **Walls**: 8, for a strong socket wall (8.9 mm at the hex corners, 70 mm body)
- **Solid layers**: 6 top and bottom
- **Infill**: 40% gyroid
- **Supports**: None
- **Orientation**: Upright as modelled, socket up

## Assembly

1. Slide an M3 nut into each side slot until it lines up with the screw hole.
2. Push each screw down from the rim, through the thin printed skin above the nut (or clear it with a 3 mm drill).
3. Tighten until snug only. The heads must sit below the rim.

## Measurements

- Nut measured at 44.8 mm across the flats, 39.5 mm internal diameter.
- The internal diameter suggests a 1 1/4" BSP thread (41.9 mm outside diameter), which the 43 mm bore clears.
- Thread is 15 mm long including the nut. The pocket leaves 3 mm spare past its end. Anything below the thread must be under 30 mm diameter, and stop short of the bar.
