// Sail batten stay V3. Based on V2. Not yet printed or tested.
//
// V1 and V2 broke at the M10 nut pocket: when the mast trolley binds, the M10 stud is levered sideways
// and cracks run out from the pocket corners, across the layers. V3 puts far more plastic around the nut.
//
// Same as V2: nose face and M5 hole positions, captive nut size, batten bore size.
// Different:  the nut sits 4 mm deeper, the batten stops 13 mm further back, the bore is 3 mm further from the sail.
//
// Print standing on the nose, as exported. Pause at pauseZ (echoed) to drop in the M10 nut.
// In the model: x runs back from the nose face (x = 0, negative towards the batten), z = 0 is the sail.

include <0000_StdLibraries/vendor/BOSL2/std.scad>
include <0000_StdLibraries/vendor/BOSL2/screws.scad>

part = "print";         // [print, section, clash]

/* [M10 stud and captive nut] */
noseWall = 7;           // plastic in front of the nut (V2: 3). More than this crowds the front M5 nuts
m10NutSlop = 0.8;       // per side, as V2
m10NutDepth = 8;        // as V2
nutToBatten = 18;       // solid plastic between nut and batten (V2: 9)
studClearD = 10.3;      // in front of the nut: snug on the stud, but not threaded, so it cannot fight the nut
studTapD = 8.8;         // behind the nut: the stud cuts its own thread, as V2

/* [Batten] */
battenD = 17.2;
battenDepth = 62;       // V2: 60
axisZ = 14.8;           // height of the batten and stud above the sail (V2: 11.8)

/* [M5 bolts, positions as V2] */
m5X = [-24.5, -68.5];
m5Y = 15.875;
m5D = 5.2;
m5Grip = 5.5;           // plastic under the M5 nuts
m5NutSlop = 0.4;        // per side

/* [Body] */
noseR = 17;             // outer radius around the stud (V2: 13.6)
tailR = 14;             // outer radius at the batten end
baseW = 60;             // V2: 53.7 at the M5 nuts
sideH = 18;             // height of the straight sides
edgeR = 3;
bevel = 2;              // on the nose and tail edges

/* [Hidden] */
$fn = 90;
eps = 0.01;
nutX = noseWall;
bodyL = noseWall + m10NutDepth + nutToBatten + battenDepth;
m10AF = struct_val(nut_info("M10"), "width") + 2 * m10NutSlop;
m5AF = struct_val(nut_info("M5"), "width") + 2 * m5NutSlop;

echo(bodyL = bodyL, height = axisZ + noseR, m10AF = m10AF, pauseZ = noseWall + m10NutDepth);

// Outline seen from the end: [z, y] so that extruding along z and turning gives x = length
module outline(r, inset = 0){
    offset(delta = -inset) intersection(){
        translate([0, -100]) square([200, 200]);     // flat against the sail
        hull(){
            translate([axisZ, 0]) circle(r = r);
            for (y = [-1,1]) for (z = [edgeR, sideH - edgeR]) translate([z, y * (baseW / 2 - edgeR)]) circle(r = edgeR);
        }
    }
}

module slab(x, r, inset = 0){
    translate([0,0,x]) linear_extrude(height = eps) outline(r, inset);
}

// Cuts and body are built standing on the nose: print z = distance back from the nose face
module body(){
    hull(){
        slab(0, noseR, bevel);
        slab(bevel, noseR);
        slab(noseWall + m10NutDepth + nutToBatten, noseR);
        slab(bodyL - bevel, tailR);
        slab(bodyL - eps, tailR, bevel);
    }
}

module cuts(){
    translate([axisZ, 0, 0]){
        translate([0,0,-1]) cylinder(d = studClearD, h = noseWall + 1 + eps);
        translate([0,0,nutX]) linear_extrude(height = m10NutDepth) rotate(30) hexagon(id = m10AF, rounding = 1.5);
        translate([0,0,nutX]) cylinder(d = studTapD, h = bodyL);
        translate([0,0,bodyL - battenDepth]) cylinder(d = battenD, h = battenDepth + 1);
    }
    m5Cuts();
}

module m5Cuts(){
    for (x = m5X) for (y = [-1,1]) translate([0, y * m5Y, -x]) rotate([0,90,0]){
        translate([0,0,-1]) cylinder(d = m5D, h = 60);
        translate([0,0,m5Grip]) linear_extrude(height = 60) hexagon(id = m5AF, rounding = 0.8);
    }
}

module stay(){
    difference(){
        body();
        cuts();
    }
}

if (part == "print") stay();
else if (part == "section") difference(){       // cut through the stud, parallel to the sail
    stay();
    translate([axisZ, -100, -1]) cube(size = [200,200,200]);
}
else if (part == "clash") intersection(){       // must be empty: M5 cuts against stud, nut and batten
    m5Cuts();
    translate([axisZ, 0, 0]){
        cylinder(d = studClearD, h = bodyL);
        translate([0,0,nutX]) cylinder(d = m10AF / cos(30), h = m10NutDepth);
        translate([0,0,bodyL - battenDepth]) cylinder(d = battenD, h = battenDepth);
    }
}
