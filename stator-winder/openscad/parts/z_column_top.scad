// Z column top block
// 18 mm tall block with a slot. Marked "top" in the original; drawn at the
// same place as z_column.
//
// Copied line for line from original/BLDSWire.scad, lines 851-886.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module z_column_top()
{
// top
difference()
{
  hhh = 36;
union()
{
hull()
{
translate([11+42/2-21+5,10,9]) cylinder(d=10,h=hhh/2);
translate([11+42/2-21+5,31/2,9]) cylinder(d=10,h=hhh/2);
}

hull()
{
translate([11+42/2+21-5,10,9]) cylinder(d=10,h=hhh/2);

translate([11+42/2+21-5,31/2,9]) cylinder(d=10,h=hhh/2);
}

hull()
{
#translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=hhh/2);
#translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=hhh/2);
}
}

#translate([11+42/2-21+5,10,5]) cylinder(d=3.4,h=50);
#translate([11+42/2+21-5,10,5]) cylinder(d=3.4,h=50);

hull()
{
#translate([11+42/2,31/2+5.5,9+10+3]) rotate([90,0,0]) cylinder(d=20,h=hhh);
#translate([11+42/2,31/2+5.5,9+25]) rotate([90,0,0]) cylinder(d=20,h=hhh);
}

}
}

z_column_top();
