// Z column cap
// 10 mm block with counterbores, drawn 50 mm above the column base.
//
// Copied line for line from original/BLDSWire.scad, lines 935-971.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module z_column_cap()
{
translate([0,0,50]) difference()
{
  hhh = 10;
union()
{
hull()
{
translate([11+42/2-21+5,10,9]) cylinder(d=10,h=hhh);
translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=hhh);
}

hull()
{
translate([11+42/2+21-5,10,9]) cylinder(d=10,h=hhh);

translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=hhh);
}

hull()
{
translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=hhh);
translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=hhh);
}
}

#translate([11+42/2-21+5,31/2,9]) cylinder(d=3.2,h=50);
#translate([11+42/2+21-5,31/2,9]) cylinder(d=3.2,h=50);

#translate([11+42/2-21+5,31/2,20-4.5]) cylinder(d=6.5,h=4);
#translate([11+42/2+21-5,31/2,20-4.5]) cylinder(d=6.5,h=4);

#translate([11+42/2-21+5,10,20-4.5-10+3]) cylinder(d=6.5,h=4);
#translate([11+42/2+21-5,10,20-4.5-10+3]) cylinder(d=6.5,h=4);

#translate([11+42/2-21+5,10,20-4.5-10+3+4.25]) cylinder(d=3,h=10);
#translate([11+42/2+21-5,10,20-4.5-10+3+4.25]) cylinder(d=3,h=10);
}
}

z_column_cap();
