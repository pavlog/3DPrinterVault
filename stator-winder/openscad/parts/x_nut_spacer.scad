// X nut spacer
// 17.5 mm spacer between x_nut_holder and the X carriage plate. Drawn for
// the -Y side only.
//
// Copied line for line from original/BLDSWire.scad, lines 925-933.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module x_nut_spacer()
{
difference()
{
hull()
{
translate([10+5+17,-bottomRodsDist+9,-35+12.5]) cylinder(d=10,h=17.5);
translate([10+5+17-8,-bottomRodsDist+9,-35+12.5]) cylinder(d=10,h=17.5);
}
translate([10+5+17,-bottomRodsDist+9,-35+12.5]) cylinder(d=3.3,h=17.5);
}
}

x_nut_spacer();
