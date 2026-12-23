// Hex bushing (purpose not confirmed)
// 22 mm flange with an 18.5 mm hexagon, 30 mm long, 3.3 mm bore. Drawn at
// the origin.
//
// Copied line for line from original/BLDSWire.scad, lines 499-508.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module hex_bushing()
{
difference()
{
  union()
  {
cylinder(r1=22/2,r2=22/2,h=2);
    cylinder(d=18.5,h=30,$fn=6);

  }
cylinder(d=3.3,h=50);
}
}

hex_bushing();
