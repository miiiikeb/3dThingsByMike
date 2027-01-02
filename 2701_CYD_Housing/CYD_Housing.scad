// Housing for an ESP32-2432S028 "Cheap Yellow Display" board (USB-C + micro-USB version), no battery.
// Front shell, back cover and a screw-on desk stand.
//
// Print as exported, no supports:
//   front - screen face down     back - outside face down     stand - base down, as it stands in use
// In the model: [0,0] is the PCB centre, seen from the screen side. x is right, y is up, z is out of the
// screen. z = 0 is the BACK face of the PCB. USB is on the -x edge, microSD on the +y edge.
// In use the case is turned 180 degrees: USB on the viewer's right, microSD at the bottom.

part = "assembled";     // [front, back, stand, assembled, exploded, rear_view, case_only, section, section_mid, clash_board, clash_parts, clash_heads, clash_control]

/* [Options] */
fastener = "selftap";   // [selftap, insert]
sdSlot = true;          // microSD slot, bevelled so a fingertip can reach the card
lightHole = false;      // light sensor hole in the front
connectorSlots = false; // openings for P3, CN1, P5 and the speaker
standOn = false;        // show the desk stand in the assembly. It uses 2 longer screws
grooves = true;         // matching bands round the front and back, for a future stand to clip into
usbProps = true;        // two pillars behind the USB-C port
ledMode = "thin";       // [thin, hole] thin = 0.6 skin, for light colours. hole = open, for dark filament
pinLabels = true;       // R and B beside the button pin holes
feet = true;            // shallow recesses under the stand for stick-on rubber feet

/* [Board - measured] */
pcb = [86, 50, 1.6];
holeD = 3.2;
holeX = 39;             // holes at +/- this
holeY = 21;
glassZ = 5.8;           // PCB back to top of glass: 1.6 + 4.2 from the PCB front. Measured twice
modSize = [69, 50];     // display module, covers the full PCB width
viewSize = [60.9, 46.2];// lit screen area
viewX = 2.6;            // its centre
backTall = 4.5;         // tallest part on the back, the speaker connector
usbcY = 1.2;            // USB-C centre
usbcW = 9;
usbcH = 3.2;            // shell sits on the PCB back face
usbcOut = 0.3;          // mouth beyond the PCB edge
microY = 11.25;         // micro-USB centre
microW = 7.5;
microH = 2.4;
microOut = -0.3;
rst = [33.4, -18.5, 4.4];   // centre x, y, height off the back
boot = [29, -18.5, 4.4];
led = [13, 13, 1.3];
sdX = [-10.5, 3.8];         // microSD slot ends
sdOut = 1.8;                // card sticks out of the PCB edge

/* [Board - scaled from a photo, +/- 0.5. Heights assumed] */
espX = [18, 42.7];          // ESP32 module, antenna end included
espY = [-9.4, 8.9];
antX = 36.2;                // antenna is from here to the +x end. No metal here but the corner screws
espH = 3.2;
p3X = 28;                   // centres of the connectors on the microSD edge
cn1X = 13.2;
spkX = -13.9;               // speaker, on the edge opposite microSD
p5Y = -9.6;                 // serial/power, on the USB edge
propAt = [[-34.6, -5], [-33.3, 6.6]];   // bare board either side of the USB-C port

/* [Light sensor - published drawing] */
lightX = [36.15, 40.15];
lightY = [10.4, 16.9];

/* [Plug] */
plugBody = [12.5, 7];   // moulded body: width, height
plugGap = 0.5;          // clearance around it
plugR = 1.6;            // rounded corners of the slot. Above 1.7 they touch a square-cornered plug

/* [Screws - head measured] */
screwLen = 12;          // 3 x 12 pan head self-tapping. M3 x 12 machine screw for inserts
standScrewLen = 20;     // 3 x 20, the two that also hold the stand
headD = 5.4;
headH = 2;
headGap = 1.2;          // recess wider than the head, in total
pilotD = 2.5;           // hole for self-tapping into plastic
insertD = 4.0;          // hole for a heat-set insert, up to 4.5 long
screwHoleD = 3.4;       // clearance hole
threadEnd = 6.5;        // z of the screw tip

