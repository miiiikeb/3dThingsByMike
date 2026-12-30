// Table brace: two round rods from under the front corners of a wall-mounted table back to the wall.
// Arrangement origin: wall face at y = 0, underside of the table at z = 0, table centred on x = 0.
// Socket origin: where the rod centreline meets the table or wall. Mounting face on z = 0, rod leaning towards +y.

part = "arrangement";   // [arrangement, table_socket, wall_socket, table_section, wall_section, gauge, stub, wheel, cap, drill_guide, adjuster, adjuster_section]

/* [Table and wall - ESTIMATED from the photo, within about 10%] */
tableW = 1200;          // along the wall (not visible in the photo)
tableD = 490;           // out from the wall
tableT = 55;            // top thickness, two plywood sheets
tableH = 800;           // floor to the top surface
bevel = 37;             // corner bevel along each edge (scaled from the ruler photo)
skirtH = 70;            // skirting board height

/* [Brace] */
rodD = 30;              // rod diameter
braceAngle = 30;        // rod angle from vertical
setback = 50;           // rod centreline to the side edges, and the least allowed to the front edge
skirtGap = 15;          // least gap from the skirting to the wall socket

/* [Both sockets] */
rodClear = 0.6;         // total clearance on the rod diameter - tune with the gauge
wall = 5;               // sleeve wall thickness
grip = 50;              // rod depth inside the sleeve
footT = 6;              // foot thickness, also the least material behind the rod end
flare = 0.9;            // how far the lobes run up the sleeve, 0 to 1
edgeR = 3;              // rounding on the foot edge
lipR = 2.5;             // rounding on the sleeve mouth

/* [Table socket foot] */
lobeR = 48;             // foot centre to lobe tips
valleyR = 30;           // foot centre to the valleys between lobes
screwR = 38;            // foot centre to screws

/* [Wall socket foot] */
wallBase = 12;          // flat base below the rod centreline point. This is the face on the print bed
wallScrewX = 36;        // screws either side of centre
wallScrewLow = 3;       // lower screws, above the rod centreline point
wallScrewHigh = 48;     // upper screws

/* [Screws - pan or wafer head] */
tableScrewD = 4.8;      // clearance hole, 8g wood screw into the table
tableSeatD = 12;        // flat seat for the head
wallScrewD = 5.5;       // clearance hole, 10g screw into a plug in the brick
wallSeatD = 13;         // flat seat for the head
seatT = 5;              // material under the head
rodScrewD = 4.5;        // screw through the front of the sleeve into the rod

/* [Length adjuster - M12 x 120 hex bolt, nut, thin locknut and washer] */
useAdjuster = true;     // false = plain rod straight into the table socket
adjust = 0;             // position drawn, mm longer (+) or shorter (-) than the middle
travel = 10;            // adjustment either way from the middle
boltD = 12;
boltLen = 120;          // under the head
hexAF = 19;             // nut and head across flats. 18 mm (ISO) ones also lock in this pocket
hexClear = 0.4;         // total clearance across flats
headH = 7.5;            // bolt head height
nutH = 10;              // thinnest full nut (DIN 934)
lockH = 6;              // thin locknut
washerH = 2.5;
washerD = 24;
proud = 0.3;            // steel stands this far out of the plastic, so the steel takes the load
wheelD = 54;            // handwheel over the scallops
wheelLip = 3;           // plastic between the nut and the locknut
capT = 6;               // cap thickness over the rod end
capSkirt = 25;          // cap depth down the rod
capWall = 3.5;
holeD = 13;             // bolt hole in the rod

/* [Hidden] */
$fn = 96;
nA = 180;               // points around each socket
boreR = (rodD + rodClear) / 2;
sleeveR = boreR + wall;
wallLean = 90 - braceAngle;             // rod angle from square to the wall

