// Cone bushing (purpose not confirmed)
// 22 -> 10 mm cone on a 10 mm x 40 mm shaft, 3.3 mm bore. Drawn at the origin.
//
// Copied line for line from original/BLDSWire.scad, lines 488-497.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module cone_bushing()
{
difference()
{
  union()
  {
cylinder(r1=22/2,r2=10/2,h=10);
    cylinder(d=10,h=40);

  }
cylinder(d=3.3,h=50);
}
}

cone_bushing();
