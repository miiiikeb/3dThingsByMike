# Printing: machines, materials, and settings

What is known to work, what was tried, and when. One page per machine, per material, and per spool.

## Materials

| Material | Status | Nozzle (first / rest) | Bed | Preset | Last entry |
|---|---|---|---|---|---|
| [Panchroma Matte PLA](materials/panchroma-matte-pla.md) | Tested, good at 200 °C, provisional | 215 / 200 °C | 60 °C | `Panchroma Matte PLA` | 02 January 2027 |
| [PETG, Prusament profile](materials/petg.md) | In use | 250 / 250 °C | 85 / 90 °C | stock `Prusament PETG` | 02 January 2027 |
| [SUNLU PETG-CF](materials/sunlu-petg-cf.md) | Not tested, needs a hardened nozzle | 250 / 250 °C | 70 °C | config file only | 30 December 2026 |

## Spools

| Spool | Material | Left | Drying |
|---|---|---|---|
| [panchroma-army-beige-01](spools/panchroma-army-beige-01.md) | Panchroma Matte PLA | about 400 g | not recorded |

## Machines

| Machine | Nozzle fitted | Page |
|---|---|---|
| Original Prusa MK3S/MK3S+ | 0.4 mm brass | [prusa-mk3s.md](machines/prusa-mk3s.md) |

## Presets

`presets/` holds the PrusaSlicer presets made here. **The repo is the master copy.** Stock Prusa presets are not copied.

```bash
python 0000_Printing/sync_presets.py                                # compare, changes nothing
python 0000_Printing/sync_presets.py --install                      # repo to PrusaSlicer, then restart it
python 0000_Printing/sync_presets.py --import "Panchroma Matte PLA" # keep a change made in PrusaSlicer
```

## Tests

- [`tests/Stringing_Test`](tests/Stringing_Test/): temperature tower, 230 to 190 °C, for PLA. About 1 hour, 8 g.

## Keeping it useful

- Each page has **current settings** at the top and a dated **history** below, newest first.
- Log tests, problems, changes of setting, drying, and maintenance. Do not log every print.
- Say what was measured or seen, and what is a guess. Write "not recorded" rather than filling a gap.
- A project readme names its material and links here. It lists only the settings that differ.
- **Test results, drying, and faults go on the spool's page.** The material page holds the settings all its spools share.
- **Dryness cannot be measured here, so record drying instead:** "dried on [date], stored sealed since". A new spool is "new, not dried", because sealed spools can arrive damp.
- **A damp spool does not change the material settings.** Note it on the spool, dry it, and test again.
- Write the spool's ID on the spool. New spools start from [`spools/_template.md`](spools/_template.md), named maker, colour, and number.
- A new material starts from [`materials/_template.md`](materials/_template.md).
