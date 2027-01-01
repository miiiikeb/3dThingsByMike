# Blower Inflator

Adapter for blowing up a pool toy with a Bosch GBL 18V-120 blower. It plugs inside the end of the blower's extender tube and feeds the toy's pinch valve. Designed in [OpenSCAD](https://openscad.org/).

**Status at 31 December 2026:** modelled and sliced, not printed or tested.

![Adapter](adapter.png)

## Features

- **Tapered plug**: 21.6 to 23.6 mm, stretches the rubbery extender tube (21.8 mm bore) to grip and seal
- **Tapered probe**: 8 to 10 mm, stretches the soft valve (8.2 mm bore) to seal
- **Long probe with a slotted tip**: reaches about 3 mm past the valve flap to hold it open, so the valve should not need pinching
- **Relief holes**: six 3.5 mm holes keep some air moving through the blower and limit pressure. Tape over some or all of them if filling is too slow

## Print settings

Load `Blower_Inflator_PETG_MK3S.ini` in PrusaSlicer (File > Import > Import Config). It is for an MK3S/MK3S+ (MMU2S Single) with a 0.4 mm nozzle.

- **Material**: PETG, 6 g, about 55 min
- **Layer height**: 0.2 mm
- **Walls and infill**: 4 walls, 100%
- **Brim**: 4 mm
- **Supports**: none
- **Orientation**: plug on the bed, probe up, as exported

## Use

1. Trim the brim, and smooth any strings or sharp edges off the probe tip.
2. Twist the plug into the extender tube.
3. Push the probe gently into the valve until it seals. Stop if it meets firm resistance.
4. Start on the lowest speed. Stop before the seams go tight, and top up by mouth if needed.

Support the valve by hand. The probe is the weakest part, and sideways load will snap it.

## If it does not fit

| Problem | Change |
|---|---|
| Plug loose or tight in the tube | `plugEndD` and `plugRootD`, together |
| Probe loose or tight in the valve | `sealD`, then `probeD` |
| Flap does not open, or the probe pushes too hard on it | `flapReach`. Use -3 to stop short of the flap and pinch the valve by hand |

## Measurements

- Extender tube: 21.8 mm bore, 32.5 mm lip diameter, 4.2 mm lip width.
- Valve: 8.2 mm bore, 18 mm deep to the flap.