// All along the rod axis, from the mounting face, for a rod leaning by "lean" from square to that face
function endDist(lean) = (footT + boreR * sin(lean)) / cos(lean);   // square-cut rod end
function mouth(lean) = endDist(lean) + grip;
function footY(lean) = footT * tan(lean);                           // foot centre, towards the lean

// ---- Foot outlines: radius at angle a about the foot centre ----

function tableFootR(a) = valleyR + (lobeR - valleyR) * pow((1 + cos(3 * (a + 90))) / 2, 1.2);

function angDiff(a, b) = abs((a - b + 540) % 360 - 180);
function wallScrews() = [for (x = [-1, 1], y = [wallScrewLow, wallScrewHigh]) [x * wallScrewX, y - footY(wallLean)]];
function bump(a, c, w) = exp(-pow(angDiff(a, c) / w, 2));
// lobes as [x, y, radius about the foot centre]: the four screws, the base corners, and the web behind the sleeve
wallLobes = concat([for (s = wallScrews()) [s.x, s.y, norm(s) + 10]],
    [for (x = [-1, 1]) [x * 40, -wallBase - footY(wallLean), 48]], [[0, 1, 46]]);
function wallFootR(a) = 34 + pow(lobeSum(a), 1 / 5);     // soft maximum, so the lobes run into each other smoothly
function lobeSum(a) = let(v = [for (l = wallLobes) pow((l[2] - 34) * bump(a, atan2(l.y, l.x), 26), 5)]) v * [for (x = v) 1];

// ---- Socket skin: rings that tilt from flat on the mounting face to square with the rod ----

function smooth(t) = t * t * (3 - 2 * t);

function footRing(R, lean, z, inset) = [for (i = [0:nA-1]) let(a = 360 * i / nA, r = R[i] - inset)
    [r * cos(a), footY(lean) + r * sin(a), z]];

// s = distance along the rod axis, b = 1 for the foot outline, 0 for the bare sleeve
function bodyRing(R, lean, s, b, inset = 0) = let(
        s0 = footT / cos(lean),
        t = lean * smooth(min(1, max(0, (s - s0) / (mouth(lean) - lipR - s0)))))
    [for (i = [0:nA-1]) let(
        a = 360 * i / nA,
        rs = sleeveR / sqrt(pow(cos(a), 2) + pow(sin(a) * cos(lean - t), 2)),   // round sleeve cut by the tilted plane
        r = rs + (R[i] - edgeR - rs) * b - inset)
    [r * cos(a), s * sin(lean) + r * sin(a) * cos(t), s * cos(lean) - r * sin(a) * sin(t)]];

function socketRings(R, lean) = let(
        s0 = footT / cos(lean), m = mouth(lean), flareLen = flare * (m - lipR - s0))
    concat(
        [footRing(R, lean, 0, 0.4), footRing(R, lean, 0.4, 0)],             // small chamfer on the mounting face
        [for (p = [0:15:75]) footRing(R, lean, footT - edgeR + edgeR * sin(p), edgeR * (1 - cos(p)))],
        [for (p = [0:2:90]) bodyRing(R, lean, s0 + flareLen * (1 - cos(p)), 1 - sin(p))],
        [for (p = [0:15:90]) bodyRing(R, lean, m - lipR + lipR * sin(p), 0, lipR * (1 - cos(p)))]);

module skinRings(rs) {
    n = len(rs);
    polyhedron(points = [for (r = rs) each r], faces = concat(
        [[for (i = [0:nA-1]) i]],
        [for (k = [0:n-2], i = [0:nA-1]) let(j = (i + 1) % nA) each [
            [k * nA + i, (k + 1) * nA + i, (k + 1) * nA + j], [k * nA + i, (k + 1) * nA + j, k * nA + j]]],
        [[for (i = [nA-1:-1:0]) (n - 1) * nA + i]]), convexity = 6);
}

module alongRod(lean) { rotate([-lean, 0, 0]) children(); }     // +z runs along the rod, away from the mounting face

