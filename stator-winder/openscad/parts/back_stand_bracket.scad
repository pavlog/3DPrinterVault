// Back stand bracket
// Joins the base plate to the back stand. Drawn for the +Y side only.
//
// Copied line for line from original/BLDSWire.scad, lines 386-414.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module back_stand_bracket()
{
translate([72,0,0]) difference()
{
  union()
  {
    translate([0,0,-bottomAxis])
  {
   translate([5,26/2,-12.5]) rotate([0,90,0]) cylinder(d=10,h=10);
  }
translate([5,bottomRodsDist-5-10-5-2.5,-bottom-5]) cube([10,27.5,10]);
    hull()
    {
translate([5,bottomRodsDist-5,-bottom-5]) cube([10,10,10]);
#translate([5,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=10,h=10);
  }

  }
#translate([5-1,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=3,h=12);

translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(d=3,h=20);
translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(d=3,h=30);
translate([5+5,bottomRodsDist-6,-bottom+5-0.1]) cylinder(d=7,h=10);

    translate([0,0,-bottomAxis])
  {
   #translate([1,26/2,-26/2]) rotate([0,90,0]) cylinder(d=3,h=30);
  }
   #translate([-5,bottomRodsDist,-bottomAxis-12.5]) rotate([0,90,0]) cylinder(d=3,h=30);

}
}

back_stand_bracket();
