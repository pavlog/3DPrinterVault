// Head mount
// Plate bolted to the Z carriage; carries the nozzle and the wire liner.
//
// Copied line for line from original/BLDSWire.scad, lines 687-748.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module head_mount()
{
// head mound
color("blue") translate([0,0,20]) difference()
{
  hhhh = 30;
union()
{
hull()
{
#translate([11+42/2-21+5+6+5-2,-4,9]) cylinder(d=3,h=hhhh);
#translate([11+42/2-21+5+6+5-2+14,-4,9]) cylinder(d=3,h=hhhh);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2+30-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-3,-4-2-0.5+2,9+2+30-4]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-3-25+4,-4-2-0.5+2,9+2+30-4-25]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27,-4-2-0.5+2,9+2+20-4+10]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
translate([11+42/2-21+5+6+5-2-10+27+18,-4-2-0.5+2,9+2+20-4]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
#translate([11+42/2-21+5+6+5-2-5-5,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-3-25+4,-4-2-0.5+2,9+2+30-4-25]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-2-10,-4-2-0.5+2,9+2-20]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-3-25+4,-4-2-0.5+2,9+2-20]) rotate([90,0,0]) cylinder(d=4,h=4);
}

hull()
{
#translate([11+42/2-21+5+6+5-2-5-5+7,-4-2-0.5+2,9+2]) rotate([90,0,0]) cylinder(d=4,h=4);
#translate([11+42/2-21+5+6+5-2-5-5,-4-2-0.5+2,9+2-7]) rotate([90,0,0]) cylinder(d=4,h=4);
}

}

#translate([11+42/2-5,5,9+8]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8]) rotate([90,0,0]) cylinder(d=3.4,h=20);

#translate([11+42/2-5,5,9+8+15]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8+15]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5,5,9+8+14]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8+14]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5,5,9+8+16]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2+5,5,9+8+16]) rotate([90,0,0]) cylinder(d=3.4,h=20);

translate([11+42/2-5-20+2,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=20);
translate([11+42/2-5-20+2,5,9+8-11-12]) rotate([90,0,0]) cylinder(d=3.4,h=20);

#translate([11+42/2-5-17.5+47,5,9+8-3]) rotate([90,0,0]) cylinder(d=3.4,h=20);
#translate([11+42/2-5-17.5+47,5,9+8-3+10]) rotate([90,0,0]) cylinder(d=3.4,h=20);

}
}

head_mount();
