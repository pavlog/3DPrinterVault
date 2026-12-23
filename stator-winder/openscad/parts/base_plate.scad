// Base plate
// Flat 5 mm frame with countersunk M3 holes for the stand brackets.
//
// Copied line for line from original/BLDSWire.scad, lines 194-333.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module base_plate()
{
difference()
{
  union()
  {

hull()
{
translate([-45-2.5,35,-bottom-5-5]) cylinder(d=5,h=5);
translate([-45-2.5,-35,-bottom-5-5]) cylinder(d=5,h=5);
}

// center
hull()
{
translate([5,0,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-5-35,0,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([0,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-35,-35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-0,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-35,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-45,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([155-35,-35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-45,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([155-35,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([-10,-35,-bottom-5-5]) cylinder(d=5,h=5);
translate([-10,35,-bottom-5-5]) cylinder(d=5,h=5);
}

hull()
{
translate([-35,-35,-bottom-5-5]) cylinder(d=5,h=5);
translate([-35,35,-bottom-5-5]) cylinder(d=5,h=5);
}

hull()
{
translate([5,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([5,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([10,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([10,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([40+7/2,-35,-bottom-5-5]) cylinder(d=7,h=5);
translate([40+7/2,35,-bottom-5-5]) cylinder(d=7,h=5);
}

hull()
{
translate([122,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122,35,-bottom-5-5]) cylinder(d=10,h=5);
}

translate([-30,0,0]) hull()
{
translate([122-5,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-5,35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-10,-35,-bottom-5-5]) cylinder(d=10,h=5);
translate([122-10,35,-bottom-5-5]) cylinder(d=10,h=5);
}

hull()
{
translate([122-17,-35,-bottom-5-5]) cylinder(d=5,h=5);
translate([122-17,35,-bottom-5-5]) cylinder(d=5,h=5);
}

hull()
{
translate([-45,0,-bottom-5-5]) cylinder(d=5,h=5);
translate([155-35,0,-bottom-5-5]) cylinder(d=5,h=5);
}

}

#translate([5+5,0,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,bottomRodsDist-6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,-bottomRodsDist+6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([45-1.5,-bottomRodsDist,-bottom-10-1]) cylinder(d=3,h=10);
#translate([45-1.5,+bottomRodsDist,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,0,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,-bottomRodsDist+6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([45-1.5,-bottomRodsDist,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([45-1.5,+bottomRodsDist,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

translate([77-5,0,0])
{

#translate([5+5,0,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,bottomRodsDist-6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,-bottomRodsDist+6,-bottom-10-1]) cylinder(d=3,h=10);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-1]) cylinder(d=3,h=10);

#translate([5+5,0,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,bottomRodsDist-6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,bottomRodsDist-6-10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

#translate([5+5,-bottomRodsDist+6,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);
#translate([5+5,-bottomRodsDist+6+10,-bottom-10-0.1]) cylinder(r1=6.2/2,r2=3/2,h=1.6);

}

}
}

base_plate();
