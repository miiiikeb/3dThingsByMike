// Table brace: two round rods from under the front corners of a wall-mounted table back to the wall.
// Arrangement origin: wall face at y = 0, underside of the table at z = 0, table centred on x = 0.
// Socket origin: where the rod centreline meets the table or wall. Mounting face on z = 0, rod leaning towards +y.

part = "arrangement";   // [arrangement, table_socket, wall_socket, table_section, wall_section, shim, gauge]

/* [Table and wall - depth and skirting-to-underside height measured, the rest estimated from the photo] */
tableW = 1200;          // along the wall (not visible in the photo)
tableD = 620;           // out from the wall (measured)
tableT = 55;            // top thickness, two plywood sheets
clearH = 920;           // top of the skirting to the underside of the table (measured)
bevel = 37;             // corner bevel along each edge (scaled from the ruler photo)
skirtH = 70;            // skirting board height

/* [Brace] */
rodD = 31.8;            // rod diameter (galvanised steel tube, 1.2 mm wall)
braceAngle = 32.74;     // rod angle from vertical. Set so a stock 1 m tube fits uncut at the 50 mm setback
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
lobeR = 50;             // foot centre to lobe tips
valleyR = 31;           // foot centre to the valleys between lobes
screwR = 40;            // foot centre to screws

/* [Wall socket foot] */
wallBase = 12;          // flat base below the rod centreline point. This is the face on the print bed
wallScrewX = 38;        // screws either side of centre
wallScrewLow = 3;       // lower screws, above the rod centreline point
wallScrewHigh = 52;     // upper screws
wallPad = 13;           // foot material around the wall screws, from their centre

/* [Screws - see BoM.md] */
tableScrewD = 5.5;      // clearance hole, 10g wafer head timber screw into the table
tableSeatD = 13;        // flat seat for the head
wallScrewD = 8;         // clearance hole, 6 mm AnkaScrew into the brick (Ramset data sheet)
wallSeatD = 17;         // seat for the flanged hex head, with room for a socket spanner
seatT = 5;              // material under the head
rodScrewD = 4.5;        // screw through the front of the sleeve into the rod

/* [Shims - between the table socket foot and the table] */
shimT = 1;              // thickness of the shim to export. Print 1, 2 and 4 for any total from 1 to 7
shimFit = 3;            // total shims allowed for when marking the wall holes, so it can be adjusted both ways
shimInset = 0.5;        // shim edge set back from the foot edge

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
wallLobes = concat([for (s = wallScrews()) [s.x, s.y, norm(s) + wallPad]],
    [for (x = [-1, 1]) [x * (wallScrewX + 5), -wallBase - footY(wallLean), 53]], [[0, 1, 48]]);
function wallFootR(a) = 35 + pow(lobeSum(a), 1 / 5);     // soft maximum, so the lobes run into each other smoothly
function lobeSum(a) = let(v = [for (l = wallLobes) pow((l[2] - 35) * bump(a, atan2(l.y, l.x), 26), 5)]) v * [for (x = v) 1];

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
tableScrews = [for (a = [-90, 30, 150]) screwR * [cos(a), sin(a)]];
module tableSocket() {
    socket(tableR, braceAngle, tableScrews, tableScrewD, tableSeatD);
}

// As printed and as fitted: wall face on y = 0, flat base down, rod leaning up and out towards +y
module wallSocket() {
    intersection() {
        rotate([90, 0, 180]) socket(wallR, wallLean, wallScrews(), wallScrewD, wallSeatD);
        translate([-100, -1, -wallBase]) cube([200, 200, 300]);
    }
}

// ---- Shim: same outline and holes as the table socket foot, thickness marked on top ----

module shim(t, label = true) {
    difference() {
        linear_extrude(t) polygon([for (p = footRing(tableR, braceAngle, 0, shimInset)) [p.x, p.y]]);
        for (p = tableScrews) translate([p.x, footY(braceAngle) + p.y, -1]) cylinder(d = tableScrewD + 0.6, h = t + 2, $fn = 32);
        if (label) translate([0, footY(braceAngle), t - 0.4]) linear_extrude(1) text(str(t), size = 16, halign = "center", valign = "center");
    }
}

// ---- Arrangement ----

floorZ = -clearH - skirtH;
tableH = tableT - floorZ;               // floor to the top surface
lowest = floorZ + skirtH + skirtGap + wallBase;         // lowest wall point that clears the skirting
frontSetback = max(setback, tableD + (lowest + shimFit) * tan(braceAngle));     // moves back if the rod would land too low
reach = tableD - frontSetback;          // horizontal run of the centreline
drop = reach / tan(braceAngle) + shimFit;         // where the centreline meets the wall, below the underside
axisLen = reach / sin(braceAngle);      // centreline length, table socket foot to wall
rodCut = axisLen - endDist(braceAngle) - endDist(wallLean);

// The table foot must stay on the table at both corners
outline = footRing(tableR, braceAngle, 0, 0);
edgeMargin = setback - max([for (p = outline) max(abs(p.x), -p.y)]);
bevelMargin = min([for (p = outline) (2 * setback - bevel - abs(p.x) + p.y) / sqrt(2)]);
assert(edgeMargin >= 2 && bevelMargin >= 2, "foot is too close to the table edge or bevel");
echo(edgeMargin = edgeMargin, bevelMargin = bevelMargin);
echo(frontSetback = frontSetback, drop = drop, wallPointAboveFloor = -drop - floorZ, rodCut = rodCut);
echo(dropAt50Setback = (tableD - setback) / tan(braceAngle) + shimFit, undersideAboveFloor = -floorZ);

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
        color("OrangeRed") translate([0, reach, -shimFit]) rotate([180, 0, 0]) tableSocket();
        color("Khaki") translate([0, reach, 0]) rotate([180, 0, 0]) shim(shimFit, false);
        color("OrangeRed") translate([0, 0, -drop]) wallSocket();
        color("Silver") translate([0, 0, -drop]) alongRod(braceAngle)
            translate([0, 0, endDist(wallLean)]) cylinder(d = rodD, h = rodCut);
    }
}

if (part == "arrangement") arrangement();
else if (part == "table_socket") tableSocket();
else if (part == "wall_socket") wallSocket();
else if (part == "table_section") difference() { tableSocket(); translate([0, -100, -1]) cube(200); }
else if (part == "wall_section") difference() { wallSocket(); translate([0, -100, -50]) cube(300); }
else if (part == "shim") shim(shimT);
else if (part == "gauge") difference() {
    cylinder(r = sleeveR - 2, h = 8);
    translate([0, 0, -1]) cylinder(r = boreR, h = 10);
}
