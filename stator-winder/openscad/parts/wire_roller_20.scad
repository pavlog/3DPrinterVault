// Wire roller, 20 mm
// V-groove roller, 20/17 mm, 6 mm wide, 3.3 mm bore. Drawn at the origin.
//
// Copied line for line from original/BLDSWire.scad, lines 1115-1124.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module wire_roller_20()
{
// tensioner puleys
difference()
{
  union()
  {
cylinder(r1=20/2,r2=17/2,h=3);
translate([0,0,3]) cylinder(r1=17/2,r2=20/2,h=3);
  }
  cylinder(d=3.3,h=10);
}
}

wire_roller_20();
