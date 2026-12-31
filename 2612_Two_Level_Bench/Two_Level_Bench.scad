// Two Level Bench: arrangement for approval. No printed parts are designed yet;
// the coloured (orange) feet, sockets and saddles are placeholders.
// Millimetres. X = along the wall, Y = out from the wall, Z = up from the floor.

view = "iso";            // "iso", "side" or "front" (side and front add dimensions)

/* [Existing table: * = estimated or guessed, measure first] */
tableW     = 1200;       // * guess, never measured
tableD     = 620;        // measured
tableT     = 55;         // * from photo
bevel      = 37;         // * from photo
skirtH     = 70;         // * from photo
skirtT     = 18;         // * guess, for drawing only
underTable = 920 + skirtH;   // 920 measured from the top of the skirting

/* [Legs] */
tubeD   = 31.8;
tubeT   = 1.2;
legIn   = 70;            // leg centre in from the front and side edges
endT    = 8;             // solid plastic under and over the tube
shimGap = 4;             // height left for shims

/* [Lower shelf] */
shelfTop = 300;
shelfD   = 600;           // flush with the front of the top; 400 gives the cut-down version
shelfT   = 18;
shelfY   = 20;           // back edge clear of the wall
timberW  = 70;           // 70 x 35 pine rails and wall cleats
timberT  = 35;
saddleT  = 6;            // spacer between the round tube and the flat rail

/* [Upper wall cleat] */
cleatW      = 600;       // * must fit between the existing brackets
anchorSpan  = 500;       // between the end anchors

/* [Loads, newtons] */
g = 9.81;
topLoad   = 50*g;        // spread over the top
shelfLoad = 30*g;        // spread over the shelf
lean      = 100*g;       // person on one front corner
push      = 20*g;        // sideways shove at the front edge

legY   = tableD - legIn;
legX   = [legIn, tableW - legIn];
tubeL  = underTable - 2*endT - shimGap;
railZ  = shelfTop - shelfT - timberW;
railX  = [legX[0] + tubeD/2 + saddleT, legX[1] - tubeD/2 - saddleT - timberT];
railEnd = max(legY + 30, shelfY + shelfD - 20);
notchX = legIn + tubeD/2 + 4;          // front corners cut out to clear the legs
notchY = legY - tubeD/2 - 4;

// ---------- Hand checks, printed to the console ----------
cleatY  = timberT/2;                       // line where the cleat holds the top
arm     = legY - cleatY;
topWt   = tableW*tableD*tableT*600e-9*g;   // plywood at 600 kg/m3
shelfWt = tableW*shelfD*shelfT*600e-9*g;
legArea = PI/4*(pow(tubeD,2) - pow(tubeD-2*tubeT,2));
legI    = PI/64*(pow(tubeD,4) - pow(tubeD-2*tubeT,4));
span    = legX[1] - legX[0];

leanLeg  = lean*(tableD-cleatY)/arm*(tableW-legIn)/span;      // lever effect of overhang both ways
topLeg   = (topLoad+topWt)*(tableD/2-cleatY)/arm/2;
shelfLeg = (shelfLoad+shelfWt)*(shelfY+shelfD/2-cleatY)/arm;  // worst: all at one end
legN     = leanLeg + topLeg + shelfLeg;
buckleN  = PI*PI*200000*legI/pow(tubeL,2);
E_ply    = 7000;
shelfSag = 5*(shelfLoad+shelfWt)/tableW*pow(span,4)/(384*E_ply*shelfD*pow(shelfT,3)/12);

echo(tubeL=tubeL);
echo(leanLeg_N=round(leanLeg), steadyLeg_N=round(topLeg+shelfLeg), worstLeg_N=round(legN));
echo(buckling_N=round(buckleN), margin=round(buckleN/legN), tubeStress_MPa=legN/legArea);
echo(backLift_N=round(lean*legIn/arm), topWeightHoldingDown_N=round(topWt*(1-(tableD/2-cleatY)/arm)));
echo(shelfSag_mm=shelfSag);   // ignores the help from the wall cleat
echo(pushAnchorPull_N=round(push*tableD/anchorSpan), pushAnchorShear_N=round(push));

