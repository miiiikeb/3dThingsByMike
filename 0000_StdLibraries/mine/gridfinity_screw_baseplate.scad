/**
 * Gridfinity baseplate that uses less material, for fixing down with screws only (no magnets).
 *
 * Origin: my edit of weighted_baseplate() in vendor/gridfinity-jamie/gridfinity_baseplate.scad,
 * moved here so that the vendored file stays as upstream wrote it. The original is MIT licensed,
 * copyright (c) 2022 Jamie: see vendor/gridfinity-jamie/LICENSE.
 *
 * Open this file to render a plate at the size below, or `use` it and call screw_baseplate().
 */
include <0000_StdLibraries/vendor/gridfinity-jamie/gridfinity_modules.scad>
use <0000_StdLibraries/vendor/gridfinity-jamie/gridfinity_baseplate.scad>   // for frame_plain

xsize = 5;
ysize = 3;

screw_baseplate(xsize, ysize);

module screw_baseplate(num_x, num_y) {
  magnet_od = 6.5;
  magnet_position = min(gridfinity_pitch/2-8, gridfinity_pitch/2-4-magnet_od/2);
  magnet_thickness = 0;
  eps = 0.1;
  
  difference() {
    frame_plain(num_x, num_y, 2.0);
    
    gridcopy(num_x, num_y) {
      cornercopy(magnet_position) {
        translate([0, 0, -magnet_thickness])
        cylinder(d=magnet_od, h=magnet_thickness+eps, $fn=48);
        
        translate([0, 0, -6.4]) cylinder(d=3.5, h=6.4, $fn=24);
        
        // counter-sunk holes in the bottom
        translate([0, 0, -2.01]) cylinder(d1=6.5, d2=3.5, h=1.5, $fn=24);
      }
      
      //translate([-10.7, -10.7, -6.41]) cube([21.4, 21.4, 4.01]);
      
      hull() for (a2=[0,90]) rotate([0, 0, a2])
      for (a=[0, 180]) rotate([0, 0, a])
      translate([-13.9, 0, -6.41]) cylinder(d=8.5, h=100, $fn=24);
    }
  }
}