/* [Case] */
clearance = 0.3;        // general, and at the short edges of the PCB
longClear = 0.5;        // at the long edges, as the display covers the full PCB width
glassGap = 0.5;         // bezel to glass
wall = 2;               // front and back faces
sideWall = 3;           // leaves 2 behind the grooves. There is no room to thicken it inwards
cornerR = 4;
edgeCham = 0.8;         // outer edges, front and back
backGap = 6.5;          // PCB to the inside of the back cover
splitZ = -1.4;          // seam, inside the USB and microSD slots so neither needs a bridge
seamGap = 0.15;         // walls stay just apart, so the screws clamp the PCB and not the walls
lipH = 1.5;             // lip on the back cover that locates the front
lipT = 1.2;
lipGap = 0.15;
postD = 6.5;            // on the screen side of the PCB
standoffD = 6;          // on the back. RST is close to one of them
viewMargin = 0.5;       // window larger than the lit area, each side
bevel = 1.4;            // 45 degree bevel on the window

/* [Grooves] */
grooveD = 1;            // depth, with 45 degree sides so it prints without support
grooveFlat = 0.4;       // flat at the bottom. The mouth is grooveFlat + 2 * grooveD = 2.4 wide
grooveIn = 2.4;         // front or back face of the case to the near edge of the groove

/* [Screw posts] */
postFlare = 0.9;        // 45 degree flare where a post meets the front face
blendGap = 0.3;         // the blend to the walls stays this far off the PCB. Only the post touches it

/* [Back cover] */
pinD = 2.5;             // paperclip holes
ledD = 7;
ledSkin = 0.6;
ledHoleD = 3;
ventW = 2;
ventX = [-29, -24, -19, 20, 25, 30];    // over the regulators and over the ESP32
ventL = 13;
ventY = -2;
labelD = 0.4;

/* [microSD opening] */
sdGap = 0.7;            // each end of the card slot
sdH = 3;                // height of the slot inside
sdZ = -1.1;             // its centre
sdBevel = 2;            // how much it opens out, each way

/* [Stand] */
tilt = 20;              // screen back from vertical
lift = 10;              // bottom edge of the case above the table
standH = 22;            // how far up the back the towers go
standMidH = 7;          // centre part, kept below the RGB LED
towerIn = 22;           // towers and front blocks start here, each side of centre
padT = 5;               // thickness behind the case. 20 - 12 - 3 recess keeps both screw tips level
ledge = 13;             // support under the case
baseD = 65;             // base depth behind the case
baseW = 52;             // narrow, so a screwdriver reaches the stand screws
baseT = 3;
ribT = 4;
footD = 10;             // stick-on feet
footT = 0.6;

/* [Hidden] */
$fn = 64;
eps = 0.01;
layer = 0.2;

plateZ = glassZ + glassGap;             // inside face of the front
topZ = plateZ + wall;
floorZ = -backGap;
backZ = floorZ - wall;
inner = [pcb.x + 2 * clearance, pcb.y + 2 * longClear];
outer = inner + 2 * sideWall * [1, 1];
innerR = cornerR - sideWall;
win = viewSize + 2 * viewMargin * [1, 1];
headZ = threadEnd - screwLen;           // underside of the screw head
headHole = headD + headGap;
bossD = headHole + 2.4;
slotY = [min(usbcY, microY) - plugBody.x/2 - plugGap, max(usbcY, microY) + plugBody.x/2 + plugGap];
slotZ = [-max(usbcH, microH)/2 - plugBody.y/2 - plugGap, -min(usbcH, microH)/2 + plugBody.y/2 + plugGap];

echo(caseSize = [outer.x, outer.y, topZ - backZ], headRecess = headZ - backZ, thread = threadEnd - pcb.z,
     slotY = slotY, slotZ = slotZ);
