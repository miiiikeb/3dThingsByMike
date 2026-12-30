# Table Brace

Sockets for two 31.8 mm steel tubes that brace the front corners of a wall-mounted work table back to the wall. Designed in [OpenSCAD](https://openscad.org/).

**Status:** sockets and shims designed, not yet printed or tested.

What to buy is in [BoM.md](./BoM.md). Progress, open items, and how to rebuild are in [HANDOVER.md](./HANDOVER.md).

## Brief

- Two round rods at about 30 degrees to vertical (32.74 used, see Rod position). Now 31.8 x 1.2 mm galvanised steel tube, cheaper and stiffer than wood
- 50 mm setback from the table corners, which are bevelled
- Wall is rendered brick
- Light loads, no vice
- Flowing, organic shape, printable in PETG

## Table socket

- Three-lobed foot that blends into the rod sleeve. The lobes point to the front and sides, so it clears the corner bevel and the same part fits both corners
- Square-cut rod end sits 50 mm deep against a solid floor
- Three 10g x 45 mm wafer head screws into the table, 5 mm of plastic under the heads. They go 33 to 40 mm into the top, depending on the shims
- One optional 8g x 25 mm screw through the front of the sleeve stops the rod lifting out. Pre-drill the tube 3 mm

## Wall socket

- Same sleeve and flowing shape, with a four-lobed foot. One part fits both sides
- Flat bottom edge, which is also the face on the print bed. It sits just above the skirting
- Four Ramset 6 x 75 mm AnkaScrews straight into the brick, no plugs. The render has no strength, so at least 30 mm must be in the brick itself
- Optional 8g x 25 mm screw through the front into the rod. Pre-drill the tube 3 mm

## Shims

Plates with the same outline as the table socket foot, fitted between the foot and the table to set the height.

- 1, 2 and 4 mm thick, marked on top. Together they make any total from 1 to 7 mm
- The shim thickness is simply the gap to fill. Changing one means undoing three screws, and the rod and wall socket stay put
- The wall holes are marked with 3 mm fitted, so there is room to go up or down

An alternative with an M12 screw adjuster is kept in [M12_adjuster](./M12_adjuster/). It was drawn for 30 degrees, with a 30 mm rod, so its parts would need resizing to fit these sockets.

## Rod position

The table socket sits 50 mm from the front and side edges, and the rod is at 32.74 degrees to vertical. That suits a stock 1 m tube, uncut, and puts the bottom of the wall socket about 18 mm above the skirting. At 30 degrees with the same setback, the rod would run into the skirting.

Rod length = 1.849 x (wall to the table socket's rod centreline point) - 54 mm. That is 1000 mm for a 620 mm deep table.

Forces per 1000 N (about 100 kg) on the front edge at one corner, ignoring any help from the shelf brackets:

| Layout | Rod compression | Outward push on the table | Lift at the back of the table |
|---|---|---|---|
| 32.74 degrees, 50 mm setback (used) | 1293 N | 700 N | 88 N |
| 30 degrees, 106 mm setback | 1393 N | 697 N | 207 N |

The tube's thin edge presses on the socket floor at about 11 MPa in this harsh case, and about 3 MPa for a 30 kg load. PETG yields at roughly 45 MPa, so this is fine for short loads.

The outward push depends on how far down the wall the rod lands, not on the setback. The table must be screwed to its brackets, and the brackets locked into their uprights, to resist it. The steel tube buckles at about 26,700 N, some twenty times the harsh case above. These are hand calculations, not a load test.

## Sizes

- Measured: table 620 mm deep, 920 mm from the top of the skirting to the underside of the table
- Estimated from the photos: top 55 mm thick, skirting 70 mm high, bevel 37 x 37 mm
- The 1200 mm table width is a guess, and nothing depends on it

The socket shapes depend on the rod angle (`braceAngle`), so re-export both if it changes.

## Fitting

1. Put 3 mm of shims (1 + 2) on the table socket foot. Push the rod into both sockets.
2. Hold the assembly in place, with the shims flat on the table and the wall socket flat on the wall. Mark all the holes.
3. Take it down. Drill the brick, and drill pilot holes in the table.
4. Put the assembly back up and screw the wall socket to the wall.
5. Check the table with a level. Measure any gap, or how far the table needs to move, and change the shims to suit.
6. Screw the table socket up through the shims.

## Parts

Set `part` in `Table_Brace.scad` to `arrangement`, `table_socket`, `wall_socket`, `table_section` and `wall_section` (cutaways, for viewing only), `shim` (thickness set by `shimT`) or `gauge` (short ring to check the rod fit first; adjust `rodClear` to suit).

## Print Settings

Load `Table_Brace_PETG_MK3S.ini` in PrusaSlicer. It is the sink wrench PETG profile with 5 walls and 25% infill.

- **Supports**: None
- **Orientation**: As modelled. Table socket with its foot on the bed, wall socket standing on its flat bottom edge. Shims flat, number up
- **Brim**: 5 mm on the wall socket, as it is tall on a small base. None on the table socket
- **Quantity**: 2 of each socket and each shim, and one gauge

## ToDo

- Print the gauge and check it on the actual rod
- Load test before relying on it
