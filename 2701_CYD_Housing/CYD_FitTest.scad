// Fit-test frame for an ESP32-2432S028 "Cheap Yellow Display" (USB-C + micro-USB version).
// Checks the 4 holes, screen window, glass gap and USB slot before the full housing is printed.
//
// Print as exported: screen face down on the bed, posts up, no supports.
// In the model: [0,0] is the PCB centre, seen from the screen side. x is right, y is up, z is out of the
// screen. z = 0 is the BACK face of the PCB. USB is on the -x edge, microSD on the +y edge.

part = "assembled";     // [frame, assembled, exploded, back_view, clash, clash_control]

/* [Board - measured unless noted] */
pcb = [86, 50, 1.6];
holeD = 3.2;
holeX = 39;             // holes at +/- this
holeY = 21;
glassZ = 5.8;           // PCB back face to top of glass. Published drawings say 5.1 to 5.2
modSize = [69, 50];     // display module, covers the full PCB width
viewSize = [60.9, 46.2];// lit screen area
viewX = 2.6;            // its centre
backTall = 4.5;         // tallest part on the back, the speaker connector

/* [USB - measured] */
usbcY = 1.2;            // USB-C centre: 23.8 from the microSD edge. Photo agrees (28.3 is the shell's far side)
usbcW = 9;
usbcH = 3.2;            // shell sits on the PCB back face
usbcOut = 0.3;          // mouth beyond the PCB edge
microY = 11.25;         // micro-USB centre: 17.5 - 7.5/2 from the microSD edge
microW = 7.5;
microH = 2.4;
microOut = -0.3;
plugBody = [12.5, 7];   // moulded body of the plug: width, height
plugGap = 0.5;          // clearance around the plug body

/* [Back parts - measured, corner checked against a photo] */
rst = [33.4, -18.5, 4.4];   // centre x, y, height off the back
boot = [29, -18.5, 4.4];
led = [13, 13, 1.3];
sdX = [-10.5, 3.8];         // microSD slot ends
sdOut = 1.8;                // card sticks out of the PCB edge

/* [Back parts - scaled from a photo, +/- 0.5. Heights assumed] */
espX = [18, 42.7];          // ESP32 module, antenna end included
espY = [-9.4, 8.9];
antX = 36.2;                // antenna is from here to the +x end. Keep metal away
espH = 3.2;
p3X = 28;                   // centres of the connectors on the microSD edge
cn1X = 13.2;
spkX = -13.9;               // speaker, on the edge opposite microSD
p5Y = -9.6;                 // serial/power, on the USB edge

/* [Frame] */
clearance = 0.3;        // around the PCB
glassGap = 0.5;         // bezel to glass
plateT = 3;
wall = 2;
cornerR = 3;
postD = 6.5;            // must stay under 7, the clear area around the holes
screwD = 3.4;           // M3 clearance, right through
viewMargin = 0.5;       // window larger than the lit area, each side
bevel = 1.4;            // 45 degree bevel on the window, leaves a 1.6 straight lip here
tickW = 0.8;            // marks over the USB slot at the port centres
tickD = 0.6;

/* [Hidden] */
$fn = 64;
eps = 0.01;

plateZ = glassZ + glassGap;             // inside face of the plate
topZ = plateZ + plateT;
outer = [pcb.x, pcb.y] + 2 * (clearance + wall) * [1, 1];
win = viewSize + 2 * viewMargin * [1, 1];
wallX = -pcb.x/2 - clearance;           // inside face of the USB wall

// one slot for a plug in either port
slotY = [min(usbcY, microY) - plugBody.x/2 - plugGap,
         max(usbcY, microY) + plugBody.x/2 + plugGap];
slotZ = [-max(usbcH, microH)/2 - plugBody.y/2 - plugGap,
         -min(usbcH, microH)/2 + plugBody.y/2 + plugGap];
echo(outer = outer, height = topZ - slotZ[0], slotY = slotY, slotZ = slotZ, postLength = plateZ - pcb.z);
assert(holeX - postD/2 > modSize.x/2, "posts touch the display module");
assert(slotZ[1] < plateZ, "USB slot cuts into the plate");

module rbox(s, h, r) linear_extrude(h) offset(r) square(s - 2 * r * [1, 1], center = true);
module holes() for (x = [-holeX, holeX], y = [-holeY, holeY]) translate([x, y]) children();

