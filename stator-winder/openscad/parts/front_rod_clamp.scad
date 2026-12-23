// Front rod clamp
// Split clamp for a 3.175 mm top rod, held by one of the stator motor screws.
//
// Copied line for line from original/BLDSWire.scad, lines 510-533.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module front_rod_clamp()
{
color("red") translate([0,0,0]) difference()
{
  union()
  {
    translate([-12,-bottomRodsDist+5,-3]) cube([12,10+4-6,8]);
    translate([0,-bottomRodsDist+5,0]) rotate([0,-90,0]) cylinder(d=10,h=12);
}

translate([-42.3/2+31/2,-bottomRodsDist-5+8.8+42.5/2-31/2,-10-4-1-10+3-2.5]) cylinder(d=3,h=30);

translate([10,-bottomRodsDist+5,0]) rotate([0,-90,0]) cylinder(d=3.17+0.3,h=30);
hull()
{
translate([10,-bottomRodsDist+5,0]) rotate([0,-90,0]) cylinder(d=0.5,h=30);
translate([10,-bottomRodsDist+15,0]) rotate([0,-90,0]) cylinder(d=0.5,h=30);
}

hull()
{
translate([10,-bottomRodsDist,-5]) rotate([0,-90,0]) cylinder(d=4,h=30);
translate([10,-bottomRodsDist+15,-5]) rotate([0,-90,0]) cylinder(d=4,h=30);
}

}
}

front_rod_clamp();
