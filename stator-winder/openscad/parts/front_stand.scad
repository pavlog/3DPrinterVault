// Front stand
// Holds the two top rods, the spindle-axis boss (10.2 mm pocket) and the
// mounting holes for the stator motor mount.
//
// Copied line for line from original/BLDSWire.scad, lines 110-166.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module front_stand()
{
difference()
{
  union()
 {

standShape();

    hull()
 {
translate([0,42/2+4-motorOffset,-10]) rotate([0,90,0]) cylinder(d=8,h=5);
translate([0,42/2+4-motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=8,h=5);
 }

    hull()
 {
translate([0,-(42/2+4)-motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,-(42/2+4)-motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

    hull()
 {
translate([0,-(42/2+4)+motorOffset,-10]) rotate([0,90,0]) cylinder(d=8,h=5);
translate([0,-(42/2+4)+motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=8,h=5);
 }

    hull()
 {
translate([0,(42/2+4)+motorOffset,-10]) rotate([0,90,0]) cylinder(d=10,h=5);
translate([0,(42/2+4)+motorOffset,-bottom]) rotate([0,90,0]) cylinder(d=10,h=5);
 }

hull()
  {
    translate([0,0,-bottomAxis]) rotate([0,90,0]) cylinder(d=16,h=10);

    }

 }

 translate([-35,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);
translate([-35,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.3,h=122);

translate([-1,0,-bottomAxis]) rotate([0,90,0]) cylinder(d=10.2,h=9.1);
translate([8,0,-bottomAxis]) rotate([0,90,0]) cylinder(r1=10/2,r2=9/2,h=2.1);

#translate([6,42/2+4-motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,42/2+4-motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);

#translate([6,-(42/2+4)-motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,-(42/2+4)-motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);

#translate([6,-(42/2+4)+motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,-(42/2+4)+motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);

#translate([6,42/2+4+motorOffset,-10]) rotate([0,-90,0]) cylinder(d=3,h=30);
#translate([6,42/2+4+motorOffset,-bottom]) rotate([0,-90,0]) cylinder(d=3,h=30);
}
}

front_stand();
