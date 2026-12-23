// Back rod clamp
// Split clamp for a 3.175 mm top rod, bolted to the stand.
//
// Copied line for line from original/BLDSWire.scad, lines 335-354.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module back_rod_clamp()
{
// back clamp
color("red") translate([122-30+10,0,0]) difference()
{
  hull()
  {
translate([0,topRodsDist,0]) rotate([0,90,0]) cylinder(d=10,h=12);
translate([0,42/2+4+motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=12);
  }

translate([-2,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.4,h=20);
translate([-2,42/2+4+motorOffset,-10]) rotate([0,90,0]) cylinder(d=3,h=20);

  hull()
  {
translate([0,topRodsDist,0]) rotate([0,90,0]) cylinder(d=0.5,h=12);
translate([0,42/2+4+motorOffset,-10]) rotate([0,90,0]) cylinder(d=0.1,h=12);
  }

#translate([6,topRodsDist-6,-7]) rotate([-65,0,0]) cylinder(d=3,h=20);
}
}

back_rod_clamp();
