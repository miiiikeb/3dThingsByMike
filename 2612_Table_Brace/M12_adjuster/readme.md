# Table Brace with M12 length adjuster

Sockets for two 30 mm rods that brace the front corners of a wall-mounted work table back to the wall. Designed in [OpenSCAD](https://openscad.org/).

**Status:** complete design, kept for reference. Not printed or tested. The main design in the folder above uses shims instead. This copy has 30 degree sockets and table sizes estimated from a photo. The main design now uses 32.74 degrees and measured sizes. It also uses 31.8 mm steel tube, so these 30 mm adjuster parts do not fit it without resizing.

## Brief

- Two 30 mm diameter rods, probably wood, at 30 degrees to vertical
- 50 mm setback from the table corners, which are bevelled (see Rod position for the front setback)
- Wall is rendered brick
- Light loads, no vice
- Flowing, organic shape, printable in PETG

## Table socket

- Three-lobed foot that blends into the rod sleeve. The lobes point to the front and sides, so it clears the corner bevel and the same part fits both corners
- Square-cut rod end sits 50 mm deep against a solid floor
- Three 8g pan or wafer head screws into the table, 5 mm of plastic under the heads. Use 30 mm long: they go about 25 mm into the top
- One 8g x 12 mm screw through the front of the sleeve holds the adjuster stub. No longer, or it hits the bolt. (Without the adjuster, use 8g x 25 mm into the rod)

## Wall socket

- Same sleeve and flowing shape, with a four-lobed foot. One part fits both sides
- Flat bottom edge, which is also the face on the print bed. It sits just above the skirting
- Four 10g pan or wafer head screws into plugs in the brick, 5 mm of plastic under the heads. The render has no strength, so choose the length to suit: plastic (5 mm) + render + at least 35 mm in the brick
- Optional 8g x 25 mm screw through the front into the rod. Drill a pilot hole

## Length adjuster

An M12 jacking nut at the table end of each rod, for fine-tuning once fitted. The sockets are unchanged.

- **Travel**: 10 mm either way. One turn changes the length by 1.75 mm and lifts the table edge about 2 mm
- **Stub**: fills the table socket and stops the bolt turning. The bolt head bears on the socket floor
- **Wheel**: handwheel around the nut, open side towards the rod
- **Cap**: fits over the rod end and carries the washer
- **Drill guide**: slips over the rod end to keep the bolt hole central. Drill 13 mm, 55 mm deep into the rod
- **Hardware per rod**: M12 x 120 hex bolt threaded its full length (a set screw), full nut, thin locknut (6 mm), 24 mm washer. A part-threaded bolt will not work, as the plain shank reaches into the adjustment range

Use it to take up slack plus a small nudge only. It can lift the table off its brackets or push it off the wall. Set `useAdjuster = false` for a plain rod.

## Rod position

At 30 degrees the rod drops 1.73 mm for every 1 mm it runs back. With a 50 mm front setback it would drop about 760 mm, but the table underside is only about 745 mm above the floor. The arrangement therefore keeps 30 degrees and moves the table socket back until the wall socket clears the skirting: about 116 mm from the front edge. The side setback stays at 50 mm.

Rod cut length = 2 x (wall to the table socket's rod centreline point) - 142 mm with the adjuster in the middle of its travel, or - 54 mm without the adjuster. About 606 mm with the estimated sizes. Measure before cutting.

## Sizes estimated from the photo (within about 10%)

- Table 490 mm deep, 55 mm thick, top 800 mm above the floor. The 1200 mm width is a guess, and nothing depends on it
- Skirting 70 mm high
- Bevel 37 x 37 mm, scaled from the ruler photo

Neither socket shape depends on the table size, only on the 30 degree angle.

## Fitting

1. Drill the rod end with the guide. Put the bolt through the stub, then add the locknut, wheel with nut, washer, and cap.
2. Set the middle of the travel: 16.5 mm between the stub and the wheel. Fit the rod into the cap.
3. Push the stub into the table socket and hold it in place. Slide the wall socket onto the lower end until it sits flat on the wall.
4. Mark the holes, take it down, and drill and plug the brick.
5. Screw the table socket up, insert the stub and fit its side screw, then slide the wall socket on and screw it to the wall.
6. Turn the wheel until the rod is snug, check with a level, then run the locknut up against the wheel.

## Parts

Set `part` in `Table_Brace_M12_adjuster.scad` to `arrangement`, `table_socket`, `wall_socket`, `table_section` and `wall_section` (cutaways, for viewing only), `stub`, `wheel`, `cap`, `drill_guide`, `adjuster`, `adjuster_section` or `gauge` (short ring to check the rod fit first; adjust `rodClear` to suit).

## Print Settings

Load `../Table_Brace_PETG_MK3S.ini` in PrusaSlicer. It is the sink wrench PETG profile with 5 walls and 25% infill.

- **Supports**: None
- **Orientation**: As modelled. Table socket with its foot on the bed, wall socket standing on its flat bottom edge. Stub with the bolt head pocket up, wheel with the nut pocket up, cap with its washer face down
- **Brim**: 5 mm on the wall socket, as it is tall on a small base. None on the table socket
- **Quantity**: 2 of each, but only one drill guide and one gauge

## ToDo

- Print the gauge and check it on the actual rod
- Measure the table and set the final rod position and length
