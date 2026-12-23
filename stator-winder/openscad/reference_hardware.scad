// Bought parts drawn in the original for reference: three stepper motors
// and the two top rods. Not printed.
// Copied line for line from original/BLDSWire.scad, lines 104-108.
include <common.scad>

module reference_hardware()
{
translate([32,0,-20+3]) nema17();
translate([156-30,0,-bottomAxis]) rotate([0,-90,0]) nema14();
color("green") translate([-21,-motorOffset,-45]) nema17(h=39.72);
translate([-35,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);
translate([-35,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);
}

reference_hardware();