module frame() difference() {
    union() {
        translate([0, 0, plateZ]) rbox(outer, plateT, cornerR);
        // standoffs rest on the PCB, so they set the depth and not the glass
        holes() translate([0, 0, pcb.z]) cylinder(d = postD, h = plateZ - pcb.z + eps);
        // USB wall. The ends of its legs are the bottom edge of the slot, so the slot has no bridge
        translate([0, 0, slotZ[0]]) intersection() {
            rbox(outer, plateZ - slotZ[0] + eps, cornerR);
            translate([-outer.x/2, -outer.y/2, 0]) cube([wall, outer.y, 50]);
        }
    }
    holes() translate([0, 0, -20]) cylinder(d = screwD, h = 60);
    translate([-outer.x/2 - 1, slotY[0], slotZ[0] - 1])
        cube([wall + 2, slotY[1] - slotY[0], slotZ[1] - slotZ[0] + 1]);
    translate([viewX, 0, plateZ - 1]) linear_extrude(plateT + 2) square(win, center = true);
    hull() {
        translate([viewX, 0, topZ - bevel]) linear_extrude(eps) square(win, center = true);
        translate([viewX, 0, topZ]) linear_extrude(eps) square(win + 2 * bevel * [1, 1], center = true);
    }
    // marks at the port centres: full height = micro-USB, half height = USB-C
    for (m = [[microY, 1], [usbcY, 0.5]]) {
        len = (topZ - slotZ[1]) * m[1];
        translate([-outer.x/2 - 1, m[0] - tickW/2, slotZ[1] - eps]) cube([1 + tickD, tickW, len + 2 * eps]);
    }
}

module backPart(x, y, s, c) color(c) translate([x, y, -s.z/2]) cube(s, center = true);

// mock-up of the board. Parts on the back without a measured size are only indicative
module board(alpha = 0.5) {
    color("gold", alpha) difference() {
        translate([-pcb.x/2, -pcb.y/2, 0]) cube(pcb);
        holes() translate([0, 0, -1]) cylinder(d = holeD, h = 4);
    }
    color("dimgray", alpha) translate([-modSize.x/2, -modSize.y/2, pcb.z]) cube([modSize.x, modSize.y, glassZ - pcb.z]);
    color("deepskyblue", alpha) translate([viewX - viewSize.x/2, -viewSize.y/2, glassZ - 0.02]) cube([viewSize.x, viewSize.y, 0.02]);
    usbL = 6;
    backPart(-pcb.x/2 - usbcOut + usbL/2, usbcY, [usbL, usbcW, usbcH], "silver");
    backPart(-pcb.x/2 - microOut + usbL/2, microY, [usbL, microW, microH], "silver");
    backPart(rst.x, rst.y, [3.5, 6, rst.z], "red");
    backPart(boot.x, boot.y, [3.5, 6, boot.z], "royalblue");
    backPart(led.x, led.y, [5, 5, led.z], "lime");
    backPart((sdX[0] + sdX[1])/2, pcb.y/2 - 7.5, [sdX[1] - sdX[0], 15, 2], "silver");
    backPart((sdX[0] + sdX[1])/2, pcb.y/2 + sdOut/2, [11, sdOut, 1], "black");
    espW = espY[1] - espY[0];
    backPart((espX[0] + antX)/2, (espY[0] + espY[1])/2, [antX - espX[0], espW, espH], "gray");
    backPart((antX + espX[1])/2, (espY[0] + espY[1])/2, [espX[1] - antX, espW, 0.8], "black");
    for (x = [p3X, cn1X]) backPart(x, pcb.y/2 - 2.5, [10.8, 5, backTall], "ivory");
    backPart(spkX, -pcb.y/2 + 2.5, [8.5, 5, backTall], "ivory");
    backPart(-pcb.x/2 + 2.5, p5Y, [5, 10.7, backTall], "ivory");
}

// plug bodies hard against the port mouths
module plugs() {
    for (p = [[usbcY, usbcOut, usbcH], [microY, microOut, microH]])
        color("black", 0.3) translate([-pcb.x/2 - p[1] - 20, p[0] - plugBody.x/2, -p[2]/2 - plugBody.y/2])
            cube([20, plugBody.x, plugBody.y]);
}

module label(t, x, y) color("black") translate([x, y, -6]) mirror([1, 0, 0])
    linear_extrude(0.1) text(t, size = 2.2, halign = "center", valign = "center");

if (part == "frame") rotate([180, 0, 0]) translate([0, 0, -topZ]) frame();
if (part == "assembled") { board(); color("orange") frame(); }
if (part == "exploded") { board(); color("orange") translate([0, 0, 20]) frame(); }
if (part == "back_view") {
    board(1);
    label("RST", rst.x + 1, -28); label("BOOT", boot.x - 3, -28);
    label("RGB LED", led.x - 9, led.y); label("microSD", -3, 30);
    label("micro-USB", -50, microY + 2); label("USB-C", -50, usbcY);
    label("P5", -46, p5Y); label("P3", p3X, 28); label("CN1", cn1X, 28); label("SPEAK", spkX, -28);
    label("antenna", 50, 0);
}
// must be empty: frame against board and plugs. The PCB seats are lifted a hair so touching is not a clash
if (part == "clash") intersection() { translate([0, 0, 0.001]) frame(); union() { board(); plugs(); } }
// must NOT be empty: proves the check works, by pressing the frame 0.6 into the glass
if (part == "clash_control") intersection() { translate([0, 0, -glassGap - 0.1]) frame(); board(); }