// screws = positions about the foot centre
module socket(R, lean, screws, screwD, seatD) {
    difference() {
        skinRings(socketRings(R, lean));
        alongRod(lean) {
            translate([0, 0, endDist(lean)]) cylinder(r = boreR, h = grip + 1);
            translate([0, 0, mouth(lean) - 1.5]) cylinder(r1 = boreR, r2 = boreR + 2, h = 2);   // lead-in
            translate([0, 0, mouth(lean) - 15]) rotate([90, 0, 0]) cylinder(d = rodScrewD, h = 60, $fn = 32);
        }
        for (p = screws) translate([p.x, footY(lean) + p.y, 0]) {
            translate([0, 0, -1]) cylinder(d = screwD, h = 20, $fn = 32);
            translate([0, 0, seatT]) cylinder(d1 = seatD, d2 = seatD + 6, h = 60);
        }
    }
}

tableR = [for (i = [0:nA-1]) tableFootR(360 * i / nA)];
wallR = [for (i = [0:nA-1]) wallFootR(360 * i / nA)];

// As printed, table face on the bed
module tableSocket() {
    socket(tableR, braceAngle, [for (a = [-90, 30, 150]) screwR * [cos(a), sin(a)]], tableScrewD, tableSeatD);
}

// As printed and as fitted: wall face on y = 0, flat base down, rod leaning up and out towards +y
module wallSocket() {
    intersection() {
        rotate([90, 0, 180]) socket(wallR, wallLean, wallScrews(), wallScrewD, wallSeatD);
        translate([-100, -1, -wallBase]) cube([200, 200, 300]);
    }
}

// ---- Length adjuster: z = 0 on the socket floor, +z down the rod ----

wheelH = nutH - proud + wheelLip;
wheelMin = grip + lockH + 0.5;                              // wheel wound right in, locknut against the stub
function wheelZ(adj) = wheelMin + travel + adj;             // locknut side of the wheel
function capZ(adj) = wheelZ(adj) + wheelH + proud + washerH;
function rodEndZ(adj) = capZ(adj) + capT;
boltTip = headH + boltLen;                                  // head sits on the socket floor
holeDepth = ceil(boltTip - rodEndZ(-travel) + 5);           // bolt hole in the rod
engaged = boltTip - capZ(travel);                           // bolt left in the cap and rod when fully extended
assert(engaged >= 2 * boltD, "bolt too short for this travel");
assert(abs(adjust) <= travel, "adjust is beyond the travel");

module hexPocket(h) { cylinder(d = (hexAF + hexClear) / cos(30), h = h, $fn = 6); }

// Fills the table socket in place of the rod and stops the bolt turning
module stub() {
    c = 1;
    difference() {
        union() {
            cylinder(d1 = rodD - 2 * c, d2 = rodD, h = c);
            translate([0, 0, c]) cylinder(d = rodD, h = grip - 2 * c);
            translate([0, 0, grip - c]) cylinder(d1 = rodD, d2 = rodD - 2 * c, h = c);
        }
        translate([0, 0, -1]) hexPocket(headH - proud + 1);
        cylinder(d = boltD + 0.4, h = grip + 1);
        // pilot for the socket's side screw, stops short of the bolt
        translate([0, 0, grip - 15]) rotate([90, 0, 0]) translate([0, 0, boltD / 2 + 1.5]) cylinder(d = 3, h = rodD, $fn = 32);
    }
}

