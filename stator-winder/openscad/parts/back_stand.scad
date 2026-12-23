// Back stand
// Mirror of the stand shape with a NEMA14 face plate (26 mm hole pattern,
// 22.2 mm pilot hole).
//
// Copied line for line from original/BLDSWire.scad, lines 168-192.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module back_stand()
{
// back stand
color("green") translate([122-30,0,0]) difference()
{
  union()
  {
 rotate([0,0,180]) standShape();
  translate([0,0,-bottomAxis]) hull()
  {
   #translate([0,26/2,26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
   #translate([0,-26/2,26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
   #translate([0,26/2,-26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
   #translate([0,-26/2,-26/2]) rotate([0,-90,0]) cylinder(d=8,h=5);
  }
}
  translate([0,0,-bottomAxis])
  {
   translate([1,26/2,26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);
   translate([1,-26/2,26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);
   translate([1,26/2,-26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);
   translate([1,-26/2,-26/2]) rotate([0,-90,0]) cylinder(d=3,h=10);

   translate([1,0,0]) rotate([0,-90,0]) cylinder(d=22.2,h=10);

  }
}
}

back_stand();