assert(backGap > backTall + 1, "not enough room behind the PCB");
assert(holeX - postD/2 > modSize.x/2, "posts touch the display module");
assert(headZ - backZ >= headH, "screw heads stick out of the back");
assert(headZ < floorZ + 2, "screw head boss is too tall");
assert(topZ - threadEnd - 0.5 >= 0.8, "screws come too close to the front face");
assert(!standOn || abs(backZ - padT - (threadEnd - standScrewLen)) < 0.5, "padT does not suit the stand screws");
assert(!grooves || sideWall - grooveD >= 2, "less than 2 mm of wall left behind the groove");
assert(grooveIn > edgeCham + 0.4, "groove is too close to the edge");
assert(holeX - postD/2 - postFlare > modSize.x/2 + 0.2, "post flare is too close to the display");
assert(splitZ > slotZ[0] && splitZ < slotZ[1], "the seam must be inside the USB slot");
assert(outer.y/2 - led.y - ledD/2 > standMidH, "the stand covers the LED");

module rrect(s, r) offset(r) square(s - 2 * r * [1, 1], center = true);
module holes(ys = [-holeY, holeY]) for (x = [-holeX, holeX], y = ys) translate([x, y]) children();

// outline with a chamfer at the bottom
module shell(h) hull() {
    linear_extrude(eps) offset(delta = -edgeCham) rrect(outer, cornerR);
    translate([0, 0, edgeCham]) linear_extrude(h - edgeCham) rrect(outer, cornerR);
}
// box for cuts through the short (x) walls, rounded in the plane of the wall
module xslot(y, z, x0, x1, r) translate([x0, (y[0] + y[1])/2, (z[0] + z[1])/2]) rotate([90, 0, 90])
    linear_extrude(x1 - x0) rrect([y[1] - y[0], z[1] - z[0]], r);
module yslot(x, z, y0, y1, r) translate([(x[0] + x[1])/2, y1, (z[0] + z[1])/2]) rotate([90, 0, 0])
    linear_extrude(y1 - y0) rrect([x[1] - x[0], z[1] - z[0]], r);

// solid corner between a screw post and the two walls beside it
module quarter(d) hull() {
    translate([holeX, holeY]) circle(d = d);
    translate([inner.x/2 - eps, holeY - d/2]) square([0.5, eps]);
    translate([holeX - d/2, inner.y/2 - eps]) square([eps, 0.5]);
    translate([inner.x/2 - 1, inner.y/2 - 1]) square(1.3);
}
module blend(d) for (sx = [-1, 1], sy = [-1, 1]) scale([sx, sy]) quarter(d);

module outline(in = 0) offset(r = -in) rrect(outer, cornerR);
// cuts a groove right round the case, from z up
module groove(z) translate([0, 0, z]) difference() {
    linear_extrude(grooveFlat + 2 * grooveD) offset(r = 5) outline();
    hull() { translate([0, 0, -eps]) linear_extrude(eps) outline(); translate([0, 0, grooveD]) linear_extrude(eps) outline(grooveD); }
    translate([0, 0, grooveD]) linear_extrude(grooveFlat) outline(grooveD);
    hull() { translate([0, 0, grooveD + grooveFlat - eps]) linear_extrude(eps) outline(grooveD); translate([0, 0, 2 * grooveD + grooveFlat]) linear_extrude(eps) outline(); }
}

module wallCuts() {
    xslot(slotY, slotZ, -outer.x/2 - 1, -inner.x/2 + 0.9, plugR);
    if (sdSlot) {
        x = [sdX[0] - sdGap, sdX[1] + sdGap];
        z = [sdZ - sdH/2, sdZ + sdH/2];
        o = sdBevel * [-1, 1];
        yslot(x, z, inner.y/2 - 1, outer.y/2 + 1, 1);
        hull() {
            yslot(x, z, outer.y/2 - sdBevel, outer.y/2 - sdBevel + eps, 1);
            yslot(x + o, z + o, outer.y/2, outer.y/2 + eps, 2);
        }
    }
    // no slot: still leave a pocket for the end of the card, inside the wall
    else yslot([sdX[0] - sdGap, sdX[1] + sdGap], [sdZ - sdH/2, sdZ + sdH/2], inner.y/2 - 1, pcb.y/2 + sdOut + clearance, 0.5);
    if (connectorSlots) {
        z = [-backTall - 0.5, 0.2];
        for (c = [p3X, cn1X]) yslot([c - 6, c + 6], z, inner.y/2 - 1, outer.y/2 + 1, 0.8);
        yslot([spkX - 4.9, spkX + 4.9], z, -outer.y/2 - 1, -inner.y/2 + 1, 0.8);
        xslot([p5Y - 6, p5Y + 6], z, -outer.x/2 - 1, -inner.x/2 + 1, 0.8);
    }
}

