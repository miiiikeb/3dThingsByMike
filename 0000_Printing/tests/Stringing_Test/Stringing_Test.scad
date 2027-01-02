// Stringing and temperature tower for PLA rated 190-230 C.
// Two towers 30 mm apart: every layer travels across the gap.
// Each 8 mm band prints 10 C cooler than the one below it.
// The temperature changes are in Stringing_Test_PLA_MK3S.ini, not in the STL.
temps  = [230, 220, 210, 200, 190]; // bottom to top
base_h = 1.2;
band_h = 8;
gap    = 30;
sq     = 14;  // labelled tower, square
rd     = 10;  // plain tower, diameter
$fn = 64;

h = band_h * len(temps);

// base
translate([-4, -4, 0]) cube([sq + gap + rd + 8, sq + 8, base_h]);

// labelled tower
difference() {
    translate([0, 0, base_h]) cube([sq, sq, h]);
    for (i = [0 : len(temps) - 1]) {
        z = base_h + i * band_h;
        // label
        translate([sq / 2, 0.6, z + band_h / 2])
            rotate([90, 0, 0]) linear_extrude(1)
                text(str(temps[i]), size = 4.6, halign = "center", valign = "center",
                     font = "Liberation Sans:style=Bold");
        // groove marking the start of each new band
        if (i > 0) translate([0, 0, z - 0.2]) difference() {
            translate([-1, -1, 0]) cube([sq + 2, sq + 2, 0.4]);
            translate([0.4, 0.4, -1]) cube([sq - 0.8, sq - 0.8, 3]);
        }
    }
}

// plain tower
translate([sq + gap + rd / 2, sq / 2, base_h]) cylinder(d = rd, h = h);
