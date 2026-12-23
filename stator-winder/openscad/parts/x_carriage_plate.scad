// X carriage plate
// Carries the Z motor (NEMA17, 23 mm body in the model) and the Z tower.
//
// Copied line for line from original/BLDSWire.scad, lines 535-581.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module x_carriage_plate()
{
difference()
{

hull()
{
translate([11,-topRodsDist-5,6]) cube([42,(topRodsDist+5)*2,4]);
translate([11,-topRodsDist-5,6-3.5]) cube([42,(topRodsDist+5)*2,4]);
}

translate([10,-43.5/2,5-20+1]) cube([503,43.5,20]);
translate([11+42/2,0,0]) cylinder(d=23,h=10+1);

translate([11+42/2-21+5,0,0]) cylinder(d=3.175+0.4,h=120);
translate([11+42/2+21-5,0,0]) cylinder(d=3.175+0.4,h=120);

translate([11+42/2-31/2,31/2,0]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,31/2,0]) cylinder(d=3.4,h=20);

translate([11+42/2-31/2,-31/2,0]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,-31/2,0]) cylinder(d=3.4,h=20);

translate([11+42/2-31/2,topRodsDist-4,-7]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,topRodsDist-3,-7]) cylinder(d=3.4,h=20);
translate([11+42/2,topRodsDist-4,-7]) cylinder(d=3.4,h=20);

translate([11+42/2-31/2,-topRodsDist+4,-7]) cylinder(d=3.4,h=20);
translate([11+42/2+31/2,-topRodsDist+4,-7]) cylinder(d=3.4,h=20);
translate([11+42/2,-topRodsDist+4,-7]) cylinder(d=3.4,h=20);

#translate([11-1,-topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.5,h=42+2);
#translate([11-1,topRodsDist,0]) rotate([0,90,0]) cylinder(d=3.175+0.5,h=42+2);

hull()
{
#translate([11+42/2,topRodsDist-4+0.5,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
#translate([11+42/2,topRodsDist-10,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
}

hull()
{
#translate([11+42/2,-topRodsDist+4-0.5,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
#translate([11+42/2,-topRodsDist+10,-7+5]) rotate([0,0,30]) cylinder(d=6.2,h=3,$fn=6);
}

translate([11,-topRodsDist,1]) cube([42,(topRodsDist)*2,0.5]);

}
}

x_carriage_plate();
