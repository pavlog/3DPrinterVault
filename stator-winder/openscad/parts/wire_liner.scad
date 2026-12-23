// Wire liner
// Wire inlet bolted to the head mount (2.4 mm wire channel, 12 mm pocket).
//
// Copied line for line from original/BLDSWire.scad, lines 751-791.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module wire_liner()
{
// wire liner
translate([0,0,20]) difference()
{
  hhhh = 30;
union()
{

hull()
{
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+4]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+10+3,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+4,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2,9+4]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10+27+10+12,-4-2-0.5+2-4,9+2+10]) rotate([90,0,0]) cylinder(d=4,h=9);
translate([11+42/2-21+5+6+5-2-10+27+10+12,-4-2-0.5+2-4,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=9);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2-4,9+2]) rotate([90,0,0]) cylinder(d=4,h=9);
translate([11+42/2-21+5+6+5-2-10+27+18+20,-4-2-0.5+2-4,9+2+20-10-8]) rotate([90,0,0]) cylinder(d=4,h=9);
}

}

#translate([11+42/2-5-17.5+47,5,9+8-3]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5-17.5+47,5,9+8-3+10]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5-17.5+47,5-13.5,9+8-3+10]) rotate([90,0,0]) cylinder(d=12,h=9);

#translate([11+42/2-5-17.5+47+17-12,5-16-4,9+20]) rotate([0,90+45,0]) cylinder(d=2.4,h=30);
}
}

wire_liner();
