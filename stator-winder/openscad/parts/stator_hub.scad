// Stator hub
// Fits a 5 mm motor shaft (5.4 mm bore) with M3 set screws; 20 mm square
// boss for the stator adapter. Drawn at the origin.
//
// Copied line for line from original/BLDSWire.scad, lines 1010-1039.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module stator_hub()
{
difference()
{
  union()
  {
cylinder(d=29,h=24-8);
    translate([-20/2,-20/2,24-8]) cube([20,20,8]);
  }
cylinder(d=5.4,h=25);
  translate([-12,10,24-4]) rotate([0,90,0]) scale([1,0.5,1]) cylinder(d=3,h=25);
  translate([-12,-10,24-4]) rotate([0,90,0]) scale([1,0.5,1])  cylinder(d=3,h=25);
  translate([10,-12,24-4]) rotate([-90,0,0]) scale([0.5,1.0,1]) cylinder(d=3,h=25);
  translate([-10,-12,24-4]) rotate([-90,0,0]) scale([0.5,1.0,1])  cylinder(d=3,h=25);

  translate([-15,0,24-4-4-5]) rotate([0,90,0]) cylinder(d=3,h=30);

  hull()
  {
    translate([-8,0,24-4-4-5+0.75]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);

  translate([-8,0,0]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);
  }

  hull()
  {
    translate([8-3,0,24-4-4-5+0.75]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);

  translate([8-3,0,0]) rotate([0,90,0]) cylinder(d=6.5,h=3,$fn=6);
  }

}
}

stator_hub();
