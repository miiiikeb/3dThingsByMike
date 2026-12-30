# Two Level Bench

A two-level work bench on vertical legs, replacing the wall-braced table idea. To be designed in [OpenSCAD](https://openscad.org/).

**Status:** not started. This file holds what carries over from the wall brace project. The bench brief still has to be agreed.

## Background

The wall brace design (`2612_Table_Brace`) is complete but not built. It is kept on the `table-brace` branch, which is on GitHub and not merged. Leave that branch as it is. To read a file from it without switching:

```bash
git show table-brace:2612_Table_Brace/HANDOVER.md
```

## Known about the existing table and wall

- Measured: table 620 mm deep, 920 mm from the top of the skirting to the underside of the table
- Estimated from photos, so check before relying on them: top 55 mm thick (two plywood sheets), skirting 70 mm high, front corners bevelled 37 x 37 mm
- Together these put the underside of the table about 990 mm above the floor
- Table width was never measured. The brace model used 1200 mm as a guess
- The table sits on wall-mounted shelf brackets. Their screw holes are unknown
- The wall is rendered brick. Render thickness and brick type are unknown
- Loads were described as light, with no vice

## To decide

- Is the existing table one of the two levels, and does it stay on its wall brackets?
- Heights and sizes of both levels, and whether the lower one is a shelf or a work surface
- Two front legs with the wall carrying the back, or four legs and free-standing
- Leg material and size
- What is 3D printed: feet, leg sockets, shelf supports, or all of them
- Expected load on each level
- What stops it swaying. Vertical legs alone do not, so it needs fixing to the wall, bracing, or stiff joints

## Ideas that may carry over

- **Steel tube legs**: Metal Mate 31.8 x 1.2 mm galvanised round tube, 1 m for $9.55 and 3 m listed at $29.81. The 1 m length showed as in stock at Bunnings Joondalup on 31 December 2026. Longer legs buckle more easily, so check the strength again for the new length
- **Sockets**: the flowing lobed socket shape, the solid floor under the rod end, and the short gauge print to test the tube fit first. The model is `Table_Brace.scad` on `table-brace`
- **Height adjustment**: printed shims (1, 2, and 4 mm), or the M12 screw adjuster in `M12_adjuster` on that branch. The adjuster may suit bench feet on an uneven floor, but it was sized for a 30 mm rod
- **Prices and screws**: `BoM.md` on `table-brace`

## Files copied across

- `Two_Level_Bench_PETG_MK3S.ini`: PrusaSlicer profile for PETG on the MK3S, 5 walls and 25% infill, unchanged from the brace project
- `check_mesh.sh`: volume, size, and overhang check for an ASCII STL

## Working notes

- OpenSCAD: `C:\Program Files\OpenSCAD (Nightly)\openscad.com`. PrusaSlicer: `C:\Program Files\Prusa3D\PrusaSlicer\prusa-slicer-console.exe`
- Python is not installed. Perl is available in Git Bash
- Git has no name or email configured. Earlier commits passed the previous commit's identity with `git -c user.name=... -c user.email=...`
- Pushing from Windows fails, as there is no SSH key there. With the user's OK, push through Ubuntu: `wsl -d Ubuntu --cd C:\Users\Bench\3dThingsByMike -e git push`
- `2403_SailBattenStay/Stay_V1.scad` has an uncommitted edit that is not part of this work. Leave it out of commits
