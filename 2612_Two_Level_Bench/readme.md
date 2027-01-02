# Two Level Bench

A two-level work bench on vertical legs, replacing the wall-braced table idea. Designed in [OpenSCAD](https://openscad.org/).

**Status:** arrangement drawn 31 December 2026, awaiting final approval. No printed parts designed, nothing bought or built.

## Picking this up again

Paused on 31 December 2026, after the lower shelf was changed from 400 mm to full depth. The full-depth version has not been explicitly approved yet.

1. Confirm the arrangement below. Open options: a timber rail under the front edge of the shelf if anyone may step on it, and a different shelf height
2. Get the measurements under "Still to confirm", mainly the table width and the floor to underside height at each leg. Put them in the top section of `Two_Level_Bench.scad`, re-render, and check the console output
3. Only then design the printed parts: feet, top sockets, saddles, and shims. The orange shapes in the model are placeholders. Start with the gauge print from `table-brace` to test the tube fit
4. Write a parts list, including longer wall anchors if the render is thick

Explain structural reasoning plainly, as the owner is an engineer without mechanics training. Do not push or merge without being asked.

To redraw the pictures, in Git Bash from this folder:

```bash
O="/c/Program Files/OpenSCAD (Nightly)/openscad.com"
"$O" -o arrangement.png --imgsize=1600,1200 --projection=p --camera=600,300,520,72,0,208,3700 Two_Level_Bench.scad
"$O" -o arrangement_side.png -D 'view="side"' --imgsize=1300,1300 --projection=o --camera=600,400,520,90,0,90,3400 Two_Level_Bench.scad
"$O" -o arrangement_front.png -D 'view="front"' --imgsize=1600,1200 --projection=o --camera=600,300,520,90,0,180,3600 Two_Level_Bench.scad
```

### Why it is arranged this way

- **Wall cleat for sway**: the legs act as hinged posts and resist almost no sideways push. Shelf brackets usually bend easily sideways, and the size and screw holes of these are unknown, so they are not relied on
- **Bolted shelf rails**: the steel bolt carries the shelf load, not the plastic saddle. The rails also tie the legs to the wall against kicks
- **Shelf corners cut out, not drilled**: the plywood can come out without taking the legs down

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

## Decided (31 December 2026)

- The existing table is the top level and stays on its wall brackets
- Lower level is a storage shelf, full depth to line up with the front of the top, with its surface at 300 mm. It can be cut back later if it gets in the way
- Two front legs in 31.8 x 1.2 mm steel tube. The wall carries the back
- Loads: 50 kg spread on the top and 30 kg on the shelf, checked with a 100 kg person leaning on one front corner

## Proposed arrangement

Model: `Two_Level_Bench.scad`. Set `view` to `iso`, `side`, or `front`. Dimensions marked * are estimates.

![Arrangement](./arrangement.png)
![Side view](./arrangement_side.png)
![Front view](./arrangement_front.png)

- **Legs**: centres 70 mm in from the front and side edges, cut to about 970 mm. Measure at each leg before cutting
- **Top wall cleat**: 70 x 35 mm pine, 600 mm long, anchored to the brick between the brackets and screwed up into the table. This is the main sway restraint
- **Shelf**: 18 mm plywood, 600 mm deep with the front corners cut out around the legs, on a full-width wall cleat and two side rails, all 70 x 35 mm pine. Each rail is bolted through its leg, and joined to the cleat with a steel angle (not drawn). To cut it back, unscrew the plywood and trim the front edge. The rails and legs stay. At 400 mm deep it sits behind the legs (`shelfD = 400`). It is for storage, not for standing on
- **Printed parts, still to design**: two feet, two top sockets, two saddles between tube and rail, and shims

Hand checks, printed to the console by the model:

| Check | Result |
|---|---|
| Worst load on one leg | about 1.6 kN (163 kg) |
| Theoretical buckling load of one leg | about 28 kN |
| Tube edge pressure on the plastic, worst case | about 14 MPa |
| Shelf sag at 30 kg spread, short term | about 2.5 mm, ignoring help from the cleat |
| Sideways push of 20 kg at the front edge | about 240 N pull at the end cleat anchors, 200 N shear shared by all |

These are simple hand calculations for short loads, not an engineer's certification.

## Still to confirm

- Table width, thickness, front bevel, and skirting height and thickness
- Space between the existing brackets for the 600 mm cleat, and any gap between the table and the wall
- Floor level at each leg
- Render thickness and brick type. The 75 mm anchors in the brace BoM are probably too short here: 35 mm of cleat plus the render leaves less than about 30 mm in the brick once the render exceeds 10 mm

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