// Scalloped handwheel around the nut. Locknut side on z = 0, nut side open
module wheel() {
    n = 7;
    // radius of the wave outline
    function wr(a, inset) = wheelD / 2 - 2 + 2 * cos(n * a) - inset;
    prof = concat([for (p = [45:15:90]) [3 * (cos(45) - cos(p)), 3 * (1 - sin(p))]],
        [for (p = [0:15:90]) [wheelH - 3 + 3 * sin(p), 3 * (1 - cos(p))]]);
    difference() {
        // rounded both edges; the bed edge starts at 45 degrees
        union() for (i = [0:len(prof) - 2]) let(a = prof[i], b = prof[i + 1])
            skinWave(a[0], b[0], [for (t = [0:2:358]) wr(t, a[1])], [for (t = [0:2:358]) wr(t, b[1])]);
        translate([0, 0, -1]) cylinder(d = boltD + 1, h = wheelH + 2);
        translate([0, 0, wheelLip]) hexPocket(wheelH);
    }
}
module skinWave(z0, z1, r0, r1) {
    n = len(r0);
    if (z1 - z0 > 0.001) polyhedron(points = concat(
        [for (i = [0:n-1]) [r0[i] * cos(360 * i / n), r0[i] * sin(360 * i / n), z0]],
        [for (i = [0:n-1]) [r1[i] * cos(360 * i / n), r1[i] * sin(360 * i / n), z1]]),
        faces = concat([[for (i = [0:n-1]) i]], [[for (i = [n-1:-1:0]) n + i]],
            [for (i = [0:n-1]) let(j = (i + 1) % n) each [[i, n + i, n + j], [i, n + j, j]]]));
}

// Cup over the end of the rod. Washer face on z = 0
module cap() {
    r0 = washerD / 2 + 3;
    r1 = boreR + capWall;
    h = capT + capSkirt;
    cornerWall = r0 + (r1 - r0) * smooth((capT - 1) / capT) - boreR;
    assert(cornerWall >= 2.5, "cap wall too thin at the rod end");
    difference() {
        rotate_extrude() polygon(concat([[0, 0], [r0 - 1, 0]],
            [for (t = [0:0.05:1]) [r0 + (r1 - r0) * smooth(t), 1 + capT * t]],     // full width by the rod end, so the wall stays thick at its corner
            [[r1, h - 1.5], [r1 - 1.5, h], [0, h]]));
        translate([0, 0, -1]) cylinder(d = boltD + 0.5, h = capT + 2);
        translate([0, 0, capT]) cylinder(r = boreR, h = h);
        translate([0, 0, h - 1]) cylinder(r1 = boreR, r2 = boreR + 1, h = 1.01);
    }
}

// Slips over the rod end to keep the bolt hole central and straight. Drill side on z = 0
module drillGuide() {
    guide = 30;
    difference() {
        union() {
            cylinder(d = 28, h = guide);
            translate([0, 0, guide - 10]) cylinder(r1 = 14, r2 = boreR + capWall, h = 6);
            translate([0, 0, guide - 4]) cylinder(r = boreR + capWall, h = 44);
        }
        translate([0, 0, -1]) cylinder(d = holeD + 0.3, h = guide + 2);
        translate([0, 0, guide]) cylinder(r = boreR, h = 50);
    }
}

module adjuster(adj) {
    module steel() color("Silver") children();
    color("OrangeRed") stub();
    color("DarkOrange") translate([0, 0, wheelZ(adj)]) wheel();
    color("OrangeRed") translate([0, 0, capZ(adj)]) cap();
    steel() cylinder(d = hexAF / cos(30), h = headH, $fn = 6);
    steel() cylinder(d = boltD, h = boltTip);
    steel() translate([0, 0, wheelZ(adj) - lockH]) cylinder(d = hexAF / cos(30), h = lockH, $fn = 6);
    steel() translate([0, 0, wheelZ(adj) + wheelLip]) cylinder(d = hexAF / cos(30), h = nutH, $fn = 6);
    steel() translate([0, 0, capZ(adj) - washerH]) cylinder(d = washerD, h = washerH);
}

echo(adjusterRodEnd = rodEndZ(0), holeDepth = holeDepth, engaged = engaged, liftPerTurn = 1.75 / cos(braceAngle));

// ---- Arrangement ----

