// Z column
// 35 mm tall block behind the vertical rods. Overlaps z_rod_holder_bottom
// and z_column_top in the original model.
//
// Copied line for line from original/BLDSWire.scad, lines 821-849.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module z_column()
{
difference()
{
  hhh = 35;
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
#translate([11+42/2+21-5,31/2+1.5,9]) cylinder(d=7,h=hhh);
#translate([11+42/2-21+5,31/2+1.5,9]) cylinder(d=7,h=hhh);
}
}

#translate([11+42/2-21+5,31/2,9]) cylinder(d=3.2,h=50);
#translate([11+42/2+21-5,31/2,9]) cylinder(d=3.2,h=50);

}
}

z_column();
