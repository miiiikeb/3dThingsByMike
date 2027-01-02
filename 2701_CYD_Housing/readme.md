# CYD housing

Housing for an ESP32-2432S028 "Cheap Yellow Display" board, the version with both USB-C and micro-USB. Front shell and back cover, with an optional desk stand. Board only, no battery. Designed in [OpenSCAD](https://openscad.org/).

**Status at 02 January 2027:** printed in PETG on an MK3S and dry fitted. The two halves sit flush with a small, even seam. The screws and the touchscreen in the finished case have not been recorded as tested.

![Assembled](assembled.png)

![Rear](assembled_rear.png)

## Parts

`CYD_Housing.scad`, set `part`. All dimensions and options are at the top of the file.

| Part | Print with | PETG, MK3S |
|---|---|---|
| `front` | screen face down | 13 g, 1 h 5 min |
| `back` | outside face down | 19 g, 1 h 34 min |
| `stand` (optional, off by default) | base down | 30 g, 2 h 29 min |

No supports, 0.2 mm layers, 0.4 mm nozzle. Times use `CYD_FitTest_PETG_MK3S.ini`. The case is 92.6 x 57 x 16.8 mm.

## Screws

Pan head self-tapping, driven from the back into blind posts in the front shell.

- Four 3 x 12
- With the optional stand: two 3 x 12 at the top, two 3 x 20 at the bottom through the stand

The head measures 5.4 x 2 mm. The recess is 6.6 mm wide and 3 mm deep, so it sits 1 mm below the surface.

## Assembly

Remove any PETG strings from both parts first. A strand caught between the bezel and the glass could cause false touches.

1. Put the board in the front shell, screen down, resting on the four posts.
2. Fit the back cover. The lip goes inside the front shell.
3. Fit the screws finger-tight in a cross pattern, then a little more. Stop when they are snug. The threads are plastic.
4. Check the screen for false touches.

## Design notes

![Section across the middle](section.png)

- The posts set the depth, with 0.5 mm between the bezel and the glass.
- Each screw post is a solid block tied into both corner walls and flared into the front face, so a tight screw is much less likely to shear it off.
- Matching grooves run round the front and back, for a future stand to clip into. 1 mm deep, 45 degree sides, 2.4 mm wide at the mouth and 0.4 mm at the bottom, starting 2.4 mm from the face. The side walls are 3 mm, so 2 mm is left behind the grooves. The USB slot interrupts the back one.
- The seam runs through the USB and microSD slots, so they print without bridges.
- Two pillars behind the USB-C port stop the board bending. They sit on bare board, checked against a photo.
- The stand uses the corner screws, so there is no other metal near the antenna.
- With `sdSlot` off there is still a pocket for the end of the card.
- `ledMode = "thin"` leaves 0.6 mm of plastic over the LED. Use `"hole"` for dark filament. Left as `"thin"`: seeing the LED does not matter.

## Options

| Parameter | Default | Effect |
|---|---|---|
| `fastener` | `selftap` | `insert` makes the holes 4 mm for M3 heat-set inserts |
| `sdSlot` | on | bevelled microSD slot |
| `lightHole` | off | light sensor hole in the front |
| `connectorSlots` | off | openings for P3, CN1, P5 and the speaker |
| `grooves` | on | bands for a future stand |
| `usbProps` | on | pillars behind the USB-C port |
| `pinLabels` | on | R and B beside the RST and BOOT pin holes |
| `standOn` | off | shows the optional stand in the assembly |

## Checks

Set `part` to `clash_board`, `clash_parts` and `clash_heads`. Each must come out empty. `clash_control` must not: it presses the front into the glass to prove the check works. All pass with the options at their defaults, all on, and all off.

## Measurements

"USB end" is the short edge with the ports, "antenna end" is the other short edge.

| Item | Value (mm) |
|---|---|
| PCB | 86 x 50 x 1.6 |
| Holes | 3.2 dia, 78 x 42 spacing, at least 3.5 clear radius |
| PCB front to top of glass | 4.2, so 5.8 from the PCB back (published drawings: 5.1 to 5.2) |
| Tallest part on the back | 4.5, speaker connector |
| USB-C | centre 23.8 from microSD edge, 9 wide, 3.2 high, mouth 0.3 beyond PCB edge |
| Micro-USB | centre 13.75 from microSD edge, 7.5 wide, 2.4 high, mouth 0.3 inside PCB edge |
| RST | 9.6 from antenna end, 6.5 from speaker edge, height 4.4 |
| BOOT | 14 from antenna end, 6.5 from speaker edge, height 4.4 |
| RGB LED | 30 from antenna end, 12 from microSD edge, height 1.3 |
| microSD slot | 32.5 to 46.8 from USB end, card protrudes 1.8 |

Connector, ESP32 and antenna positions are scaled from a photo, +/- 0.5 mm.

## Fit test

`CYD_FitTest.scad` is the frame used to check the holes, window, glass gap and USB slot.

![Fit-test frame on the board](fit_test.png)

## Printing both parts in one go

`CYD_Housing_PETG_MK3S.ini` has sequential printing and 4 walls. The front prints first, then the back: 2 h 47 min, 32 g in total. PrusaSlicer's command line crashes when it arranges these two itself, so place them by hand: bed centres at (125, 46) and (125, 160). Leave at least 45 mm between parts for the print head. The G-code on the card was also edited by hand to lift the head to Z 20 before it crosses the finished front. The slicer allows only 0.2 mm.
