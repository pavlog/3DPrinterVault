// Z rod holder, top
// Clamps the upper ends of the two vertical guide rods.
//
// Copied line for line from original/BLDSWire.scad, lines 973-1008.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module z_rod_holder_top()
{
translate([0,0,70]) difference()
{
union()
{
hull()
{
#translate([11+42/2-21+5,0,9]) cylinder(d=10,h=10);
#translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=10);
}

hull()
{
#translate([11+42/2+21-5,0,9]) cylinder(d=10,h=10);

#translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=10);
}

hull()
{
#translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=10);
#translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=10);
}
}

#translate([11+42/2-21+5,0,9]) cylinder(d=3.175+0.3,h=11);
#translate([11+42/2-21+5,10,9]) cylinder(d=3.3,h=11);
#translate([11+42/2+21-5,10,9]) cylinder(d=3.175+0.3,h=11);
#translate([11+42/2+21-5,0,9]) cylinder(d=3.3,h=11);

#translate([11+42/2-21,4,9+5]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=50);

#translate([11+42/2-21+4.65,0,9]) cube([0.75,10,10]);

#translate([11+42/2+21-5.35,0,9]) cube([0.75,10,10]);

}
}

z_rod_holder_top();
