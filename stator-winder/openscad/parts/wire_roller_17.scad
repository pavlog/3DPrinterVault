// Wire roller, 17 mm
// V-groove roller, 17/14 mm, 6 mm wide, 3.4 mm bore. Drawn at the origin.
//
// Copied line for line from original/BLDSWire.scad, lines 1126-1134.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module wire_roller_17()
{
difference()
{
  union()
  {
cylinder(r1=17/2,r2=14/2,h=3);
translate([0,0,3]) cylinder(r1=14/2,r2=17/2,h=3);
  }
  cylinder(d=3.4,h=10);
}
}

wire_roller_17();
