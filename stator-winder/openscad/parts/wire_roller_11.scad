// Wire roller, 11 mm
// V-groove roller, 11/7 mm, 6 mm wide, 3.3 mm bore. Drawn at the origin.
//
// Copied line for line from original/BLDSWire.scad, lines 1104-1113.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module wire_roller_11()
{
// tensioner puleys
difference()
{
  union()
  {
cylinder(r1=11/2,r2=7/2,h=3);
translate([0,0,3]) cylinder(r1=7/2,r2=11/2,h=3);
  }
  cylinder(d=3.3,h=10);
}
}

wire_roller_11();
