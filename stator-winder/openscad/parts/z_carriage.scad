// Z carriage
// Slides on the vertical rods; captive M3 nut for the Z lead screw.
// In the original it shares a union() with head_mount; the two are bolted
// together, so they are split here.
//
// Copied line for line from original/BLDSWire.scad, lines 624-685.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module z_carriage()
{
translate([0,0,20]) difference()
{
  hhhh = 30/2;
union()
{
hull()
{
translate([11+42/2-21+5,0,9]) cylinder(d=9,h=hhhh);
#translate([11+42/2-21+5+6,3,9]) cylinder(d=3,h=hhhh);
#translate([11+42/2-21+5+6,-3,9]) cylinder(d=3,h=hhhh);
}
hull()
{
translate([11+42/2+21-5,0,9]) cylinder(d=9,h=hhhh);
translate([11+42/2+21-5-6,3,9]) cylinder(d=3,h=hhhh);
translate([11+42/2+21-5-6,-3,9]) cylinder(d=3,h=hhhh);
}
hull()
{
translate([11+42/2-21+5,0,9]) cylinder(d=5.45,h=hhhh);
translate([11+42/2+21-5,0,9]) cylinder(d=5.45,h=hhhh);

translate([11+42/2-21+5,3,9]) cylinder(d=3,h=hhhh);
translate([11+42/2+21-5,3,9]) cylinder(d=3,h=hhhh);

}
}

#translate([11+42/2-21+5,0,9]) cylinder(d=3.175+0.3,h=45);
#translate([11+42/2+21-5,0,9]) cylinder(d=3.175+0.3,h=45);

hull()
{
translate([11+42/2-21+5,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2-21+5+7,-1.2,9]) cylinder(d=0.5,h=40);
}
hull()
{
translate([11+42/2-21+5+7,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2-21+5+7+1,-3.2,9]) cylinder(d=0.5,h=40);
}

hull()
{
translate([11+42/2+21-5,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2+21-5-7,-1.2,9]) cylinder(d=0.5,h=40);
}
hull()
{
translate([11+42/2+21-5-7,-1.2,9]) cylinder(d=0.5,h=40);
translate([11+42/2+21-5-7-1,-3.2,9]) cylinder(d=0.5,h=40);
}

#translate([11+42/2,0,9+5]) cylinder(d=6.28+0.5,h=20,$fn=6);
#translate([11+42/2,0,9-1]) cylinder(d=3.2,h=50);

#translate([11+42/2-5,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);
#translate([11+42/2+5,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);
#translate([11+42/2-21/2-5+4,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);
#translate([11+42/2+21/2+5-4,5,9+hhhh/2]) rotate([90,0,0]) cylinder(d=3.2,h=20);

}
}

z_carriage();
