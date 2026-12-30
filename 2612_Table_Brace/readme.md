# Table Brace

Sockets for two 30 mm rods that brace the front corners of a wall-mounted work table back to the wall. Designed in [OpenSCAD](https://openscad.org/).

**Status:** sockets and shims designed, not yet printed or tested.

## Brief

- Two 30 mm diameter rods, probably wood, at 30 degrees to vertical
- 50 mm setback from the table corners, which are bevelled (see Rod position for the front setback)
- Wall is rendered brick
- Light loads, no vice
- Flowing, organic shape, printable in PETG

## Table socket

- Three-lobed foot that blends into the rod sleeve. The lobes point to the front and sides, so it clears the corner bevel and the same part fits both corners
- Square-cut rod end sits 50 mm deep against a solid floor
- Three 8g x 35 mm pan or wafer head screws into the table, 5 mm of plastic under the heads. They go 23 to 30 mm into the top, depending on the shims
- One optional 8g x 25 mm screw through the front of the sleeve stops the rod lifting out. Drill a pilot hole in the rod

## Wall socket

- Same sleeve and flowing shape, with a four-lobed foot. One part fits both sides
- Flat bottom edge, which is also the face on the print bed. It sits just above the skirting
- Four 10g pan or wafer head screws into plugs in the brick, 5 mm of plastic under the heads. The render has no strength, so choose the length to suit: plastic (5 mm) + render + at least 35 mm in the brick
- Optional 8g x 25 mm screw through the front into the rod. Drill a pilot hole

## Shims

Plates with the same outline as the table socket foot, fitted between the foot and the table to set the height.

- 1, 2 and 4 mm thick, marked on top. Together they make any total from 1 to 7 mm
- The shim thickness is simply the gap to fill. Changing one means undoing three screws, and the rod and wall socket stay put
- The wall holes are marked with 3 mm fitted, so there is room to go up or down

An alternative with an M12 screw adjuster is kept in [M12_adjuster](./M12_adjuster/).

## Rod position

At 30 degrees the rod drops 1.73 mm for every 1 mm it runs back. With a 50 mm front setback it would drop about 765 mm, but the table underside is only about 745 mm above the floor. The arrangement therefore keeps 30 degrees and moves the table socket back until the wall socket clears the skirting: about 118 mm from the front edge. The side setback stays at 50 mm.

Rod cut length = 2 x (wall to the table socket's rod centreline point) - 54 mm. About 690 mm with the estimated sizes. Measure before cutting.

## Sizes estimated from the photo (within about 10%)

- Table 490 mm deep, 55 mm thick, top 800 mm above the floor. The 1200 mm width is a guess, and nothing depends on it
- Skirting 70 mm high
- Bevel 37 x 37 mm, scaled from the ruler photo

Neither socket shape depends on the table size, only on the 30 degree angle.

## Fitting

1. Put 3 mm of shims (1 + 2) on the table socket foot. Push the rod into both sockets.
2. Hold the assembly in place, with the shims flat on the table and the wall socket flat on the wall. Mark all the holes.
3. Take it down. Drill and plug the brick, and drill pilot holes in the table.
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
- Measure the table and set the final rod position and length