module front() difference() {
    union() {
        difference() {
            translate([0, 0, topZ]) mirror([0, 0, 1]) shell(topZ - splitZ);
            translate([0, 0, splitZ - 1]) linear_extrude(plateZ - splitZ + 1) rrect(inner, innerR);
            // rebate for the lip of the back cover
            translate([0, 0, splitZ - 1]) linear_extrude(1 + lipH + 0.2)
                rrect(inner + 2 * (lipT + lipGap) * [1, 1], innerR + lipT + lipGap);
        }
        // posts rest on the PCB, so they set the depth and not the glass
        holes() translate([0, 0, pcb.z]) cylinder(d = postD, h = plateZ - pcb.z + eps);
        // tied into both walls and the front face, so a tight screw cannot twist a post off
        translate([0, 0, pcb.z + blendGap]) linear_extrude(plateZ - pcb.z - blendGap + eps) blend(postD);
        for (sx = [-1, 1], sy = [-1, 1]) scale([sx, sy, 1]) intersection() {
            hull() {
                translate([0, 0, plateZ - postFlare]) linear_extrude(eps) quarter(postD);
                translate([0, 0, plateZ]) linear_extrude(eps) quarter(postD + 2 * postFlare);
            }
            cube([inner.x/2 + 0.5, inner.y/2 + 0.5, 50]);
        }
    }
    if (grooves) groove(topZ - grooveIn - grooveFlat - 2 * grooveD);
    holes() translate([0, 0, pcb.z - eps]) {
        cylinder(d = fastener == "insert" ? insertD : pilotD, h = threadEnd + 0.5 - pcb.z);
        cylinder(d1 = screwHoleD, d2 = pilotD, h = 0.5);    // lead-in
    }
    translate([viewX, 0, plateZ - 1]) linear_extrude(wall + 2) square(win, center = true);
    hull() {
        translate([viewX, 0, topZ - bevel]) linear_extrude(eps) square(win, center = true);
        translate([viewX, 0, topZ]) linear_extrude(eps) square(win + 2 * bevel * [1, 1], center = true);
    }
    if (lightHole) translate([lightX[0], lightY[0], plateZ - 1]) cube([lightX[1] - lightX[0], lightY[1] - lightY[0], wall + 2]);
    wallCuts();
}

