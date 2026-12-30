# Table Brace: Handover

For picking this work up in a new session. Written 31 December 2026. Read [readme.md](./readme.md) for the design and fitting steps, and [BoM.md](./BoM.md) for what to buy.

## Where it stands

- The design is final unless the test fit or load test shows a problem. Nothing has been bought, printed, or tested, as far as this file knows.
- It is on the `table-brace` branch, which is pushed to `origin`. **Keep it there until the braces are made**, then merge to `main`.
- `2403_SailBattenStay/Stay_V1.scad` has an uncommitted edit that is not part of this work. Leave it out of commits here.

## Next steps

1. Buy the parts. Check the tubes are 1000 mm long and deburr them.
2. Print the gauge and try it on a tube. If the fit is wrong, change `rodClear` and re-export both sockets and the gauge.
3. Check the estimated sizes listed below.
4. Print the sockets and shims, two of each. Set a 5 mm brim on the wall socket by hand, as it is not in the slicer profile.
5. Fit, following the readme.
6. Load test. Suggested: decide the working load (30 kg was used as an example), work up to twice that in steps, then hold it for 24 hours. Keep people clear from underneath. Look for whitening, cracks, movement at the anchors, and sag that keeps growing.
7. Update the status in the readme, then merge.

## Not yet confirmed

- **Table to shelf bracket screws**: the most important open item. The braces push the table away from the wall, about 700 N in the harsh case. The bracket hole size is unknown, so these screws are not in the BoM.
- **Top thickness**: 55 mm is estimated from a photo. It must be at least 45 mm for the table screws.
- **Bevel (37 mm) and skirting height (70 mm)**: also estimated from photos. An earlier photo estimate of the table size was about 25% too small, so do not trust these closely. The bevel matters most, as the table socket has to clear it.
- **Render thickness and brick type**: unknown. The anchors need at least 30 mm in the brick itself.
- **Long-term load**: PETG creeps under constant load, and the hand calculations only cover short loads.

## Decisions, and why

| Decision | Reason |
|---|---|
| Shims, not the M12 adjuster | Setting the height is a one-off job. The adjuster is kept in `M12_adjuster`, but it is sized for a 30 mm rod at 30 degrees |
| 50 mm setback | Less lift at the back of the table than a larger setback. The outward push hardly changes |
| 32.74 degrees | A stock 1 m tube fits uncut, and the wall socket clears the skirting |
| 31.8 mm steel tube, not timber | Two cost $19.10, against $74.80 for 35 mm oak dowel, and it is over four times harder to buckle |
| Round, not square | About equal in strength. Round tolerates twist between the sockets and avoids stress at the corners of a square hole. Square would cost about $4 more |
| No washers or end plugs | The tube edge presses on the plastic at about 11 MPa in the harsh case, well below the yield of PETG |
| AnkaScrews, no plugs | They go straight into the brick through the socket |

The harsh case is 1000 N (about 100 kg) on the front edge at one corner, with no help from the shelf brackets.

## Rebuilding

STL files are ignored by git, so they exist only on the computer that made them. If they are missing, or the model changes, export them again. In Git Bash, from this folder:

```bash
O="/c/Program Files/OpenSCAD (Nightly)/openscad.com"
for p in table_socket wall_socket gauge; do "$O" -D "part=\"$p\"" -o $p.stl Table_Brace.scad; done
for t in 1 2 4; do "$O" -D 'part="shim"' -D shimT=$t -o shim_$t.stl Table_Brace.scad; done
```

PrusaSlicer's command line version is `C:\Program Files\Prusa3D\PrusaSlicer\prusa-slicer-console.exe`.

After any change to the model:

- Read the OpenSCAD output. It should say `NoError`. `edgeMargin` and `bevelMargin` must be at least 2 (now 3.9 and 6.8), and `rodCut` is the rod length (now 1000.1 mm).
- Run `check_mesh.sh` on an ASCII export. Nearly all the overhang should be 35 degrees or less. The small steep areas are screw holes and seats. The parts are meant to print without supports.
- Changing `rodD` or `braceAngle` changes both sockets. `braceAngle` was solved to give a 1000 mm rod, so solve it again if the table depth, setback, or rod diameter changes.
- `valleyR`, `wallScrewX`, and the sleeve lobes in `wallLobes` were adjusted by hand to suit the 31.8 mm rod.

Last slice, in PETG with the supplied profile:

| Part | Filament | Time |
|---|---|---|
| Table socket | 75 g | 6 h 21 min |
| Wall socket | 99 g | 8 h 47 min |
| Shims 1, 2, and 4 mm | 6, 13, and 19 g | 30, 48, and 80 min |
| Gauge | 4 g | 16 min |

A full set is about 430 g.

## Working notes

- Python is not installed. Perl is available in Git Bash.
- Git has no name or email configured. Earlier commits passed the identity of the previous commit with `git -c user.name=... -c user.email=...`, and left the configuration alone.
- Bunnings stock is per store. Joondalup is the nearest.
