// Sail batten stay V2 (24 March 2024, exported as Stay2.stl).
// Changes from V1: a buttress around each pair of M5 bolts, rounded edges, a looser M5 nut fit, and a thinner
// end wall (3 mm, was 4 mm).
// Modelled lying flat on its base; V1 stands on end.

include <0000_StdLibraries/vendor/BOSL2/screws.scad>
include <0000_StdLibraries/vendor/BOSL2/std.scad>


M10Cover = 3;
M10SlotDepth =8;    //nut depth
M10OS = [0,0,5.4 + 0.5 * 8.8 + 2];
M10CoreR = 8.8/2;
M10CoreDepth = 10;
bigCoreR = 17.2 / 2;
bigCoreXOS = 20;

M5XOS1 = -(22 + 27) / 2;
M5XOS2 = M5XOS1 - 44;
M5YOS = (26.5 + 37) / 2 / 2;
M5ZOS = 5.5;
M5R = 5.2 /2;

module neg(){
    translate(M10OS) rotate([0,-90,0]) rotate([0,0,30]){
        translate([0,0,M10Cover]) nut_trap_inline(M10SlotDepth, "M10", $slop=.8, anchor = BOTTOM);
        translate([0,0,bigCoreXOS]) cylinder(h = 80,r = bigCoreR,$fn = 60);
        translate([0,0,-0.01]) cylinder(h = 80,r = M10CoreR ,$fn = 60);
    }

    for(x = [M5XOS1,M5XOS2]){
        for(y = [-1,1]){
            NutOS = [x, y * M5YOS, M5ZOS];
            translate(NutOS) rotate([0,0,0]) nut_trap_inline(30,"M5", $slop=.4, anchor = BOTTOM);
            CoreOS = [x, y * M5YOS, -0.01];
            translate(CoreOS) cylinder(h = 30,r = M5R,$fn = 60);
        }
    }
}
minkR = 3;
minkN = 32;

bigCoreSkin = 5 - minkR;
lateralRYOS = 49 / 2 - bigCoreR;
lateralRZOS = 1;
lateralRScale = [1,1,1];
lateralX = 80 - 2 * minkR;
lateralR = 8.5 - minkR;

nutBufferR = 11 - minkR;
nutBufferH = 15 - minkR;
nutBufferBevel = 0;

module pos(){
    hull() difference(){
        union(){
            translate([-minkR,0,25 - 5 - bigCoreR]) rotate([0,-90,0]) cylinder(h = lateralX,r = bigCoreR + bigCoreSkin,$fn = 60);
            for(y = [-lateralRYOS, lateralRYOS]){
                scale(lateralRScale) translate([-minkR,y,0]) rotate([0,-90,0]) cylinder(h = lateralX,r = lateralR,$fn = 60);
                scale(lateralRScale) translate([-minkR,y,lateralRZOS]) rotate([0,-90,0]) cylinder(h = lateralX,r = lateralR ,$fn = 60);

            }
        }
        translate([0,0,-25]) cube(size = [200,200,50], center = true);
    }
    xDim = M5XOS1 - M5XOS2 + 2 * nutBufferR;

    for(x = [M5XOS1,M5XOS2]){
        hull(){
            for(y = [-1,1]){
                NutOS = [x, y * M5YOS, M5ZOS];
                CoreOS = [x, y * M5YOS, 0];
                translate(CoreOS) cylinder(h = nutBufferH,r = nutBufferR,$fn = 60);
                translate(CoreOS + [0,0,nutBufferH]) cylinder(h = nutBufferBevel,r1 = nutBufferR, r2 = nutBufferR - nutBufferBevel,$fn = 60);
            }
            translate([-xDim+M5XOS1+nutBufferR,0,-0.01]) cube(size = [xDim,0.001,nutBufferH],center = false);
        }
    }    
}

rotate([0,00,0]) difference(){
    minkowski(){
        pos();
        difference(){
            sphere(r = minkR,$fn = minkN);
            translate([-10,-10,-20]) cube(size = 20, center = false);
        }
    }
        
    neg();
}