floorZ = tableT - tableH;
lowest = floorZ + skirtH + skirtGap + wallBase;         // lowest wall point that clears the skirting
frontSetback = max(setback, tableD + lowest * tan(braceAngle));     // moves back if the rod would land too low
reach = tableD - frontSetback;          // horizontal run of the centreline
drop = reach / tan(braceAngle);         // where the centreline meets the wall, below the underside
axisLen = reach / sin(braceAngle);      // centreline length, underside to wall
rodCut = axisLen - endDist(braceAngle) - endDist(wallLean) - (useAdjuster ? rodEndZ(0) : 0);

// The table foot must stay on the table at both corners
outline = footRing(tableR, braceAngle, 0, 0);
edgeMargin = setback - max([for (p = outline) max(abs(p.x), -p.y)]);
bevelMargin = min([for (p = outline) (2 * setback - bevel - abs(p.x) + p.y) / sqrt(2)]);
assert(edgeMargin >= 2 && bevelMargin >= 2, "foot is too close to the table edge or bevel");
echo(edgeMargin = edgeMargin, bevelMargin = bevelMargin);
echo(frontSetback = frontSetback, drop = drop, wallPointAboveFloor = -drop - floorZ, rodCut = rodCut);
echo(dropAt50Setback = (tableD - setback) / tan(braceAngle), undersideAboveFloor = -floorZ);

module tableTop() {
    w = tableW / 2;
    linear_extrude(tableT) polygon([[-w, 0], [w, 0], [w, tableD - bevel], [w - bevel, tableD],
        [bevel - w, tableD], [-w, tableD - bevel]]);
}

module arrangement() {
    w = tableW + 300;
    color("BurlyWood") tableTop();
    color("Gainsboro") translate([-w / 2, -20, floorZ]) cube([w, 20, tableH + 200]);
    color("Ivory") translate([-w / 2, 0, floorZ]) cube([w, 15, skirtH]);
    color("DarkGray") translate([-w / 2, -20, floorZ - 10]) cube([w, tableD + 170, 10]);
    for (s = [-1, 1]) translate([s * (tableW / 2 - setback), 0, 0]) {
        color("OrangeRed") translate([0, reach, 0]) rotate([180, 0, 0]) tableSocket();
        if (useAdjuster) translate([0, reach, 0]) rotate([180, 0, 0]) alongRod(braceAngle)
            translate([0, 0, endDist(braceAngle)]) adjuster(adjust);
        color("OrangeRed") translate([0, 0, -drop]) wallSocket();
        color("Peru") translate([0, 0, -drop]) alongRod(braceAngle)
            translate([0, 0, endDist(wallLean)]) cylinder(d = rodD, h = rodCut);
    }
}

if (part == "arrangement") arrangement();
else if (part == "table_socket") tableSocket();
else if (part == "wall_socket") wallSocket();
else if (part == "table_section") difference() { tableSocket(); translate([0, -100, -1]) cube(200); }
else if (part == "wall_section") difference() { wallSocket(); translate([0, -100, -50]) cube(300); }
else if (part == "stub") translate([0, 0, grip]) rotate([180, 0, 0]) stub();      // head pocket up
else if (part == "wheel") wheel();
else if (part == "cap") cap();
else if (part == "drill_guide") drillGuide();
else if (part == "adjuster") adjuster(adjust);
else if (part == "adjuster_section") difference() {
    union() {
        color("Khaki") translate([0, 0, -endDist(braceAngle)]) alongRod(-braceAngle) tableSocket();
        adjuster(adjust);
        color("Peru") translate([0, 0, rodEndZ(adjust)]) difference() {
            cylinder(d = rodD, h = 90);
            translate([0, 0, -1]) cylinder(d = holeD, h = holeDepth + 1);
        }
    }
    translate([0, -100, -50]) cube(400);
}
else if (part == "gauge") difference() {
    cylinder(r = sleeveR - 2, h = 8);
    translate([0, 0, -1]) cylinder(r = boreR, h = 10);
}