module back() difference() {
    union() {
        difference() {
            translate([0, 0, backZ]) shell(splitZ - seamGap - backZ);
            translate([0, 0, floorZ]) linear_extrude(20) rrect(inner, innerR);
        }
        // lip, joined to the inside half of the wall
        translate([0, 0, splitZ - 1.5]) linear_extrude(1.5 + lipH) difference() {
            rrect(inner + 2 * lipT * [1, 1], innerR + lipT);
            rrect(inner, innerR);
        }
        intersection() {
            translate([0, 0, backZ + 1]) linear_extrude(20) rrect(outer - sideWall * [1, 1], cornerR - sideWall/2);
            union() {
                holes() {
                    translate([0, 0, backZ + 1]) cylinder(d = standoffD, h = -backZ - 1);
                    translate([0, 0, backZ + 1]) cylinder(d = bossD, h = headZ - backZ - 1);
                    translate([0, 0, headZ - eps]) cylinder(d1 = bossD, d2 = standoffD, h = (bossD - standoffD)/2);
                }
                translate([0, 0, floorZ - eps]) linear_extrude(backGap - blendGap) blend(standoffD);
                // a hair short of the PCB, so they only work when a plug pushes it
                if (usbProps) for (p = propAt) translate([p.x, p.y, floorZ - eps]) {
                    cylinder(d = 2.5, h = backGap - 0.1);
                    cylinder(d1 = 6, d2 = 2.5, h = 3);
                }
            }
        }
    }
    holes() translate([0, 0, backZ - 1]) {
        cylinder(d = screwHoleD, h = 20);
        cylinder(d = headHole, h = headZ - backZ + 1);
        // steps, so the roof of the recess prints as straight bridges and not a ring in mid-air
        linear_extrude(headZ - backZ + 1 + layer) intersection() { circle(d = headHole); square([screwHoleD, headHole], center = true); }
        linear_extrude(headZ - backZ + 1 + 2 * layer) square(screwHoleD, center = true);
    }
    if (grooves) groove(backZ + grooveIn);
    for (b = [rst, boot]) translate([b.x, b.y, backZ - 1]) cylinder(d = pinD, h = wall + 2);
    translate([led.x, led.y, backZ]) {
        translate([0, 0, ledSkin]) cylinder(d = ledD, h = wall);
        if (ledMode == "hole") translate([0, 0, -1]) cylinder(d = ledHoleD, h = wall + 2);
    }
    for (x = ventX) translate([x, ventY, backZ - 1]) linear_extrude(wall + 2) rrect([ventW, ventL], ventW/2 - eps);
    // the right way up when the case is turned over in use
    if (pinLabels) for (l = [["R", rst.x + 0.6], ["B", boot.x - 0.6]]) translate([l[1], rst.y + 4.2, backZ - eps])
        mirror([0, 1, 0]) linear_extrude(labelD) text(l[0], size = 3.2, font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
    wallCuts();
}

// ---- stand: x is the viewer's right, y is away from the viewer, z is up. The back bottom edge of the case is at [0, 0, lift]
function up(h, t = 0) = [h * sin(tilt) + t * cos(tilt), lift + h * cos(tilt) - t * sin(tilt)]; // h up the back, t behind it
function ground(p) = [p.x - p.y * tan(tilt), 0];        // straight down the slope to the table
module prof(x0, x1) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();
module onCase() translate([0, 0, lift]) rotate([-tilt, 0, 0]) translate([0, 0, outer.y/2]) rotate([90, 0, 0])
    translate([0, 0, -backZ]) rotate([0, 0, 180]) children();

module slab(h) polygon([ground(up(0)), up(h), up(h, padT), ground(up(h, padT))]);

module stand() difference() {
    union() {
        prof(-outer.x/2, outer.x/2) slab(standMidH);
        for (s = [0, 1]) mirror([s, 0, 0]) {
            prof(towerIn, outer.x/2) {
                slab(standH);
                polygon([ground(up(0)) + [1, 0], up(0), up(0, -ledge), [up(0, -ledge).x, 0]]);
            }
            prof(towerIn, towerIn + ribT) polygon([[0, 0], up(standH, padT - 1), up(standH, padT), [baseD, baseT], [baseD, 0]]);
        }
        translate([-baseW/2, 0, 0]) cube([baseW, baseD, baseT]);
    }
    onCase() holes([holeY]) translate([0, 0, backZ - 30]) cylinder(d = screwHoleD, h = 40);
    if (feet) for (p = [[outer.x/2 - 7.5, -ledge/2 + 0.5], [baseW/2 - 7, baseD - 7]], s = [-1, 1])
        translate([s * p.x, p.y, -eps]) cylinder(d = footD, h = footT);
}

// ---- mock-ups
module backPart(x, y, s, c, a) color(c, a) translate([x, y, -s.z/2]) cube(s, center = true);

module board(a = 0.5) {
    color("gold", a) difference() {
        translate([-pcb.x/2, -pcb.y/2, 0]) cube(pcb);
        holes() translate([0, 0, -1]) cylinder(d = holeD, h = 4);
    }
    color("dimgray", a) translate([-modSize.x/2, -modSize.y/2, pcb.z]) cube([modSize.x, modSize.y, glassZ - pcb.z]);
    color("deepskyblue", a) translate([viewX - viewSize.x/2, -viewSize.y/2, glassZ]) cube([viewSize.x, viewSize.y, 0.05]);
    usbL = 6;
    backPart(-pcb.x/2 - usbcOut + usbL/2, usbcY, [usbL, usbcW, usbcH], "silver", a);
    backPart(-pcb.x/2 - microOut + usbL/2, microY, [usbL, microW, microH], "silver", a);
    backPart(rst.x, rst.y, [3.5, 6, rst.z], "red", a);
    backPart(boot.x, boot.y, [3.5, 6, boot.z], "royalblue", a);
    backPart(led.x, led.y, [5, 5, led.z], "lime", a);
    backPart((sdX[0] + sdX[1])/2, pcb.y/2 - 7.5, [sdX[1] - sdX[0], 15, 2], "silver", a);
    backPart((sdX[0] + sdX[1])/2, pcb.y/2 + sdOut/2, [11, sdOut, 1.5], "black", a);
    espW = espY[1] - espY[0];
    backPart((espX[0] + antX)/2, (espY[0] + espY[1])/2, [antX - espX[0], espW, espH], "gray", a);
    backPart((antX + espX[1])/2, (espY[0] + espY[1])/2, [espX[1] - antX, espW, 0.8], "black", a);
    for (x = [p3X, cn1X]) backPart(x, pcb.y/2 - 2.5, [10.8, 5, backTall], "ivory", a);
    backPart(spkX, -pcb.y/2 + 2.5, [8.5, 5, backTall], "ivory", a);
    backPart(-pcb.x/2 + 2.5, p5Y, [5, 10.7, backTall], "ivory", a);
}
// plug bodies hard against the port mouths
module plugs() for (p = [[usbcY, usbcOut, usbcH], [microY, microOut, microH]])
    color("black", 0.4) translate([-pcb.x/2 - p[1] - 20, p[0] - plugBody.x/2, -p[2]/2 - plugBody.y/2]) cube([20, plugBody.x, plugBody.y]);

module screw(len) color("silver") translate([0, 0, threadEnd - len]) {
    cylinder(d = 2.9, h = len - 2);
    translate([0, 0, len - 2]) cylinder(d1 = 2.9, d2 = 0.5, h = 2);
    translate([0, 0, -headH]) cylinder(d1 = headD * 0.7, d2 = headD, h = headH);
}
module screws() {
    holes([-holeY]) screw(screwLen);
    holes([holeY]) screw(standOn ? standScrewLen : screwLen);
}

module caseSet() { board(); screws(); color("orange") back(); color("darkorange") front(); }

if (part == "front") rotate([180, 0, 0]) translate([0, 0, -topZ]) front();
if (part == "back") translate([0, 0, -backZ]) back();
if (part == "stand") stand();
if (part == "case_only") caseSet();
if (part == "assembled") { onCase() { caseSet(); } if (standOn) color("steelblue") stand(); }
if (part == "rear_view") onCase() { board(); screws(); color("orange") back(); color("darkorange") front(); }
if (part == "exploded") onCase() {
    board(0.7);
    color("darkorange") translate([0, 0, 25]) front();
    color("orange") translate([0, 0, -25]) back();
    translate([0, 0, -50]) screws();
}
if (part == "section") difference() {      // through two of the corner screws, USB end
    union() { board(1); screws(); color("orange") back(); color("darkorange") front(); }
    translate([-100, holeY, -50]) cube([200, 50, 100]);
}
if (part == "section_mid") difference() {  // across the middle, clear of the slots
    union() { board(1); color("orange") back(); color("darkorange") front(); }
    translate([8, -50, -50]) cube([100, 100, 100]);
}
// These three must be empty. PCB seats are lifted a hair so that touching is not a clash
if (part == "clash_board") {
    intersection() { translate([0, 0, 0.001]) front(); union() { board(); plugs(); } }
    intersection() { translate([0, 0, -0.001]) back(); union() { board(); plugs(); } }
    intersection() { onCase() { board(); plugs(); } stand(); }
}
if (part == "clash_parts") {
    intersection() { front(); back(); }
    intersection() { onCase() translate([0, -0.001, 0.001]) { front(); back(); } stand(); }
}
if (part == "clash_heads") { // screws against everything except the thread in the front posts
    intersection() { translate([0, 0, -0.001]) screws(); back(); }
    intersection() { translate([0, 0, -0.001]) screws(); board(); }
    intersection() { onCase() translate([0, 0, -0.03]) screws(); stand(); }
}
// must NOT be empty: presses the front 0.6 into the glass, to prove the check works
if (part == "clash_control") intersection() { translate([0, 0, -glassGap - 0.1]) front(); board(); }
