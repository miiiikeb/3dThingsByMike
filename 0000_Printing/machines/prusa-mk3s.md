# Original Prusa MK3S/MK3S+

Sliced as `Original Prusa i3 MK3S & MK3S+ MMU2S Single` in PrusaSlicer 2.9.8 (Prusa profiles 2.4.14).

## As fitted

Fill the gaps from the printer's menus. They cannot be read from the PC, because the printer is not connected to it.

| Item | Value | Where to find it |
|---|---|---|
| Nozzle | 0.4 mm brass, fitted date not recorded | |
| Model: MK3S or MK3S+ | not recorded | |
| MMU2S: fitted, or only the profile | not recorded | |
| Firmware | not recorded. The start G-code prompts for an update below 3.14.1 | Support menu |
| Steel sheet and surface | not recorded | |
| Live adjust Z, per sheet | not recorded | Settings > HW Setup > Steel sheets, or Live adjust Z |
| PID values, last calibrated | not recorded | Calibration > PID calibration |
| Extruder steps/mm | not recorded | `M503` over USB |
| Belt status, X / Y | not recorded | Support > Belt status |

## Slicer machine settings

The stock profile, unchanged, as at 02 January 2027. If one of these is ever changed, save it as a printer preset in `presets/printer/` and log it below.

| Setting | Value |
|---|---|
| Build volume | 250 x 210 x 210 mm |
| Layer height range, 0.4 mm nozzle | 0.07–0.25 mm |
| Retraction | 0.8 mm at 35 mm/s, 0.4 mm lift |
| Maximum speed, X / Y / Z / E | 200 / 200 / 12 / 120 mm/s |
| Maximum acceleration, X / Y / Z / E | 1000 / 1000 / 200 / 5000 mm/s² |
| Acceleration, extruding / retracting / travel | 1250 / 1250 / 1500 mm/s² |
| Jerk, X / Y / Z / E | 8 / 8 / 0.4 / 4.5 mm/s |
| Flow (`M221`) | 95% at layers of 0.075 mm and up |
| Usual print profile | 0.20mm QUALITY @MK3 |

Stealth mode limits X and Y to 100 mm/s and 960 mm/s².

## Changing from PETG to PLA

Flush at 250 °C until the plastic runs clean, then cool before printing. About 100 mm of filament was enough on 02 January 2027. The [stringing test](../tests/Stringing_Test/) G-code does this by itself and then waits for the knob.

## Maintenance and change log

Nozzle changes, sheet changes, firmware, calibration, belts, lubrication, and faults. Newest first.

- **02 January 2027:** brass nozzle flushed from PETG to PLA, clean. Page started.
- **30 December 2026:** confirmed the nozzle is brass.
