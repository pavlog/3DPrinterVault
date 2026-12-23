// Stator motor mount
// Holds the NEMA17 (39.72 mm body in the model) that turns the stator.
// Bolts to the front stand with two M3 screws and captive nuts.
//
// Copied line for line from original/BLDSWire.scad, lines 416-460.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module stator_motor_mount()
{
color("orange") translate([0,0,0]) difference()
{
  union()
  {
hull()
{
translate([0,-bottomRodsDist-5,-10-4]) rotate([0,-90,0]) cube([8+3,8.5,45]);
translate([-45,-bottomRodsDist-0.75,-10-4]) cylinder(d=8.5,h=8+3);
translate([-45,-bottomRodsDist-0.75+51,-10-4]) cylinder(d=8.5,h=8+3);
translate([0,-bottomRodsDist-5+51,-10-4]) rotate([0,-90,0]) cube([8+3,8.5,45]);
}
}

difference()
{
translate([-42.3,-bottomRodsDist-5+8.8,-10-4-1-10+3-2.5]) cube([42.3,42.3,20]);
translate([-42.3,-bottomRodsDist-5+8-2,-10-4-1]) rotate([0,0,45]) cube([4,4,21]);
translate([-42.3,-bottomRodsDist-5+8-2+42.3,-10-4-1]) rotate([0,0,45]) cube([4,4,21]);
}

translate([-42.3/2+31/2,-bottomRodsDist-5+8.8+42.5/2+31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);
translate([-42.3/2-31/2,-bottomRodsDist-5+8.8+42.5/2+31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);

translate([-42.3/2+31/2,-bottomRodsDist-5+8.8+42.5/2-31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);
translate([-42.3/2-31/2,-bottomRodsDist-5+8.8+42.5/2-31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);

translate([-42.3/2,-bottomRodsDist-5+8.8+42.5/2,-10-4-1-10+3-2.5]) cylinder(d=31,h=30);

#translate([5,-bottomRodsDist,-10]) rotate([0,-90,0]) cylinder(d=3,h=35);
hull()
{
#translate([5-10,-bottomRodsDist,-10-0.5]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
#translate([5-10,-bottomRodsDist,-10+10]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
}
translate([0,50,0])
{
  #translate([5,-bottomRodsDist,-10]) rotate([0,-90,0]) cylinder(d=3,h=35);
 hull()
{
#translate([5-10,-bottomRodsDist,-10-0.5]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
#translate([5-10,-bottomRodsDist,-10+10]) rotate([0,-90,0]) cylinder(d=6.5,h=3,$fn=6);
}
}

}
}

stator_motor_mount();
