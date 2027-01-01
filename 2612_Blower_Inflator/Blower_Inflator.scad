// Blower inflator: plugs inside the extender tube of a Bosch GBL 18V-120 blower and feeds the
// pinch valve of a pool toy. Not yet printed or tested.
//
// The probe is long enough to push the valve flap open, so the valve should not need pinching.
// Print as exported: plug on the bed, probe up, no supports.
// In the model: z = 0 is the end of the plug, z increases towards the toy.

part = "adapter";       // [adapter, section]

/* [Extender tube] */
tubeBore = 21.8;        // measured at the open end
plugL = 20;
plugEndD = 21.6;        // plug tapers from this...
plugRootD = 23.6;       // ...to this. Raise both if loose
plugStretch = 0.8;      // the tube is rubbery: expected stretch on diameter when pushed home
wall = 1.8;             // four 0.45 mm lines

/* [Collar] */
collarD = 27;           // finger grip, and stops the plug going right in
collarL = 6;            // parallel part, carries the relief holes
reliefN = 6;            // 0 for none
reliefD = 3.5;

/* [Valve] */
valveBore = 8.2;        // measured
valveDepth = 18;        // measured, rim to flap
flapReach = 3;          // probe goes this far past the flap. Use -3 to stop short and pinch by hand
stretch = 0.7;          // how much the soft valve stretches over the probe where it seals

/* [Probe] */
probeD = 8.0;           // straight part, slides into the valve
sealD = 10.0;           // thick end of the sealing taper
sealL = 10;
probeWall = 0.87;       // two lines
slotW = 3.0;            // slot across the tip, lets air out past the flap
slotL = 4;

/* [Hidden] */
$fn = 96;

// distance from the thin end of the taper to where the valve rim should sit
sealAt = sealL * (valveBore + stretch - probeD) / (sealD - probeD);
straightL = valveDepth + flapReach - sealAt;
rootD = sealD + 2;      // thickened foot of the probe, where it would snap
rootL = 3;

pe = plugEndD/2;  pr = plugRootD/2;  cr = collarD/2;
z1 = plugL;                         // start of collar chamfer
z2 = z1 + cr - pr;                  // collar, full width
z3 = z2 + collarL;                  // start of 45 degree cone
z4 = z3 + cr - rootD/2;             // foot of probe
z5 = z4 + rootL;                    // thick end of sealing taper
z6 = z5 + sealL;                    // thin end of sealing taper
z7 = z6 + straightL;                // tip

plugged = plugL * (tubeBore + plugStretch - plugEndD) / (plugRootD - plugEndD);
echo(height = z7, probeLength = z7 - z5, probeBore = probeD - 2*probeWall, plugWedgesAt = plugged);
assert(plugged > 5 && plugged < plugL, "plug taper does not wedge in tubeBore");
assert(sealAt > 0 && sealAt < sealL, "valve rim does not land on the sealing taper");

module body() rotate_extrude() polygon([
    // outside, going up
    [pe - 0.8, 0], [pe, 1.5], [pr, z1], [cr, z2], [cr, z3], [rootD/2, z4], [sealD/2, z5],
    [probeD/2, z6], [probeD/2, z7 - 0.4], [probeD/2 - 0.4, z7],
    // inside, coming down
    [probeD/2 - probeWall, z7], [probeD/2 - probeWall, z6], [sealD/2 - probeWall, z5],
    [sealD/2 - probeWall, z4], [cr - wall, z3], [cr - wall, z2],
    [pr - wall, z1], [pe - wall, 0]
]);

module adapter() difference() {
    body();
    if (reliefN > 0) for (i = [0:reliefN-1])
        rotate(i*360/reliefN) translate([0, 0, (z2 + z3)/2]) rotate([0, 90, 0])
            cylinder(d = reliefD, h = cr + 1, $fn = 32);
    translate([-probeD, -slotW/2, z7 - slotL]) cube([2*probeD, slotW, slotL + 1]);
}


if (part == "adapter") adapter();
else if (part == "section") difference() {
    adapter();
    translate([-50, -100, -1]) cube([100, 100, 200]);
}
