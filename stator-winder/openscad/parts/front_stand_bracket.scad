// Front stand bracket
// Joins the base plate to the front stand. Drawn for the +Y side only.
//
// Copied line for line from original/BLDSWire.scad, lines 356-384.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module front_stand_bracket()
{
translate([0,0,0]) difference()
{
  union()
  {
    translate([0,0,-bottomAxis])
  {
   #translate([5,30/2,-12.5]) rotate([0,90,0]) cylinder(d=10,h=10);
  }
translate([5,bottomRodsDist-3-10-5-2.5,-bottom-5]) cube([10,25,10]);
    hull()
    {
translate([5,bottomRodsDist-5,-bottom-5]) cube([10,10,10]);
translate([5,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=10,h=10);
  }

  }
translate([5-1,bottomRodsDist,-bottom-5+35]) rotate([0,90,0]) cylinder(d=3,h=12);

translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(d=3,h=20);
translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(d=3,h=30);
translate([5+5,bottomRodsDist-6,-bottom+5-0.1]) cylinder(d=7,h=10);

    translate([0,0,-bottom])
  {
   #translate([1,30/2,0]) rotate([0,90,0]) cylinder(d=3,h=30);
  }
   translate([-5,bottomRodsDist,-bottomAxis-12.5]) rotate([0,90,0]) cylinder(d=3,h=30);

}
}

front_stand_bracket();
