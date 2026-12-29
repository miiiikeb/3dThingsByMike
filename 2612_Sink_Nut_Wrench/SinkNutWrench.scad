// Socket wrench for the hex backnut on a bathroom sink waste.
// Prints upright as modelled (socket up, bar holes down), no supports.
// All dimensions in mm.

include <0000_StdLibraries/vendor/BOSL2/std.scad>
include <0000_StdLibraries/vendor/BOSL2/screws.scad>

part = "wrench";        // [wrench, gauge, section, clash]

/* [Nut] */
nutAF = 44.8;           // nut size ACROSS FLATS (measured)
nutH = 6;               // nut thickness
nutClear = 0.4;         // total clearance across flats - tune with the gauge

/* [Body] */
boreD = 43;             // clears a 1 1/4" BSP thread (41.9 OD); nut ID measured at 39.5
threadH = 15;           // thread length below the sink, INCLUDING the nut (measured)
threadClear = 3;        // spare depth past the end of the thread
outerD = 70;            // body diameter
web = 5;                // solid material below the bar holes, and between them and the thread pocket
coreD = 30;             // central vertical hole, removes the unsupported area where the bar holes cross

/* [Tommy bar] */
barD = 10;              // bar or screwdriver shank diameter
barClear = 1;           // total clearance on the bar

/* [Reinforcing screws] */
screwLen = 20;          // M3 socket head cap screw, length under the head
screwPCR = 29.2;        // radius of the screw circle
screwOffset = 16.3;     // degrees from the middle of each flat towards the end loaded when TIGHTENING
                        // (anticlockwise looking into the socket). Use -16.3 for a loosening tool
headD = 6;              // counterbore diameter (heads measured at 5.4)
headH = 2.7;            // screw head height (measured)
headSink = 0.2;         // how far the heads sit below the rim
screwD = 3.4;           // clearance hole
nutM3H = 2.4;           // M3 nut thickness (DIN 934, measured at 2.3)
nutSlop = 0.2;          // clearance per side in the nut trap
tipOut = 1.6;           // screw thread showing past the nut
skin = 0.2;             // one layer left above each nut trap to bridge cleanly, screw pushes through

/* [Hidden] */
$fn = 120;
eps = 0.01;
chamfer = 1;
leadIn = 0.2;           // chamfer at the mouth of the socket, kept small for full grip on a shallow nut
socketAF = nutAF + nutClear;
socketDepth = nutH - 0.5;   // shoulder seats on the nut, so the rim stays 0.5 off the sink
wall = (outerD - socketAF / cos(30)) / 2;   // wall thickness at the hex corners
barHoleR = (barD + barClear) / 2;
pocketDepth = socketDepth + threadH - nutH + threadClear;   // total cavity depth from the rim
barZ = web + barHoleR;                  // bar centre above the bottom
barHoleTop = barZ + barHoleR;           // flat bridged roof, level with the top of the circle
solidLen = barHoleTop + web;
wrenchLen = solidLen + pocketDepth;     // minimum that fits the thread and bar holes
barRot = 30 + screwOffset;              // three through holes, six openings, each midway between two nut slots
headDepth = headH + headSink;
screwSeat = wrenchLen - headDepth;
trapTop = screwSeat - screwLen + tipOut + nutM3H;

assert(boreD < socketAF, "boreD must be smaller than the socket, or there is no shoulder");
assert(wall >= 4, "outerD too small: wall at the hex corners is under 4 mm");
echo(outerD = outerD, wall = wall, pocketDepth = pocketDepth, solidLen = solidLen, wrenchLen = wrenchLen, barToSink = wrenchLen - barZ);

// Hex pocket with lead-in, mouth at z = 0, cutting downwards
module socketCut(depth){
    up(eps) regular_prism(6, id = socketAF, h = depth + eps, anchor = TOP);
    up(eps) regular_prism(6, id1 = socketAF, id2 = socketAF + 2 * leadIn, h = leadIn + eps, anchor = TOP);
}

// Horizontal round hole. The top is cut off flat to a short bridge, so it prints without support
module barHole(){
    rotate([90,0,0]) linear_extrude(height = outerD + 2, center = true) teardrop2d(r = barHoleR, cap_h = barHoleR);
}

module body(h){
    cylinder(d1 = outerD - 2 * chamfer, d2 = outerD, h = chamfer);
    translate([0,0,chamfer]) cylinder(d = outerD, h = h - 2 * chamfer);
    translate([0,0,h - chamfer]) cylinder(d1 = outerD, d2 = outerD - 2 * chamfer, h = chamfer);
}

// One vertical screw behind the loaded end of each hex flat, nuts slide in from the side
module screwCuts(){
    for (a = [30:60:330]) rotate([0,0,a + screwOffset]) translate([screwPCR,0,0]){
        translate([0,0,screwSeat]) cylinder(d = headD, h = headDepth + 1, $fn = 48);
        translate([0,0,trapTop + skin]) cylinder(d = screwD, h = screwSeat - trapTop, $fn = 32);
        translate([0,0,screwSeat - screwLen - 0.5]) cylinder(d = screwD, h = trapTop - screwSeat + screwLen, $fn = 32);
        translate([0,0,trapTop]) nut_trap_side(outerD / 2 - screwPCR + 2, "M3", thickness = "DIN", $slop = nutSlop, anchor = TOP);
    }
}

module barCuts(){
    for (r = [0,60,120]) translate([0,0,barZ]) rotate([0,0,r + barRot]) barHole();
}

module wrench(){
    difference(){
        body(wrenchLen);
        translate([0,0,solidLen]) cylinder(d = boreD, h = pocketDepth + 1);
        translate([0,0,wrenchLen]) socketCut(socketDepth);
        translate([0,0,-1]) cylinder(d = coreD, h = solidLen + 2);
        barCuts();
        screwCuts();
    }
}

// Short ring with the same socket, to check the fit before the long print
module gauge(){
    h = nutH + 2;
    difference(){
        body(h);
        translate([0,0,-1]) cylinder(d = boreD, h = h + 2);
        translate([0,0,h]) socketCut(socketDepth);
    }
}

if (part == "wrench") wrench();
else if (part == "gauge") gauge();
else if (part == "section") difference(){
    rotate([0,0,-screwOffset]) wrench();   // cut through two of the screws
    translate([0,-100,-1]) cube(size = [200,200,wrenchLen + 2]);
}
else if (part == "clash") intersection(){   // must be empty
    screwCuts();
    union(){
        barCuts();
        translate([0,0,solidLen]) cylinder(d = boreD, h = pocketDepth + 1);
        translate([0,0,wrenchLen]) socketCut(socketDepth);
    }
}
