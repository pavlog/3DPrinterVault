// Stator adapter
// Sits on the hub's square boss; two countersunk M3 holes 16 mm apart for
// the stator base. Drawn at the origin.
//
// Copied line for line from original/BLDSWire.scad, lines 1041-1102.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module stator_adapter()
{
difference()
{
  union()
  {
     translate([0,0,24])  cylinder(d=35,h=6);
     translate([0,0,24-8])  cylinder(d=35,h=8);

    translate([0,0,2])
    {
    for ( i = [0 : 5] ){
      rotate([0,0,45])
      {
      rotate([0,0,360/5*i]) hull()
      {
      translate([40/2,0,24]) rotate([0,0,0]) cylinder(d=4,h=4);
      translate([-40/2,0,24]) rotate([0,0,0]) cylinder(d=4,h=4);
      }
      rotate([0,0,360/5*i]) hull()
      {
      translate([42/2,-2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      translate([42/2,2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      }
      rotate([0,0,360/5*(i+0.5)]) hull()
      {
      translate([42/2,-2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      translate([42/2,2,24]) rotate([0,0,0]) cylinder(d=3,h=4);
      }
    }
    }
  }
  }
    translate([-20.6/2,-20.6/2,24-8-0.5]) cube([20.6,20.6,8.5]);

    translate([0,0,24]) cylinder(d=4.5,h=8);

      rotate([0,0,45])
  {
    translate([16/2,0,24]) rotate([0,0,0]) cylinder(d=3.4,h=8);
    translate([16/2,0,24]) rotate([0,0,0]) cylinder(r1=6.2/2,r2=3.3/2,h=1.6);
  }

      rotate([0,0,45])
  {
    translate([-16/2,0,24]) rotate([0,0,0]) cylinder(d=3.4,h=8);
    translate([-16/2,0,24]) rotate([0,0,0]) cylinder(r1=6.2/2,r2=3.3/2,h=1.6);
  }

     #translate([0,20,24-4]) rotate([90,0,0]) cylinder(d=3.2,h=40);
     #translate([20,0,24-4]) rotate([0,-90,0]) cylinder(d=3.2,h=40);

for ( i = [0 : 3] ){
  rotate([0,0,360/4*i])
  {
    hull()
  {
    #translate([20-5,0,24-4+0.5]) rotate([0,-90,0]) cylinder(d=6.5,h=3.2,$fn=6);
    #translate([20-5,0,24-4-5]) rotate([0,-90,0]) cylinder(d=6.5,h=3.2,$fn=6);
  }
}
}

}
}

stator_adapter();
