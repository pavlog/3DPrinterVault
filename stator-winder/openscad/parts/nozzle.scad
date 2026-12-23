// Nozzle
// Wire guide with a 2.4 mm channel. Drawn 20 mm below its mounting holes on
// the head mount (the Z carriage is drawn raised by 20 mm).
//
// Copied line for line from original/BLDSWire.scad, lines 793-819.
// The part is in its position from the original model, not laid flat
// for printing.
include <../common.scad>

module nozzle()
{
// nozzle
difference()
{
  union()
  {
  hull()
  {
#translate([11+42/2-5-20+2-12,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=5);
#translate([11+42/2-5-20+2-12,5,9+8-11-11]) rotate([90,0,0]) cylinder(d=3.4,h=5);
#translate([11+42/2-5-20+2+11,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=5);
#translate([11+42/2-5-20+2+11,5,9+8-11-12]) rotate([90,0,0]) cylinder(d=3.4,h=5);
    #translate([11+42/2-5-20+2,5,9+8-11+5]) rotate([90,0,0]) cylinder(d=6,h=5);
#translate([11+42/2-5-20+2,5,9+8-11-12-5]) rotate([90,0,0]) cylinder(d=6,h=5);
  }
  hull()
  {
    #translate([11+42/2-5-30-1-10,5-2,9+8-11-6-3-3]) cube([10,2,6]);
  }
}

#translate([11+42/2-5-20+2-12-1.8,5,9+8-11-11-5])  rotate([90,0,0]) scale([2,1,1]) cylinder(d=8,h=5);

translate([11+42/2-5-20+2,5,9+8-11]) rotate([90,0,0]) cylinder(d=3.4,h=20);
translate([11+42/2-5-20+2,5,9+8-11-12]) rotate([90,0,0]) cylinder(d=3.4,h=20);

#translate([11+42/2-5-20+2+20,5-1,9+8-11-6-3]) rotate([0,-90,0]) cylinder(d=2.4,h=50);
}
}

nozzle();
