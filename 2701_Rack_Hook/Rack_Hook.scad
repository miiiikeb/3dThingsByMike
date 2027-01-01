// Rack hook: extra hook for an over-the-door wire hook rack.
// Drops over the top rail in a gap between two wire hooks, and leans on the front of the bottom rail.
// The seat is lower than the wire hooks, so the bags are staggered.
//
// Print as exported: flat on its side, no supports, so the layers run along the hook and not across it.
// In the model: [0,0] is the centre of the top rail, x is away from the door, y is up, z is along the rail.

part = "hook";          // [hook, gauge, fitted]

/* [Rack - MEASURE THESE, all guessed from a photo] */
railD = 5.0;            // thickness of the top rail wire
railGap = 40;           // top rail to bottom rail, centre to centre. Only affects the load check and picture
hookGap = 35;           // clear width between two wire hooks. Only affects the check and picture

/* [Hook] */
drop = 140;             // top rail centre down to where the strap sits
width = 16;             // along the rail
armT = 12;              // thickness of the arm
tipT = 9;               // thickness at the tip
seatR = 13;             // inside radius of the hook
tipRise = 14;           // straight part of the tip, above the curve

/* [Rail clip] */
clear = 0.6;            // total slack on the rail
lipT = 3.5;             // part that goes behind the rail
lipL = 9;               // how far it reaches below the rail centre
topT = 7;               // thickness over the rail

/* [Load check] */
loadKg = 10;            // design load per hook
maxStress = 10;         // MPa, low for PETG so it does not creep

/* [Hidden] */
cham = 1.2;
layer = 0.2;
$fn = 64;

slot = railD + clear;
armX = slot/2;                          // back of arm, in line with the front of the rails
seatX = armX + armT + seatR;            // centre of the hook curve
seatY = -drop + seatR;
W = loadKg * 9.81;

// Arm is worst below the bottom rail. The lip takes the pull that stops the hook tipping forward
armStress = W * (seatX - armX - armT/2) / (width * pow(armT, 2) / 6) + W / (width * armT);
lipForce = W * seatX / railGap;
lipStress = lipForce * slot/2 / (width * pow(lipT, 2) / 6);
echo(armStress = armStress, lipForce = lipForce, lipStress = lipStress,
     overall = drop + armT + slot/2 + topT);
assert(armStress < maxStress && lipStress < maxStress, "too much stress: increase armT, lipT or width");
assert(width + 4 <= hookGap, "hook is too wide for the gap");
assert(drop - seatR > railGap + railD, "the hook curve must start below the bottom rail");

// thickness tapers from arm to tip around the curve, inside radius stays constant
module curve() for (a = [180 : 6 : 354]) hull() for (b = [a, a + 6]) {
    t = armT + (tipT - armT) * (b - 180) / 180;
    translate([seatX, seatY] + (seatR + t/2) * [cos(b), sin(b)]) circle(d = t);
}

module clip2d(armEnd) difference() {
    // outside, rounded at the top and the end of the lip
    union() {
        offset(r = 3) offset(delta = -3)
            translate([-slot/2 - lipT, 0]) square([lipT + slot + armT, slot/2 + topT]);
        translate([-slot/2 - lipT, -lipL]) square([lipT, lipL + 3]);
        translate([armX, armEnd]) square([armT, 3 - armEnd]);
    }
    circle(d = slot);
    translate([-slot/2, -drop]) square([slot, drop]);
    // lead-in at the end of the lip
    translate([-slot/2, -lipL]) rotate(45) square(2, center = true);
}

module hook2d() {
    clip2d(seatY);
    curve();
    hull() for (y = [0, tipRise])
        translate([seatX + seatR + tipT/2, seatY + y]) circle(d = tipT);
}

// chamfered edges, stepped at the layer height
module slab(w) {
    translate([0, 0, cham]) linear_extrude(w - 2*cham) children();
    for (i = [0 : round(cham/layer) - 1]) for (z = [i*layer, w - (i + 1)*layer])
        translate([0, 0, z]) linear_extrude(layer) offset(delta = i*layer - cham) children();
}

module hook() slab(width) hook2d();

// thin, short clip, to check the fit on the rail first
module gauge() slab(5) clip2d(-25);

module rack() color("dimgray") {
    for (y = [0, -railGap]) translate([0, y, -130]) cylinder(d = railD, h = 260);
    p = hookGap + 30;
    for (k = [-1.5 : 1.5]) for (s = [-15 + railD/2, 15 - railD/2]) translate([railD, 0, k*p + s]) {
        rotate([90, 0, 0]) translate([0, 0, -railD]) cylinder(d = railD, h = 85 + railD);
        translate([15, -85, 0]) rotate([0, 0, 180]) rotate_extrude(angle = 150) translate([15, 0]) circle(d = railD);
    }
}

if (part == "hook") hook();
else if (part == "gauge") gauge();
else if (part == "fitted") rotate([90, 0, 0]) {
    rack();
    for (k = [-1 : 1]) translate([0, 0, k*(hookGap + 30) - width/2]) color("orange") hook();
}