// ---------- Parts ----------
module existing() {
    color("BurlyWood", view=="iso" ? 0.45 : 1) difference() {
        translate([0,0,underTable]) cube([tableW,tableD,tableT]);
        for (x=[0,tableW]) translate([x,tableD,underTable-1])
            rotate(45) cube([bevel*sqrt(2),bevel*sqrt(2),3*tableT],center=true);
    }
    // Existing shelf brackets: position and size not known, shown for reference
    color("DimGray") for (x=[180,tableW-210]) {
        translate([x,0,underTable-200]) cube([30,4,200]);
        translate([x,0,underTable-4]) cube([30,250,4]);
    }
}
module room() {
    color("Gainsboro") translate([-150,-20,0]) cube([tableW+300,20,1250]);
    color("White") translate([-150,0,0]) cube([tableW+300,skirtT,skirtH]);
    color("LightSlateGray") translate([-150,-20,-10]) cube([tableW+300,tableD+220,10]);
}
module legs() for (x=legX) translate([x,legY,0]) {
    color("Silver") translate([0,0,endT]) cylinder(d=tubeD,h=tubeL,$fn=64);
    color("DarkOrange") {
        cylinder(d=80,h=endT,$fn=64);
        cylinder(d1=60,d2=42,h=45,$fn=64);
        translate([0,0,underTable-endT-shimGap]) cylinder(d=90,h=endT+shimGap,$fn=64);
        translate([0,0,underTable-50]) cylinder(d1=42,d2=60,h=50,$fn=64);
    }
}
module shelf() {
    color("Wheat") difference() {
        translate([0,shelfY,shelfTop-shelfT]) cube([tableW,shelfD,shelfT]);
        for (x=[-1,tableW-notchX]) translate([x,notchY,shelfTop-shelfT-1]) cube([notchX+1,tableD,shelfT+2]);
    }
    color("Peru") {
        translate([0,0,railZ]) cube([tableW,timberT,timberW]);                       // lower wall cleat
        for (x=railX) translate([x,timberT,railZ]) cube([timberT,railEnd-timberT,timberW]);
    }
    for (i=[0,1]) {
        s = i==0 ? 1 : -1;
        color("DarkOrange") translate([legX[i]+s*(tubeD/2+saddleT/2-3),legY,railZ+timberW/2])
            cube([saddleT+6,tubeD+8,timberW-10],center=true);
        color("Black") translate([legX[i]+s*18,legY,railZ+timberW/2])
            rotate([0,90,0]) cylinder(d=8,h=90,center=true,$fn=24);
    }
}
module topCleat() color("Peru") translate([(tableW-cleatW)/2,0,underTable-timberW]) cube([cleatW,timberT,timberW]);

module bench() { room(); topCleat(); legs(); shelf(); existing(); }   // see-through top goes last

// ---------- Dimensions, drawn in 2D then stood up in the view plane ----------
module label(t,s=24) text(t,size=s,halign="center",valign="center",font="Liberation Sans");
module dimH(a,b,y,t) {
    translate([a,y-1]) square([b-a,2]);
    for (p=[a,b]) translate([p-1,y-12]) square([2,24]);
    translate([(a+b)/2,y+24]) label(t);
}
module dimV(a,b,x,t) {
    translate([x-1,a]) square([2,b-a]);
    for (p=[a,b]) translate([x-12,p-1]) square([24,2]);
    translate([x-20,(a+b)/2]) rotate(90) label(t);
}
module sideDims() color("Black") translate([tableW+200,0,0]) rotate([90,0,90]) linear_extrude(1) {
    dimH(0,tableD,1090,str(tableD));
    dimH(legY,tableD,-60,str(legIn));
    dimH(shelfY,shelfY+shelfD,330,str("shelf ",shelfD));
    dimV(0,shelfTop,700,str(shelfTop));
    dimV(0,underTable,780,str(underTable," *"));
    dimV(0,underTable+tableT,860,str(underTable+tableT," *"));
}
module frontDims() color("Black") translate([tableW,tableD+250,0]) rotate([90,0,180]) linear_extrude(1) {
    dimH(0,tableW,1090,str(tableW," * (guess)"));
    dimH(legX[0],legX[1],-60,str(span," between leg centres"));
    dimV(0,shelfTop,-60,str(shelfTop));
    dimV(0,underTable+tableT,-130,str(underTable+tableT," *"));
    dimH((tableW-cleatW)/2,(tableW+cleatW)/2,860,str("top wall cleat ",cleatW));
}

bench();
if (view=="side") sideDims();
if (view=="front") frontDims();
